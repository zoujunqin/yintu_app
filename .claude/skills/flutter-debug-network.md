---
name: flutter-debug-network
description: 排查 Dio 网络请求 / 响应 / 拦截器问题
---

# flutter-debug-network

## 适用场景

- 接口报错（401 / 500 / timeout / cancel）
- token 刷新逻辑异常
- 拦截器没生效或行为不符合预期
- 业务收不到响应 / 收错数据
- 想知道一次请求走了哪些拦截器

## 排查清单

### 1. 打开网络日志

```dart
dio.interceptors.add(
  LogInterceptor(
    request: true,
    requestHeader: false,    // 关闭防泄漏；如需调试可临时打开
    requestBody: true,
    responseHeader: false,
    responseBody: true,
    error: true,
    logPrint: (obj) => AppLogger.d(obj.toString(), tag: 'Dio'),
  ),
);
```

生产构建移除或改为 `kDebugMode ?`。

### 2. 检查 BaseOptions

```dart
final dio = Dio(BaseOptions(
  baseUrl: ...,                // 不能是空 / 错的 host
  connectTimeout: const Duration(seconds: 10),
  receiveTimeout: const Duration(seconds: 30),
  headers: { 'Content-Type': 'application/json' },
));
```

### 3. 拦截器链路排查

拦截器按**反向**触发 onResponse/onError，按**正向**触发 onRequest。

```
请求 → [① Auth] → [② Logging] → [③ Retry] → [④ ErrorMapping] → 服务器
   ↑        onRequest           onRequest      onRequest      onRequest
                                                                  
服务器 → [④ ErrorMapping] → [③ Retry] → [② Logging] → [① Auth] → 业务
        onResponse         onResponse   onResponse  onResponse
                                                                  
服务器 → [④ ErrorMapping] → [③ Retry] → [② Logging] → [① Auth] → 业务
        onError            onError      onError     onError
```

**调试技巧**：在每个拦截器入口加日志确认执行顺序：

```dart
class TraceInterceptor extends Interceptor {
  @override
  void onRequest(options, handler) {
    AppLogger.d('onRequest: ${options.method} ${options.uri}');
    handler.next(options);
  }
  @override
  void onResponse(response, handler) {
    AppLogger.d('onResponse: ${response.statusCode} ${response.requestOptions.uri}');
    handler.next(response);
  }
  @override
  void onError(err, handler) {
    AppLogger.e('onError: ${err.requestOptions.uri} type=${err.type} code=${err.response?.statusCode}',
        error: err);
    handler.next(err);
  }
}
```

### 4. 401 与 Token 刷新

**症状**：业务报 `UnauthorizedException`，但 token 看起来"应该"没过期。

检查：
- `AuthInterceptor` 是否正确读取 token（`ref.read(authNotifierProvider).token` 真的非空？）
- `refresh` 端点是否被 `AuthInterceptor` 跳过（避免无限递归）
- refresh 成功 → 重发原请求时是否带了新 token
- 并发 401 是否被锁住（`Completer<String?>? _refreshing`）
- refresh 失败后是否清理了 auth 状态

```dart
class AuthInterceptor extends Interceptor {
  static const _skipRefreshPaths = {'/auth/refresh', '/auth/login'};

  @override
  void onRequest(options, handler) {
    if (_skipRefreshPaths.contains(options.path)) {
      return handler.next(options);
    }
    final token = _ref.read(authNotifierProvider).token;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
  // ... onError
}
```

### 5. 超时 / 取消

**症状**：`DioExceptionType.connectionTimeout` / `receiveTimeout` / `cancel`。

- `connectionTimeout`：建立连接超时（DNS / TCP）
- `receiveTimeout`：连接建立后等响应的超时
- `cancel`：被 `CancelToken.cancel()` 主动取消

排查：
- 服务端真的在超时时间内响应了吗？（curl / Postman 验证）
- 是不是被 `ref.onDispose(cancelToken.cancel)` 误取消了（widget 销毁时请求被取消是正常的）
- 拦截器里同步阻塞操作（`SharedPreferences.getInstance()`）拖慢了 send 阶段

### 6. 业务异常 ≠ DioException

业务代码 catch 的是 `AppException`，由 `ErrorMappingInterceptor` 把 `DioException` 转换而来。

如果业务 catch 不到 / 拿到原始 DioException：
- 检查 `ErrorMappingInterceptor` 是否在 `AuthInterceptor` **之前**（洋葱模型：外层先处理 error）
- 错误 `handler.reject(...)` 时是否把 `DioException.error` 字段换成了 `AppException`

### 7. 数据解析失败

**症状**：HTTP 200 但 `fromJson` 抛 `TypeError` / `NoSuchMethodError`。

- 用 `try/catch` 包 `fromJson` 调用
- 打印原始 `response.data`（可能是嵌套类型 / 字段缺失）
- 检查 DTO 的 `@JsonSerializable(fieldRename: FieldRename.snake)` 是否与后端约定一致

### 8. CORS / HTTPS

iOS：默认 ATS 限制，明文 HTTP 会失败。
Android：API 28+ 默认不允许明文。
鸿蒙：参考 `network_security_config.xml`。

调试时可在 dev 环境临时关闭（**仅 dev**）。

## 快速自检脚本

```dart
// test/debug/dio_health.dart（不进 main，只手动跑）
Future<void> main() async {
  final dio = Dio(BaseOptions(baseUrl: 'https://httpbin.org'));
  dio.interceptors.add(LogInterceptor());
  
  try {
    final r = await dio.get('/get');
    print('status=${r.statusCode}');
  } on DioException catch (e) {
    print('type=${e.type} code=${e.response?.statusCode} msg=${e.message}');
  }
}
```

跑 `dart run test/debug/dio_health.dart` 验证环境联通性。

## 必带的工具

- **Charles / Proxyman / mitmproxy**：抓包看真实请求 / 响应
- **Postman / Insomnia / Bruno**：独立验证接口
- **Flutter DevTools Network**：原生网络面板

## 常见错误速查

| 现象 | 可能原因 |
|------|---------|
| `connectionError` | baseUrl 错 / DNS 失败 / 没网 / 代理问题 |
| `connectionTimeout` | 防火墙 / 端口错 / 服务挂了 |
| `receiveTimeout` | 服务在跑但接口慢 / 服务 hang 死 |
| `badCertificate` | HTTPS 证书问题（自签证书等） |
| 401 反复 | refresh 失败 / 拦截器顺序错 / token 没存 |
| 业务 catch 不到 | catch 类型错 / 拦截器没装 / `handler.reject` 没走 |
| 数据丢失字段 | snake_case 没开 / 字段名拼错 / DTO 没重生成 |
| 重复请求 | refresh 锁没起作用 / 拦截器重发时没带新 token |

## 反模式

- ❌ 在多个文件里 new `Dio()`（绕开 Provider）
- ❌ 业务 catch `DioException`（应 catch `AppException`）
- ❌ 跨请求复用 `CancelToken`
- ❌ 在 `print` 里打完整 token / Cookie（用脱敏）
- ❌ 拦截器里跑 `Future.delayed` 模拟重试（用 `RetryInterceptor`）
- ❌ 直接调 `setState` 在 Dio 回调里（Notifler 已隔离 UI 状态）
