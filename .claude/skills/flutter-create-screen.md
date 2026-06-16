---
name: flutter-create-screen
description: 新建 Flutter 页面（Page + 路由 + Body + Riverpod 骨架）
---

# flutter-create-screen

## 适用场景

- 用户说"加一个 XXX 页"、"做一个 XXX 页面"、"建一个 XXX 路由"等
- 需要新增一个完整的页面 Widget 并接入路由

## 输入参数

用户需要提供（或从对话中提取）：
- 页面名（中英文）
- 路由路径（如 `/settings`、`/order/detail`）
- 页面是否需要参数（id / slug 等）
- 是否需要全局 state（Riverpod controller）
- 是否需要网络请求
- 是否要进入底部 tab 体系

## 执行步骤

### 1. 路由登记

修改 `lib/src/app/router.dart`：

```dart
// 1. AppRoute 枚举加一条
enum AppRoute {
  // ... existing
  newPage('/new-page', 'newPage');
}

// 2. 路由表加一条
GoRoute(
  path: AppRoute.newPage.path,
  name: AppRoute.newPage.routeName,
  builder: (context, state) => const NewPage(),
  routes: [
    // 子路由（如有）
  ],
),
```

如果新页面**进 shell**（底部 tab 体系内），在 `StatefulShellRoute.indexedStack` 的 `branches` 里加一个 `StatefulShellBranch`，并把它放入 `MainShellScaffold` 的 `IndexedStack.children` 顺序位置。

### 2. Body 组件（强制）

```dart
// 文件：lib/src/features/<feature>/presentation/new_page.dart

class NewPageBody extends StatelessWidget {
  const NewPageBody({super.key, this.id});
  final String? id;

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      backgroundColor: AppColors.background,
      appBar: AdaptiveAppBar(
        title: Text(/* t.xxx or hardcoded */),
      ),
      body: /* ... */,
    );
  }
}
```

### 3. Page 包装层（保留独立访问能力）

```dart
class NewPage extends StatelessWidget {
  const NewPage({super.key, this.id, this.onTabChange});
  final String? id;
  final ValueChanged<int>? onTabChange;

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      body: const NewPageBody(/* params */),
      bottomNavigationBar: MainBottomNav(/* 视情况 */),
    );
  }
}
```

### 4. 如果需要 state

在 `lib/src/features/<feature>/application/` 加：
- `<entity>_state.dart`：`sealed class` 状态
- `<entity>_notifier.dart`：`@riverpod class XxxNotifier extends _$XxxNotifier`

```dart
@riverpod
class NewPageNotifier extends _$NewPageNotifier {
  @override
  NewPageState build() => const NewPageState.initial();

  Future<void> load() async {
    state = const NewPageState.loading();
    try {
      final data = await ref.read(repoProvider).fetch();
      state = NewPageState.loaded(data);
    } on AppException catch (e) {
      state = NewPageState.error(e);
    }
  }
}
```

### 5. l10n

如果用了文案，在 `lib/l10n/app_en.arb` 和 `lib/l10n/app_zh.arb` 加 key，跑 `flutter gen-l10n`。

### 6. 测试

`test/widget/features/<feature>/presentation/new_page_test.dart` 至少写一个 widget test。

## 自检清单

- [ ] `AppRoute` 枚举已加
- [ ] 路由在 `router.dart` 注册
- [ ] `*PageBody` 与 `*Page` 双层（Page 含 bottom nav 时）
- [ ] 仅用 `Adaptive*` 组件，**没有** `Material` / `Cupertino` / `Scaffold` / `InkWell` 原生
- [ ] 颜色 / 间距走 `AppColors`，没硬编码 `Color(0xFF...)`
- [ ] 文案走 `t.xxx`，没硬编码字符串
- [ ] 异步用 `try/catch AppException`
- [ ] 跑 `flutter analyze` 0 issues
- [ ] 跑 `flutter test` 通过
- [ ] 跑 `flutter gen-l10n`（如改了 ARB）

## 反模式（必须避免）

- ❌ 直接用 `Scaffold(...)` / `AppBar(...)` / `InkWell(...)`
- ❌ 在 Page 里直接写大段 `Column(children: [Text, Row, ...])` 不拆 Widget
- ❌ `print` 调试
- ❌ 写完不跑 analyze / test
- ❌ 路由跳转用 `Navigator.push` 而不是 `context.go/push`
- ❌ 页面参数用全局变量传递
- ❌ 写 `foo_ios.dart` / `foo_android.dart`
