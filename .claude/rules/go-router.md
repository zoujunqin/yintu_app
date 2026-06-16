# GoRouter 17 路由规范

## 概览

- `go_router: ^17.2.2`
- 顶层路由用 `StatefulShellRoute.indexedStack` 做底部 tab shell
- 普通路由用 `GoRoute`
- 重定向用 `redirect:`

## 入口

```dart
final routerProvider = Provider<GoRouter>((ref) {
  final config = ref.watch(appConfigProvider);
  return GoRouter(
    debugLogDiagnostics: config.enableVerboseLogs,
    initialLocation: AppRoute.home.path,
    redirect: (context, state) => _guardAuth(ref, state),
    routes: <RouteBase>[
      // 顶层 shell
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShellScaffold(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/', builder: (_, _) => const HomePageBody()),
          ]),
          // ... 4 个分支
        ],
      ),
      // 普通路由
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsPage(),
        routes: [
          GoRoute(
            path: 'detail/:id',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return SettingsDetailPage(id: id);
            },
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => RouteErrorPage(error: state.error),
  );
});
```

## 路由命名 / 集中枚举

```dart
enum AppRoute {
  home('/', 'home'),
  search('/search', 'search'),
  follow('/follow', 'follow'),
  message('/message', 'message'),
  userCenter('/me', 'me'),
  settings('/settings', 'settings'),
  userInfo('/user-info', 'user-info'),
  chat('/chat', 'chat');

  const AppRoute(this.path, this.routeName);
  final String path;
  final String routeName;
}
```

调用时 `context.go(AppRoute.settings.path)`，避免散落字符串。

## Shell（多 tab 容器）

**原则**：每个 tab 用 `StatefulShellBranch` 包裹一组路由。`indexedStack` 保留各 tab 状态（滚动位置、表单输入等）。

```dart
StatefulShellRoute.indexedStack(
  builder: (context, state, navigationShell) =>
      MainShellScaffold(navigationShell: navigationShell),
  branches: [
    StatefulShellBranch(routes: [GoRoute(path: '/', ...)]),
    StatefulShellBranch(routes: [GoRoute(path: '/follow', ...)]),
    // ...
  ],
)
```

切换 tab：
```dart
navigationShell.goBranch(
  i,
  initialLocation: i == navigationShell.currentIndex, // 同一 tab 二次点：回到顶部
);
```

**注意**：顶层 shell **不要** 设置 `parentNavigatorKey`（go_router 17.x）；让它默认走 root navigator。

## 跳转 API

| 场景 | API |
|------|-----|
| 替换当前栈 | `context.go('/path')` |
| 压入栈（可返回） | `context.push('/path')` |
| 带参数 | `context.push('/detail/$id', extra: { 'k': v })` |
| 读参 | `state.pathParameters['id']` 或 `state.uri.queryParameters['k']` |
| 命名 | `context.goNamed('home')` |
| 弹栈 | `Navigator.pop()` / `context.pop()` |

## 认证重定向

```dart
GoRouter(
  redirect: (context, state) {
    final loggedIn = ref.read(authNotifierProvider).isAuthenticated;
    final loggingIn = state.matchedLocation == AppRoute.login.path;
    if (!loggedIn && !loggingIn) return AppRoute.login.path;
    if (loggedIn && loggingIn) return AppRoute.home.path;
    return null;
  },
  refreshListenable: GoRouterRefreshStream(ref.watch(authNotifierProvider.stream)),
)
```

`GoRouterRefreshStream` 是社区标准适配器（订阅 provider stream 触发路由刷新）。

## 错误页

```dart
errorBuilder: (context, state) => RouteErrorPage(error: state.error),
```

`state.error` 是 `GoException` / `Exception`，显示友好回退页。

## 深链

- 路径参数：`/detail/:id`，`state.pathParameters['id']`
- Query：`/search?q=foo`，`state.uri.queryParameters['q']`
- 携带复杂对象：避免用 query（URL 长度有限）；用 `extra`（但 `extra` 不会跨页面重建传递）
- 推荐：传 id，UI 层再 `ref.watch(itemProvider(id))`

## 嵌套路由

```dart
GoRoute(
  path: '/settings',
  builder: (_, _) => const SettingsPage(),
  routes: [
    GoRoute(
      path: 'account',
      builder: (_, _) => const AccountPage(),
    ),
  ],
)
```

完整 URL：`/settings/account`。子路由共享父 shell（如果父是 StatefulShellRoute 的分支内）。

## 与 Widget 集成

### 顶部 AppBar 的返回
```dart
onPressed: () {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go('/');  // 兜底
  }
}
```

### 监听 URL 变化
```dart
// 在 StatefulWidget
@override
void didChangeDependencies() {
  super.didChangeDependencies();
  final id = GoRouterState.of(context).pathParameters['id'];
}
```

## 必须避免

- ❌ 用 `Navigator.push` 直接跳转（破坏深链 + 拦截不到）
- ❌ 路由名散落字符串（用 `AppRoute` 枚举）
- ❌ shell 内嵌套 shell（多层 `StatefulShellRoute` 行为未定义）
- ❌ 路由跳转用 `BuildContext` 跨异步使用（要先 `if (!mounted) return;`）
- ❌ 顶层 `StatefulShellRoute` 设 `parentNavigatorKey`（用默认）
- ❌ `errorBuilder` 返回空 Widget（至少显示降级 UI）

## 测试

```dart
testWidgets('redirects unauthenticated user to login', (tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [authNotifierProvider.overrideWith(_MockAuth())],
      child: const MyApp(),
    ),
  );
  expect(find.byType(LoginPage), findsOneWidget);
});
```
