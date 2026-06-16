import 'package:flutter/material.dart';

class AdaptiveChip extends StatelessWidget {
  const AdaptiveChip({
    super.key,
    required this.label,
    this.avatar,
    this.onDeleted,
    this.onPressed,
    this.onSelected,
    this.selected = false,
    this.color,
    this.selectedColor,
    this.deleteIcon,
    this.deleteIconColor,
    this.side,
    this.shape,
    this.padding,
    this.visualDensity,
    this.elevation,
    this.shadowColor,
    this.isEnabled = true,
    this.autofocus = false,
    this.backgroundColor,
    this.disabledColor,
    this.labelStyle,
    this.deleteButtonTooltipMessage,
  });

  final Widget label;
  final Widget? avatar;
  final VoidCallback? onDeleted;
  final VoidCallback? onPressed;
  final ValueChanged<bool>? onSelected;
  final bool selected;
  final Color? color;
  final Color? selectedColor;
  final Widget? deleteIcon;
  final Color? deleteIconColor;
  final BorderSide? side;
  final OutlinedBorder? shape;
  final EdgeInsetsGeometry? padding;
  final VisualDensity? visualDensity;
  final double? elevation;
  final Color? shadowColor;
  final bool isEnabled;
  final bool autofocus;
  final Color? backgroundColor;
  final Color? disabledColor;
  final TextStyle? labelStyle;
  final String? deleteButtonTooltipMessage;

  @override
  Widget build(BuildContext context) {
    if (onDeleted != null) {
      return InputChip(
        label: label,
        avatar: avatar,
        onDeleted: onDeleted,
        onPressed: onPressed,
        onSelected: onSelected,
        selected: selected,
        backgroundColor: backgroundColor,
        disabledColor: disabledColor,
        deleteIcon: deleteIcon,
        deleteIconColor: deleteIconColor,
        side: side,
        shape: shape,
        padding: padding,
        visualDensity: visualDensity,
        elevation: elevation,
        shadowColor: shadowColor,
        isEnabled: isEnabled,
        autofocus: autofocus,
        labelStyle: labelStyle,
        deleteButtonTooltipMessage: deleteButtonTooltipMessage,
      );
    }

    if (onSelected != null) {
      return FilterChip(
        label: label,
        avatar: avatar,
        onSelected: onSelected,
        selected: selected,
        side: side,
        shape: shape,
        padding: padding,
        visualDensity: visualDensity,
        elevation: elevation,
        shadowColor: shadowColor,
        labelStyle: labelStyle,
      );
    }

    if (selected) {
      return ChoiceChip(
        label: label,
        avatar: avatar,
        selected: selected,
        onSelected: onSelected,
        side: side,
        shape: shape,
        padding: padding,
        visualDensity: visualDensity,
        elevation: elevation,
        shadowColor: shadowColor,
        labelStyle: labelStyle,
      );
    }

    return ActionChip(
      label: label,
      avatar: avatar,
      onPressed: onPressed ?? () {},
      side: side,
      shape: shape,
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      visualDensity: visualDensity,
      elevation: elevation,
      shadowColor: shadowColor,
      labelStyle: labelStyle,
    );
  }
}
