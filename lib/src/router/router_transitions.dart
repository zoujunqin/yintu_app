import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// 自定义页面转场集合。
///
/// 用法（在 [GoRouter] 构造里给特定路由配 `pageBuilder`）：
/// ```dart
/// GoRoute(
///   path: '/detail/:id',
///   pageBuilder: (context, state) => fadeThroughPage(
///     key: state.pageKey,
///     child: DetailPage(id: state.pathParameters['id']!),
///   ),
/// )
/// ```
class FadeThroughTransitionPage<T> extends Page<T> {
  const FadeThroughTransitionPage({required LocalKey key, required this.child})
    : super(key: key);

  final Widget child;

  @override
  Route<T> createRoute(BuildContext context) {
    return PageRouteBuilder<T>(
      settings: this,
      pageBuilder: (_, _, _) => child,
      transitionDuration: const Duration(milliseconds: 300),
      reverseTransitionDuration: const Duration(milliseconds: 250),
      transitionsBuilder: (_, animation, _, child) {
        final fadeIn = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(opacity: fadeIn, child: child);
      },
    );
  }
}

Page<T> fadeThroughPage<T>({required LocalKey key, required Widget child}) {
  return FadeThroughTransitionPage<T>(key: key, child: child);
}

class SlideUpTransitionPage<T> extends Page<T> {
  const SlideUpTransitionPage({required LocalKey key, required this.child})
    : super(key: key);

  final Widget child;

  @override
  Route<T> createRoute(BuildContext context) {
    return PageRouteBuilder<T>(
      settings: this,
      pageBuilder: (_, _, _) => child,
      transitionDuration: const Duration(milliseconds: 300),
      reverseTransitionDuration: const Duration(milliseconds: 250),
      transitionsBuilder: (_, animation, _, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.08),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        );
      },
    );
  }
}

Page<T> slideUpPage<T>({required LocalKey key, required Widget child}) {
  return SlideUpTransitionPage<T>(key: key, child: child);
}
