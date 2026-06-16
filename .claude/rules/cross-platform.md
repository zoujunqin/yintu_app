# 跨平台适配规范（iOS / Android / 鸿蒙）

## 概览

- 项目同时支持 iOS、Android、鸿蒙
- UI 行为、动效、触感反馈三个平台必须一致
- 通过 `shared/adaptive/` 抽象跨端差异

## 平台判断

```dart
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

final platform = currentAdaptivePlatform();
if (platform.isApple) { ... }   // iOS / iPadOS
if (platform.isAndroid) { ... } // Android
// 鸿蒙走 Android 分支（Flutter 编译时识别为 Android）
```

**不要写**：
- ❌ `Platform.isIOS`（用 `currentAdaptivePlatform().isApple`）
- ❌ `Theme.of(context).platform == TargetPlatform.iOS`（在 widget tree 中太晚）
- ❌ 文件名带 `_ios.dart` / `_android.dart`（同一文件内用 if 分支）

## Adaptive 组件清单

| 组件 | 用途 | 平台差异 |
|------|------|----------|
| `AdaptiveScaffold` | 页面容器 | iOS → `CupertinoPageScaffold`；其它 → `Material Scaffold` |
| `AdaptiveAppBar` | 顶部栏 | iOS → `CupertinoNavigationBar`；其它 → `AppBar` |
| `AdaptiveIcon` | 图标 | iOS 优先 Cupertino 映射；其它保持 Material |
| `AdaptiveIconButton` | 圆形点击按钮 | iOS → `CupertinoButton` 44x44 最小；其它 → `IconButton` |
| `AdaptiveButton` | 主按钮 | iOS → `CupertinoButton.filled`；其它 → `FilledButton` |
| `AdaptiveTextField` | 输入框 | iOS → `CupertinoTextField`；其它 → `TextField` |
| `AdaptiveInkWell` | 点击反馈 | iOS → `GestureDetector`（无 ripple）；其它 → `InkWell`（ripple） |
| `AdaptiveCard` | 卡片 | iOS → `CupertinoContainer`；其它 → `Card` |
| `AdaptiveListTile` | 列表行 | iOS → `CupertinoListTile`；其它 → `ListTile` |
| `AdaptiveDialog` | 弹窗 | iOS → `CupertinoAlertDialog`；其它 → `AlertDialog` |
| `AdaptiveSheet` | 底部抽屉 | iOS → `CupertinoModalPopup`；其它 → `showModalBottomSheet` |
| `AdaptiveSegmentedControl` | 分段控件 | iOS → `CupertinoSlidingSegmentedControl`；其它 → Material `TabBar` |
| `AdaptiveRefreshIndicator` | 下拉刷新 | iOS → `CupertinoSliverRefreshControl`；其它 → `RefreshIndicator` |
| `AdaptiveNavBar` | 底部 tab 栏 | iOS → `CupertinoTabBar`；其它 → `NavigationBar` |

**写新页面时一律用 `AdaptiveScaffold` + `AdaptiveXxx`**，不要直接用 Material / Cupertino 原生。

## SafeArea & 边距

- 任何全屏 Page **必须**包 `SafeArea`
- 底部有 BottomNav / TabBar 时：`SafeArea(bottom: false, top: true)`（让 nav 延伸到底）
- 刘海 / 灵动岛：用 `MediaQuery.padding.top`（不要 hardcode 44）

## 字号 / 触摸目标

- 最小可点击区域 **44x44**（iOS HIG）/ 48x48（Material）— 取大值
- 文本最小字号 **12pt**（无障碍下限）
- 标题到正文的字号比 ≥ 1.25

## 动效时长（三个平台统一）

| 类型 | 时长 |
|------|------|
| 微交互（按下、悬停） | 100-150ms |
| 状态切换（选中、激活） | 200-300ms |
| 页面切换 | 300-400ms（用 `Curves.easeOutCubic`） |
| 长动效（Hero） | 400-600ms |
| 缓动 | 默认 `Curves.easeInOutCubic`；页面进入 `Curves.easeOutCubic`；退出 `Curves.easeInCubic` |

## 触感反馈

iOS 用 `HapticFeedback.lightImpact()` / `mediumImpact()` / `heavyImpact()`；Android / 鸿蒙依赖系统是否支持，无则静默。

```dart
void _onTapWithFeedback() {
  HapticFeedback.lightImpact();
  // 业务逻辑
}
```

封装在 `AdaptiveInkWell` / `AdaptiveIconButton` 里，调用方不需要手动调。

## 鸿蒙特殊点

- Flutter 编译为 Android（基于 OpenHarmony），`Platform.isAndroid` = true
- 鸿蒙的 `MediaQuery` 行为同 Android
- 鸿蒙**没有** GMS（Google Mobile Services），涉及 `firebase_messaging` / `google_maps` 时要做条件加载
- 鸿蒙推荐用 `@ohos/flutter_ohos` 适配（不在本项目范围）

## 主题 / 暗色

```dart
final brightness = MediaQuery.platformBrightnessOf(context);
final isDark = brightness == Brightness.dark;
```

- **同时**实现 light / dark theme
- 系统跟随：`ThemeMode.system`（默认）
- 用户偏好存到 `SharedPreferences`，启动时读

## 字体

- 默认用 `google_fonts` 包（`Plus Jakarta Sans` + `Inter` + `JetBrains Mono`）
- `Plus Jakarta Sans`：标题
- `Inter`：正文
- `JetBrains Mono`：代码 / 标签

## 资源

- 图片放 `assets/images/`，声明在 `pubspec.yaml` 的 `flutter.assets`
- 字体放 `assets/fonts/`
- 颜色全部走 `AppColors`（不要硬编码 `Color(0xFF...)`）
- 间距走标准 token（4/8/12/16/20/24/32）

## 必须避免

- ❌ 在 UI 直接用 `Material` / `Cupertino` Widget（永远用 `Adaptive*`）
- ❌ `Platform.isIOS`（用 `currentAdaptivePlatform().isApple`）
- ❌ 平台分支用 `if (Platform.isAndroid) ...`（写运行时分支 OK，但避免文件级分支）
- ❌ 触摸目标 < 44x44
- ❌ 动效时长 < 100ms 或 > 600ms
- ❌ 颜色硬编码
- ❌ 忽略 SafeArea

## 测试

```dart
testWidgets('iOS uses CupertinoTabBar', (tester) async {
  await tester.pumpWidget(/* override adaptive platform to iOS */);
  expect(find.byType(CupertinoTabBar), findsOneWidget);
});
```

`shared/adaptive/adaptive_platform.dart` 应当提供 `setTestPlatform(...)` 钩子用于测试。
