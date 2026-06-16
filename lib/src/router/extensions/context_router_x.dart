import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'package:spring_slumber_app/src/router/app_route.dart';

/// 类型化路由跳转扩展。
///
/// 禁止散落字符串，调用方一律走 `AppRoute` 枚举：
/// ```dart
/// context.goRoute(AppRoute.settings);
/// context.pushRoute(AppRoute.chat, extra: {'peerId': '123'});
/// ```
extension ContextRouterX on BuildContext {
  /// 替换当前栈跳转到 [route]（语义等价 `context.go(route.path)`）。
  void goRoute(AppRoute route, {Object? extra, Map<String, String>? params}) {
    final uri = _withParams(route.path, params);
    GoRouter.of(this).go(uri, extra: extra);
  }

  /// 命名路由跳转（语义等价 `context.goNamed(route.routeName, ...)`）。
  void goNamedRoute(
    AppRoute route, {
    Map<String, String>? params,
    Map<String, String>? queryParams,
    Object? extra,
  }) {
    GoRouter.of(this).goNamed(
      route.routeName,
      pathParameters: params ?? const {},
      queryParameters: queryParams ?? const {},
      extra: extra,
    );
  }

  /// 压栈（保留来源页，可返回）。语义等价 `context.push(route.path)`。
  void pushRoute(
    AppRoute route, {
    Object? extra,
    Map<String, String>? params,
    Map<String, String>? queryParams,
  }) {
    final uri = _withParams(route.path, params);
    GoRouter.of(this).push(uri, extra: extra);
  }

  /// 替换当前栈顶（语义等价 `context.replace(route.path)`）。
  void replaceRoute(
    AppRoute route, {
    Object? extra,
    Map<String, String>? params,
  }) {
    final uri = _withParams(route.path, params);
    GoRouter.of(this).replace(uri, extra: extra);
  }

  /// 读路径参数。
  String pathParam(String key) {
    final state = GoRouterState.of(this);
    return state.pathParameters[key] ?? '';
  }

  /// 读 query 参数。
  String queryParam(String key, {String fallback = ''}) {
    final state = GoRouterState.of(this);
    return state.uri.queryParameters[key] ?? fallback;
  }

  String _withParams(String path, Map<String, String>? params) {
    if (params == null || params.isEmpty) return path;
    // 简单占位符替换：`/users/:id` + `{id: '123'}` → `/users/123`
    var result = path;
    params.forEach((key, value) {
      result = result.replaceAll(':$key', value);
    });
    return result;
  }
}
