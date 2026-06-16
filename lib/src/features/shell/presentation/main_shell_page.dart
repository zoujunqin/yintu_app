import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spring_slumber_app/src/const/shell_router_enum.dart';
import 'package:spring_slumber_app/src/features/follow/presentation/follow_page.dart';
import 'package:spring_slumber_app/src/features/home/presentation/home_page.dart';
import 'package:spring_slumber_app/src/features/message/presentation/message_page.dart';
import 'package:spring_slumber_app/src/features/user_center/presentation/user_center_page.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';
import 'package:spring_slumber_app/src/shared/widgets/main_bottom_nav.dart';

/// 4 tab + 中央 + 按钮 Shell — 取代 4 个独立路由的「页面切换」形式。
///
/// 通过 [IndexedStack] 同时挂载 4 个内容组件（[HomePage] /
/// [FollowPage] / [MessagePage] / [UserCenterPage]），
/// 点击底部 [MainBottomNav] 切换当前显示的子页面；中心 `+` 触发创建动作。
///
/// 切 tab 时会同步 `go_router` URL，确保深链（如 `/`、`/follow`）
/// 与 `MainShellPage` 行为一致。`/search` 不在 shell 内，作为独立路由。
///
/// 路由层用的 [MainShellScaffold] 是这个组件的 go_router 适配版，结构上等价。
class MainShellPage extends StatefulWidget {
  const MainShellPage({super.key, this.initialTab = ShellRouterEnum.home});

  /// 初始激活的 tab；不能是 [ShellRouterEnum.create]（中央按钮不是 tab）。
  final ShellRouterEnum initialTab;

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  late ShellRouterEnum _currentTab;

  /// 真实 tab → 路由路径；[ShellRouterEnum.create] 不在表里。
  static const _tabToRoute = <ShellRouterEnum, String>{
    ShellRouterEnum.home: '/',
    ShellRouterEnum.follow: '/follow',
    ShellRouterEnum.message: '/message',
    ShellRouterEnum.me: '/me',
  };

  @override
  void initState() {
    super.initState();
    _currentTab = widget.initialTab == ShellRouterEnum.create
        ? ShellRouterEnum.home
        : widget.initialTab;
  }

  void _onTabTap(ShellRouterEnum tab) {
    if (tab == ShellRouterEnum.create) {
      _onCreateTap();
      return;
    }
    if (tab == _currentTab) return;
    setState(() => _currentTab = tab);
    context.go(_tabToRoute[tab]!);
  }

  void _onCreateTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('即将打开创作面板…'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// [IndexedStack] children 顺序与 [ShellRouterEnum.values] 一致：
  /// `home` / `follow` / `create`（占位）/ `inbox` / `me`。
  static const _stackChildren = <Widget>[
    HomePage(),
    FollowPage(),
    SizedBox.shrink(),
    MessagePage(),
    UserCenterPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: ShellRouterEnum.values.indexOf(_currentTab),
        children: _stackChildren,
      ),
      bottomNavigationBar: MainBottomNav(
        current: _currentTab,
        onTap: _onTabTap,
      ),
    );
  }
}
