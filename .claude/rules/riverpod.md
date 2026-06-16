# Riverpod 3.3 模式

## 概览

- Riverpod 3.3 强制 `@riverpod` 代码生成（`riverpod_generator` + `build_runner`）
- 推荐用 `Notifier` / `AsyncNotifier` 替代旧版 `StateNotifier`
- Provider 命名空间用名词描述资源

## 文件组织

```
features/<feature>/
├── application/
│   ├── <entity>_notifier.dart       # @riverpod class XxxNotifier extends Notifier<...>
│   ├── <entity>_state.dart          # state class（immutable）
│   └── providers.dart               # 跨 controller 共享的派生 provider
```

## Notifier 模板

```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
part '<entity>_notifier.g.dart';

@riverpod
class XxxNotifier extends _$XxxNotifier {
  @override
  XxxState build() {
    return const XxxState.initial();
  }

  Future<void> doSomething() async {
    final repo = ref.read(xxxRepositoryProvider);
    state = const XxxState.loading();
    try {
      final data = await repo.fetch();
      state = XxxState.loaded(data);
    } on AppException catch (e) {
      state = XxxState.error(e);
    }
  }
}
```

`_<entity>Notifier` 是生成器给的基类，名字必须以 `_$` 开头。

## State 模式

推荐 `sealed class` + `record` 状态：

```dart
@immutable
sealed class XxxState {
  const XxxState();
  const factory XxxState.initial() = XxxInitial;
  const factory XxxState.loading() = XxxLoading;
  const factory XxxState.loaded(Xxx data) = XxxLoaded;
  const factory XxxState.error(AppException error) = XxxError;
}
```

消费方用 `switch` 表达式穷尽处理：

```dart
final state = ref.watch(xxxNotifierProvider);
return switch (state) {
  XxxInitial() => const _InitialView(),
  XxxLoading() => const _LoadingView(),
  XxxLoaded(:final data) => _LoadedView(data: data),
  XxxError(:final error) => _ErrorView(error: error),
};
```

## AsyncNotifier（自动 dispose 列表）

```dart
@riverpod
class PostList extends _$PostList {
  @override
  Future<List<Post>> build() async {
    final repo = ref.read(postRepositoryProvider);
    return repo.list();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}
```

`ref.invalidateSelf()` 触发重新 `build()`，常用于下拉刷新。

## ref 三大操作

| 操作 | 用途 | 何时用 |
|------|------|--------|
| `ref.watch(provider)` | 订阅 + 同步读 | build / 派生值 |
| `ref.read(provider)` | 一次性读 | 事件回调（onPressed） |
| `ref.listen(provider, cb)` | 订阅 + 监听变化 | 副作用（导航、SnackBar） |

**错误**：
- ❌ 在 `build()` 里 `ref.read`（应该 `ref.watch`）
- ❌ 在事件回调里 `ref.watch`（应该 `ref.read`）
- ❌ 把 `ref` 存到 State 字段外

## AutoDispose 默认开

- 默认所有 provider 是 autoDispose（页面销毁时自动清理）
- 跨页面共享的才用 `@Riverpod(keepAlive: true)`
- 比如 `currentUserProvider` 全局共享 → keepAlive

## Family（参数化）

```dart
@riverpod
Future<Post> post(Ref ref, String id) async {
  final repo = ref.read(postRepositoryProvider);
  return repo.byId(id);
}

// 用法
final post = ref.watch(postProvider('abc-123'));
```

`ref` 是新版 `Ref<T>`（不需指明类型，由生成器补）。

## 派生 Provider

```dart
@riverpod
List<Post> filteredPosts(Ref ref) {
  final posts = ref.watch(postListProvider).valueOrNull ?? [];
  final keyword = ref.watch(searchKeywordProvider);
  if (keyword.isEmpty) return posts;
  return posts.where((p) => p.title.contains(keyword)).toList();
}
```

## 依赖反转：注入而非读

```dart
@riverpod
class OrderNotifier extends _$OrderNotifier {
  @override
  OrderState build() {
    // ✅ 依赖以 Provider 形式注入，单元测试时 override
    final userId = ref.watch(currentUserIdProvider);
    return const OrderState.initial();
  }
}
```

## 不要在 controller 里持有 BuildContext

- Notifier 不接 `BuildContext`
- 需要 context 用 `ref.read` 拿 service / provider
- 显示 SnackBar 在 UI 层做（`ref.listen` 监听 + UI 触发）

```dart
// ✅ 正确：controller 发事件，UI 层 listen
ref.listen(authNotifierProvider, (prev, next) {
  next.map(
    success: (_) => ScaffoldMessenger.of(context).showSnackBar(...),
    error: (e) => ScaffoldMessenger.of(context).showSnackBar(...),
  );
});
```

## 一次性任务（init / refresh / retry）

```dart
@riverpod
class Bootstrap extends _$Bootstrap {
  @override
  void build() {
    final storage = ref.read(secureStorageProvider);
    Future.microtask(() async {
      final token = await storage.read('token');
      if (token != null) {
        ref.read(currentUserProvider.notifier).restore(token);
      }
    });
  }
}
```

## 测试

```dart
testWidgets('loads posts', (tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        postListProvider.overrideWith((ref) => Future.value([mockPost])),
      ],
      child: const PostListPage(),
    ),
  );
  await tester.pumpAndSettle();
  expect(find.text(mockPost.title), findsOneWidget);
});
```

## 错误模式

- ❌ 手动写 `part 'foo.g.dart';` 内容
- ❌ 用 `Provider` 泛型类的旧 API
- ❌ 在 build() 里 `await`（会导致 Provider 永远不结束）
- ❌ 在 `Future.microtask` 里读 `ref.read` 触发循环依赖
- ❌ 用 `StateProvider` 存复杂对象（用 Notifier）

## 生成代码

```bash
dart run build_runner build --delete-conflicting-outputs
```

修改了带 `@riverpod` 注解的文件后必须跑一次。

## 何时 keepAlive

| 场景 | keepAlive |
|------|-----------|
| 列表 / 表单 / 详情页状态 | false（autoDispose） |
| `currentUserProvider` 等全局单例 | true |
| 主题 / Locale / AppConfig | true |
| 一次性 fetch（如启动加载配置） | true |
