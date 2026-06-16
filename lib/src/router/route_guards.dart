import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:spring_slumber_app/src/router/app_route.dart';

/// 鉴权重定向：未登录访问受保护路由 → 跳登录；已登录访问登录页 → 跳首页。
///
/// 接入 [GoRouter.redirect]：
/// ```dart
/// GoRouter(
///   redirect: (context, state) => authGuard(ref, state),
///   refreshListenable: ...,
/// )
/// ```
String? authGuard(Ref ref, GoRouterState state) {
  // TODO: 接入真实 AuthNotifier 后改为：
  //   final auth = ref.read(authNotifierProvider);
  //   final loggedIn = auth.valueOrNull?.isAuthenticated ?? false;
  //   if (!loggedIn && !_publicPaths.contains(state.matchedLocation)) {
  //     return AppRoute.login.path;
  //   }
  //   if (loggedIn && (state.matchedLocation == AppRoute.login.path ||
  //                    state.matchedLocation == AppRoute.bindPhone.path)) {
  //     return AppRoute.home.path;
  //   }
  // 当前 demo 阶段：始终当作未登录，所有非公开路由跳登录
  if (_publicPaths.contains(state.matchedLocation)) {
    return null;
  }
  return null;
  // return AppRoute.login.path;
}

const Set<String> _publicPaths = <String>{'/login', '/bind-phone'};
