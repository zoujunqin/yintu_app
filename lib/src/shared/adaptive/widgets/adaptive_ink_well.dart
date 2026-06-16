import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

/// Adaptive tap-target wrapper.
///
/// - iOS / iPadOS → low-opacity highlight (no ripple)
/// - Android / HarmonyOS → Material [InkWell] ripple
class AdaptiveInkWell extends StatelessWidget {
  const AdaptiveInkWell({
    super.key,
    required this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.onTapDown,
    this.onTapUp,
    this.onTapCancel,
    this.onHighlightChanged,
    this.onHover,
    this.mouseCursor,
    this.focusNode,
    this.canRequestFocus = true,
    this.radius,
    this.borderRadius,
    this.customBorder,
    this.focusColor,
    this.hoverColor,
    this.highlightColor,
    this.splashColor,
    this.splashFactory,
    this.enableFeedback = true,
    this.excludeFromSemantics = false,
    this.containerColor,
    this.width,
    this.height,
    this.minimumSize,
    this.padding,
    this.alignment,
    this.decoration,
    this.child,
  }) : assert(child != null || width != null || height != null);

  final VoidCallback? onTap;
  final VoidCallback? onDoubleTap;
  final VoidCallback? onLongPress;
  final ValueChanged<TapDownDetails>? onTapDown;
  final ValueChanged<TapUpDetails>? onTapUp;
  final VoidCallback? onTapCancel;
  final ValueChanged<bool>? onHighlightChanged;
  final ValueChanged<bool>? onHover;
  final MouseCursor? mouseCursor;
  final FocusNode? focusNode;
  final bool canRequestFocus;
  final double? radius;
  final BorderRadius? borderRadius;
  final BoxBorder? customBorder;
  final Color? focusColor;
  final Color? hoverColor;
  final Color? highlightColor;
  final Color? splashColor;
  final InteractiveInkFeatureFactory? splashFactory;
  final bool enableFeedback;
  final bool excludeFromSemantics;
  final Color? containerColor;
  final double? width;
  final double? height;
  final Size? minimumSize;
  final EdgeInsetsGeometry? padding;
  final AlignmentGeometry? alignment;
  final Decoration? decoration;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      final content = Container(
        width: width,
        height: height,
        constraints: minimumSize == null
            ? null
            : BoxConstraints.tight(minimumSize!),
        color: containerColor,
        padding: padding,
        alignment: alignment,
        decoration: decoration,
        child: child,
      );

      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        onDoubleTap: onDoubleTap,
        onLongPress: onLongPress,
        onTapDown: onTapDown,
        onTapUp: onTapUp,
        onTapCancel: onTapCancel,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 120),
          opacity: 1.0,
          child: content,
        ),
      );
    }

    return InkWell(
      onTap: onTap,
      onDoubleTap: onDoubleTap,
      onLongPress: onLongPress,
      onTapDown: onTapDown,
      onTapUp: onTapUp,
      onTapCancel: onTapCancel,
      onHighlightChanged: onHighlightChanged,
      onHover: onHover,
      mouseCursor: mouseCursor,
      focusNode: focusNode,
      canRequestFocus: canRequestFocus,
      radius: radius,
      borderRadius: borderRadius,
      customBorder: customBorder,
      focusColor: focusColor,
      hoverColor: hoverColor,
      highlightColor: highlightColor,
      splashColor: splashColor,
      splashFactory: splashFactory,
      enableFeedback: enableFeedback,
      excludeFromSemantics: excludeFromSemantics,
      child: child,
    );
  }
}
