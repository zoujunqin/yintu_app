import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:spring_slumber_app/src/core/config/app_config.dart';
import 'package:spring_slumber_app/src/features/chat/presentation/chat_page.dart';
import 'package:spring_slumber_app/src/features/follow/presentation/follow_page.dart';
import 'package:spring_slumber_app/src/features/home/presentation/home_page.dart';
import 'package:spring_slumber_app/src/features/login/presentation/login_page.dart';
import 'package:spring_slumber_app/src/features/message/presentation/message_page.dart';
import 'package:spring_slumber_app/src/features/phone_bind/presentation/phone_bind_page.dart';
import 'package:spring_slumber_app/src/features/search/presentation/search_page.dart';
import 'package:spring_slumber_app/src/features/settings/presentation/settings_page.dart';
import 'package:spring_slumber_app/src/features/user_center/presentation/user_center_page.dart';
import 'package:spring_slumber_app/src/features/user_info/presentation/user_info_page.dart';

import 'package:spring_slumber_app/src/router/app_route.dart';
import 'package:spring_slumber_app/src/router/main_shell_scaffold.dart';
import 'package:spring_slumber_app/src/router/route_error_page.dart';
import 'package:spring_slumber_app/src/router/route_guards.dart';
import 'package:spring_slumber_app/src/router/router_observer.dart';

/// 全局 [GoRouter] Provider。
///
/// 整个 App 只持有唯一一个 `GoRouter` 实例（由 [ProviderScope] 注入）。
/// 页面里通过 `ref.watch(routerProvider)` 取，或直接 `context.go/push`。
///
/// ## 特性
/// - **StatefulShellRoute.indexedStack**：4 tab 单页 Shell（首页 / 关注 / 消息 / 我的）
/// - **redirect** 鉴权重定向：未登录访问受保护路由 → 跳登录
/// - **refreshListenable**：状态变化触发 redirect 重跑
/// - **observers**：埋点 / 路由历史
/// - **errorBuilder**：404 / 解析错误兜底
/// - **named routes**：所有路由都有 [AppRoute.routeName]，优先 `context.goNamed(...)`
final routerProvider = Provider<GoRouter>((ref) {
  final config = ref.watch(appConfigProvider);

  // refreshListenable：监听任意 Provider 变化重跑 redirect
  // 当前 demo 阶段没有真实 AuthNotifier，桥接一个占位 Listenable（永远不刷新）
  // 接入真实 AuthNotifier 后改为：
  //   final authStream = ref.watch(authNotifierProvider.stream);
  //   refresh = GoRouterRefreshStream(authStream);
  final refresh = ValueNotifier<int>(0);

  final router = GoRouter(
    debugLogDiagnostics: config.enableVerboseLogs,
    initialLocation: AppRoute.home.path,
    refreshListenable: refresh,
    redirect: (context, state) => authGuard(ref, state),
    observers: ref.watch(routerObserversProvider),
    routes: <RouteBase>[
      // ── 鉴权 / 启动流 ────────────────────────────────────
      GoRoute(
        path: AppRoute.login.path,
        name: AppRoute.login.routeName,
        builder: (_, _) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoute.bindPhone.path,
        name: AppRoute.bindPhone.routeName,
        builder: (_, _) => const PhoneBindPage(),
      ),

      // ── 主 Shell：4 个 tab 目的地 + 中心 + 按钮 ──────────
      // StatefulShellRoute.indexedStack 保留各 tab 状态
      // 注：顶层 shell 不要设 parentNavigatorKey（go_router 17.x）
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          // tab 0: 首页
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoute.home.path,
                name: AppRoute.home.routeName,
                builder: (_, _) => const HomePage(),
              ),
            ],
          ),
          // tab 1: 关注
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoute.follow.path,
                name: AppRoute.follow.routeName,
                builder: (_, _) => const FollowPage(),
              ),
            ],
          ),
          // tab 2: 消息
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoute.message.path,
                name: AppRoute.message.routeName,
                builder: (_, _) => const MessagePage(),
              ),
            ],
          ),
          // tab 3: 我的
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoute.userCenter.path,
                name: AppRoute.userCenter.routeName,
                builder: (_, _) => const UserCenterPage(),
              ),
            ],
          ),
        ],
      ),

      // ── 独立路由（不在 Shell 内） ───────────────────────
      GoRoute(
        path: AppRoute.search.path,
        name: AppRoute.search.routeName,
        builder: (_, _) => const SearchPage(),
      ),
      GoRoute(
        path: AppRoute.settings.path,
        name: AppRoute.settings.routeName,
        builder: (_, _) => const SettingsPage(),
        routes: <RouteBase>[
          GoRoute(
            path: 'account',
            name: AppRoute.settingsAccount.routeName,
            builder: (_, _) => const SettingsPage(),
          ),
          GoRoute(
            path: 'notifications',
            name: AppRoute.settingsNotifications.routeName,
            builder: (_, _) => const SettingsPage(),
          ),
          GoRoute(
            path: 'privacy',
            name: AppRoute.settingsPrivacy.routeName,
            builder: (_, _) => const SettingsPage(),
          ),
          GoRoute(
            path: 'about',
            name: AppRoute.settingsAbout.routeName,
            builder: (_, _) => const SettingsPage(),
          ),
        ],
      ),
      GoRoute(
        path: AppRoute.userInfo.path,
        name: AppRoute.userInfo.routeName,
        builder: (_, _) => const UserInfoPage(),
      ),
      GoRoute(
        path: AppRoute.chat.path,
        name: AppRoute.chat.routeName,
        builder: (_, _) => const ChatPage(),
      ),
    ],
    errorBuilder: (context, state) => RouteErrorPage(error: state.error),
  );

  ref.onDispose(() {
    refresh.dispose();
    router.dispose();
  });
  return router;
});
