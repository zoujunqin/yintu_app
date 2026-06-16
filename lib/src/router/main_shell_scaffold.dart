import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spring_slumber_app/src/const/shell_router_enum.dart';

import 'package:spring_slumber_app/src/router/app_route.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';
import 'package:spring_slumber_app/src/shared/widgets/main_bottom_nav.dart';

/// 单页 Shell 容器：把 [StatefulNavigationShell]（内部已为 IndexedStack）
/// 包成 AdaptiveScaffold + 单一 [MainBottomNav]，保证 5 tab 共用同一根导航栏。
///
/// ## 命名映射
///
/// 路由层 [StatefulShellRoute.indexedStack] 有 4 个分支，对应
/// [AppRoute] 的 `home` / `follow` / `message` / `userCenter`（按
/// [AppRoute.shellIndex] 升序 0..3）。[MainBottomNav] 暴露的
/// [ShellRouterEnum] 多一个中央 `create` 槽位。这里在 Shell 和 Nav 之间
/// 按"名字"做翻译，避免用 `int` 索引传值导致：
///   - shell 索引 2（信息）误点亮 nav 槽位 3，错位一格
///   - 点 nav 中央 `+` 误触发 `goBranch(2)`，跳到信息 tab
class MainShellScaffold extends StatelessWidget {
  const MainShellScaffold({
    required this.navigationShell,
    this.onCreateTap,
    super.key,
  });

  final StatefulNavigationShell navigationShell;

  /// 中央 `+` 按钮（[ShellRouterEnum.create]）点击回调；不传则点击无副作用。
  final VoidCallback? onCreateTap;

  /// 路由分支 → nav 槽位名。中央 `+` 不在映射里（shell 没有 create 分支）。
  static const _branchToTab = <AppRoute, ShellRouterEnum>{
    AppRoute.home: ShellRouterEnum.home,
    AppRoute.follow: ShellRouterEnum.follow,
    AppRoute.message: ShellRouterEnum.message,
    AppRoute.userCenter: ShellRouterEnum.me,
  };

  /// nav 槽位名 → 路由分支。[ShellRouterEnum.create] 不参与，由
  /// [onCreateTap] 处理。
  static const _tabToBranch = <ShellRouterEnum, AppRoute>{
    ShellRouterEnum.home: AppRoute.home,
    ShellRouterEnum.follow: AppRoute.follow,
    ShellRouterEnum.message: AppRoute.message,
    ShellRouterEnum.me: AppRoute.userCenter,
  };

  @override
  Widget build(BuildContext context) {
    final currentBranch = _branchAt(navigationShell.currentIndex);
    final currentTab = _branchToTab[currentBranch]!;

    return AdaptiveScaffold(
      backgroundColor: AppColors.background,
      body: navigationShell,
      bottomNavigationBar: MainBottomNav(
        current: currentTab,
        onTap: (tab) {
          if (tab == ShellRouterEnum.create) {
            onCreateTap?.call();
            return;
          }
          final branch = _tabToBranch[tab]!;
          navigationShell.goBranch(
            branch.shellIndex,
            initialLocation: branch == currentBranch,
          );
        },
      ),
    );
  }

  /// 把 [StatefulNavigationShell.currentIndex]（0..3）翻译成对应的 [AppRoute]。
  /// 越界时回退到 [AppRoute.home]，避免越界访问。
  static AppRoute _branchAt(int index) {
    for (final route in AppRoute.values) {
      if (route.shellIndex == index) return route;
    }
    return AppRoute.home;
  }
}
