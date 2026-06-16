import 'package:flutter/material.dart';

class AdaptiveBadge extends StatelessWidget {
  const AdaptiveBadge({
    super.key,
    this.label,
    this.child,
    this.backgroundColor,
    this.textColor,
    this.smallSize,
    this.largeSize,
    this.textStyle,
    this.padding,
    this.alignment,
    this.isLabelVisible = true,
    this.offset,
  });

  final Widget? label;
  final Widget? child;
  final Color? backgroundColor;
  final Color? textColor;
  final double? smallSize;
  final double? largeSize;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final AlignmentDirectional? alignment;
  final bool isLabelVisible;
  final Offset? offset;

  @override
  Widget build(BuildContext context) {
    if (child != null) {
      return Badge(
        label: label,
        child: child!,
        backgroundColor: backgroundColor,
        textColor: textColor,
        smallSize: smallSize,
        largeSize: largeSize,
        textStyle: textStyle,
        padding: padding,
        alignment: alignment,
        isLabelVisible: isLabelVisible,
        offset: offset,
      );
    }

    return Badge(
      label: label,
      backgroundColor: backgroundColor,
      textColor: textColor,
      smallSize: smallSize,
      largeSize: largeSize,
      textStyle: textStyle,
      padding: padding,
      isLabelVisible: isLabelVisible,
    );
  }
}
