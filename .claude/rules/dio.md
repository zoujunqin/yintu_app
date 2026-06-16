# Dio 5.9 网络层规范

## 概览

- `dio: ^5.9.2`
- 单一 `Dio` 实例由 `Provider` 注入
- 拦截器链：auth → logging → retry → error mapping
- 业务异常统一为 `AppException`

## Provider 注入

```dart
// lib/src/core/network/dio_provider.dart
@riverpod
Dio dio(Ref ref) {
  final config = ref.read(appConfigProvider);
  final dio = Dio(BaseOptions(
    baseUrl: config.apiBaseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 30),
    headers: {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    },
  ));

  dio.interceptors.addAll([
    AuthInterceptor(ref),
    LoggingInterceptor(ref),
    RetryInterceptor(ref),
    ErrorMappingInterceptor(),
  ]);
  return dio;
}
```

## 拦截器顺序

按添加顺序**反向**执行 onResponse / onError（洋葱模型），但添加顺序也是阅读顺序。建议：

1. **Auth**（最内层）：401 时尝试 refresh token，失败后 throw `UnauthorizedException`
2. **Logging**（生产脱敏）：打印请求/响应/耗时
3. **Retry**（幂等方法）：网络错误/5xx 自动重试 2-3 次
4. **ErrorMapping**（最外层）：把 DioException 转 `AppException`，统一业务错误码

```dart
dio.interceptors.addAll([
  AuthInterceptor(ref),       // ④ 错误处理最先看到（外层）
  ErrorMappingInterceptor(), // ④
  RetryInterceptor(ref),      // ③ 重试
  LoggingInterceptor(ref),    // ② 日志
  AuthInterceptor(ref),       // ① 鉴权（最内）
]);
```

## Auth 拦截器

```dart
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._ref);
  final Ref _ref;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _ref.read(authNotifierProvider).token;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401 && _shouldRefresh(err.requestOptions)) {
      final refreshed = await _tryRefreshToken();
      if (refreshed) {
        // 重发原请求
        final retryResponse = await _retry(err.requestOptions);
        return handler.resolve(retryResponse);
      } else {
        _ref.read(authNotifierProvider.notifier).logout();
        return handler.reject(err);
      }
    }
    handler.next(err);
  }
}
```

**关键点**：
- 401 时尝试 refresh token（用 `Completer` + 锁，避免并发 401 触发多次 refresh）
- refresh 失败 → 抛出 `UnauthorizedException`，上层跳登录
- 已重试过的请求不能再次触发 refresh（用 `_shouldRefresh` 标志）

## Refresh Token 锁（防并发）

```dart
Completer<String?>? _refreshing;

Future<String?> _tryRefreshToken() async {
  if (_refreshing != null) return _refreshing!.future;
  _refreshing = Completer<String?>();
  try {
    final newToken = await _doRefresh();
    _refreshing!.complete(newToken);
    return newToken;
  } catch (e) {
    _refreshing!.complete(null);
    return null;
  } finally {
    _refreshing = null;
  }
}
```

## 取消请求（CancelToken）

```dart
@riverpod
Future<List<Post>> postList(Ref ref) async {
  final dio = ref.read(dioProvider);
  // ref 销毁时自动取消
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);

  final res = await dio.get<List<dynamic>>('/posts', cancelToken: cancelToken);
  return (res.data ?? []).map((e) => Post.fromJson(e as Map<String, dynamic>)).toList();
}
```

**关键点**：
- 每次新建 `CancelToken` 绑定到 `ref.onDispose` → controller 销毁时自动取消
- 不要复用同一个 `CancelToken`（一旦取消就废了）
- 列表上拉刷新场景：刷新前 cancel 上一次的

## 错误映射

```dart
class ErrorMappingInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final mapped = _mapError(err);
    handler.reject(DioException(
      requestOptions: err.requestOptions,
      error: mapped,    // 这里是 AppException
      type: err.type,
      response: err.response,
    ));
  }

  AppException _mapError(DioException err) {
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      return const NetworkTimeoutException();
    }
    if (err.type == DioExceptionType.connectionError) {
      return const NoNetworkException();
    }
    final code = err.response?.statusCode ?? 0;
    final body = err.response?.data;
    final message = body is Map ? body['message']?.toString() : null;
    return switch (code) {
      401 => const UnauthorizedException(),
      403 => const ForbiddenException(),
      404 => const NotFoundException(),
      >= 500 => ServerException(message: message),
      _ => UnknownException(message: message),
    };
  }
}
```

业务层 catch `AppException`，不直接 catch `DioException`。

## Repository 调用 Dio

```dart
@riverpod
Future<List<Post>> postList(Ref ref) async {
  final dio = ref.read(dioProvider);
  final res = await dio.get<Map<String, dynamic>>('/posts');
  return PostListResponse.fromJson(res.data!).items;
}
```

DTO 用 `json_serializable` + `fieldRename: FieldRename.snake`：

```dart
@JsonSerializable(fieldRename: FieldRename.snake)
class Post {
  final String id;
  final String title;
  final int likesCount;

  Post({required this.id, required this.title, required this.likesCount});
  factory Post.fromJson(Map<String, dynamic> json) => _$PostFromJson(json);
  Map<String, dynamic> toJson() => _$PostToJson(this);
}
```

## 上传（FormData）

```dart
final form = FormData.fromMap({
  'file': await MultipartFile.fromFile(file.path, filename: 'avatar.jpg'),
  'type': 'avatar',
});
final res = await dio.post('/upload', data: form);
```

进度监听：
```dart
dio.post('/upload', data: form, onSendProgress: (sent, total) {
  ref.read(uploadProgressProvider.notifier).update(sent / total);
});
```

## 下载（大文件 / 进度）

```dart
final res = await dio.download(
  '/files/large',
  savePath,
  onReceiveProgress: (received, total) {
    // 更新 UI
  },
  cancelToken: cancelToken,
);
```

## 必须避免

- ❌ 在 UI 层直接 `Dio().get(...)`（绕过 Provider）
- ❌ 业务 catch `DioException`（应 catch `AppException`）
- ❌ 跨请求复用 `CancelToken`
- ❌ 拦截器吞错（必须 `handler.next` 或 `handler.reject`）
- ❌ 拦截器里跑阻塞操作（用 `async` + `await` 写 onError）
- ❌ 把敏感 token 写到 `logger`（脱敏）
- ❌ `baseUrl` 在请求里再传完整 URL（应传相对路径 `/posts`）

## 测试

```dart
test('returns posts on 200', () async {
  final dio = Dio()..httpClientAdapter = MockAdapter((options) {
    return ResponseBody.fromString(
      '[{"id":"1","title":"a","likes_count":1}]',
      200,
      headers: { 'content-type': ['application/json'] },
    );
  });
  // 用 overrideWith 替换 dioProvider 测试
});
```

推荐用 `dio_mock_adapter` 或自己实现 `HttpClientAdapter` mock。
