import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

class AdaptivePageRoute<T> extends PageRoute<T> {
  AdaptivePageRoute({
    required this.builder,
    this.title,
    this.maintainState = true,
    this.fullscreenDialog = false,
    this.allowSnapshotting = true,
    super.settings,
  });

  final WidgetBuilder builder;
  final String? title;

  @override
  final bool maintainState;

  @override
  final bool fullscreenDialog;

  @override
  final bool allowSnapshotting;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 350);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return builder(context);
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return CupertinoPageTransition(
        primaryRouteAnimation: animation,
        secondaryRouteAnimation: secondaryAnimation,
        linearTransition: fullscreenDialog,
        child: child,
      );
    }

    return FadeUpwardsPageTransitionsBuilder().buildTransitions(
      this,
      context,
      animation,
      secondaryAnimation,
      child,
    );
  }

  static Route<T> build<T>({
    required WidgetBuilder builder,
    String? title,
    bool fullscreenDialog = false,
    bool maintainState = true,
    RouteSettings? settings,
  }) {
    return AdaptivePageRoute<T>(
      builder: builder,
      title: title,
      fullscreenDialog: fullscreenDialog,
      maintainState: maintainState,
      settings: settings,
    );
  }
}

extension AdaptiveNavigator on Navigator {
  static Future<T?> pushAdaptive<T extends Object?>(
    BuildContext context,
    Widget page, {
    String? title,
  }) {
    return Navigator.push<T>(
      context,
      AdaptivePageRoute<T>(builder: (_) => page, title: title),
    );
  }
}
