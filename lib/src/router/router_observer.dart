import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// 自定义 [NavigatorObserver]，把每一次 push / pop / replace 都打到日志。
///
/// 接入 [GoRouter]:
/// ```dart
/// GoRouter(observers: [LoggingNavigatorObserver()], ...)
/// ```
///
/// 适合接埋点 / Sentry breadcrumbs / 调试日志。
class LoggingNavigatorObserver extends NavigatorObserver {
  LoggingNavigatorObserver();

  void _log(String event, Route<dynamic>? route, Route<dynamic>? previous) {
    final to = route?.settings.name ?? route?.settings.toString();
    final from = previous?.settings.name ?? previous?.settings.toString();
    developer.log(
      'nav: $event  ${from ?? '-'} -> ${to ?? '-'}',
      name: 'Router',
    );
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _log('push', route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _log('pop', route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    _log('replace', newRoute, oldRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _log('remove', route, previousRoute);
  }
}

/// 收集访问过的路由（用于面包屑 / 推荐）。
class RouteHistoryObserver extends NavigatorObserver {
  RouteHistoryObserver();

  final List<String> _history = <String>[];
  List<String> get history => List.unmodifiable(_history);

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final name = route.settings.name;
    if (name != null) _history.add(name);
    if (_history.length > 50) _history.removeAt(0);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final name = route.settings.name;
    if (name != null && _history.isNotEmpty && _history.last == name) {
      _history.removeLast();
    }
  }
}

/// Provider 暴露全局 observer 列表，注入到 [GoRouter.observers]。
final routerObserversProvider = Provider<List<NavigatorObserver>>((ref) {
  return [LoggingNavigatorObserver(), RouteHistoryObserver()];
});
