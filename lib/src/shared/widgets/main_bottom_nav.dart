import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/const/shell_router_enum.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';

/// 音图底部导航 — 5 槽位布局 `[home, follow, create, inbox, me]`。
///
/// 把 [ShellRouterEnum] 映射到图标 / label（i18n），并暴露稳定的
/// `current: ShellRouterEnum` / `onTap: (ShellRouterEnum) =>`
/// API 给业务层用。平台相关的渲染委托给 [AdaptiveMainBottomBar]。
class MainBottomNav extends StatelessWidget {
  const MainBottomNav({super.key, required this.current, required this.onTap});

  /// 当前激活的 tab。
  final ShellRouterEnum current;

  /// 点击任意槽位触发；调用方根据 [ShellRouterEnum] 决定是切 tab
  /// 还是执行创作动作。
  final ValueChanged<ShellRouterEnum> onTap;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return AdaptiveMainBottomBar<ShellRouterEnum>(
      currentId: current,
      onTap: onTap,
      items: <AdaptiveMainBottomBarItem<ShellRouterEnum>>[
        AdaptiveMainBottomBarItem(
          id: ShellRouterEnum.home,
          icon: Icons.home_outlined,
          activeIcon: Icons.home_rounded,
          label: t.home,
        ),
        AdaptiveMainBottomBarItem(
          id: ShellRouterEnum.follow,
          icon: Icons.subscriptions_outlined,
          activeIcon: Icons.subscriptions_rounded,
          label: t.follow,
        ),
        AdaptiveMainBottomBarItem(
          id: ShellRouterEnum.create,
          icon: Icons.add_rounded,
          activeIcon: Icons.add_rounded,
          label: t.createPost,
        ),
        AdaptiveMainBottomBarItem(
          id: ShellRouterEnum.message,
          icon: Icons.mail_outline_rounded,
          activeIcon: Icons.mail_rounded,
          label: t.inbox,
        ),
        AdaptiveMainBottomBarItem(
          id: ShellRouterEnum.me,
          icon: Icons.person_outline_rounded,
          activeIcon: Icons.person_rounded,
          label: t.me,
        ),
      ],
    );
  }
}
