import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

class AdaptiveDrawer extends StatelessWidget {
  const AdaptiveDrawer({
    super.key,
    this.child,
    this.semanticLabel,
    this.elevation = 8,
    this.shadowColor,
    this.surfaceTintColor,
    this.backgroundColor,
    this.width,
  });

  final Widget? child;
  final String? semanticLabel;
  final double elevation;
  final Color? shadowColor;
  final Color? surfaceTintColor;
  final Color? backgroundColor;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: child,
      semanticLabel: semanticLabel,
      elevation: elevation,
      shadowColor: shadowColor,
      surfaceTintColor: surfaceTintColor,
      backgroundColor: backgroundColor,
      width: width,
    );
  }
}

class AdaptiveDrawerHeader extends StatelessWidget {
  const AdaptiveDrawerHeader({
    super.key,
    this.child,
    this.decoration,
    this.margin = EdgeInsets.zero,
    this.padding = const EdgeInsets.fromLTRB(16, 16, 16, 8),
    this.duration = const Duration(milliseconds: 250),
    this.curve = Curves.fastOutSlowIn,
  });

  final Widget? child;
  final Decoration? decoration;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry padding;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return Container(
        margin: margin,
        padding: padding,
        decoration:
            decoration ??
            BoxDecoration(
              border: Border(
                bottom: BorderSide(color: CupertinoColors.systemGrey5),
              ),
            ),
        child: child,
      );
    }

    return DrawerHeader(
      decoration: decoration,
      margin: margin,
      padding: padding,
      duration: duration,
      curve: curve,
      child: child,
    );
  }
}
