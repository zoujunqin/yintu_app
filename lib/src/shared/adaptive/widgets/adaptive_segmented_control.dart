import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

class AdaptiveSegmentedControl<T extends Object> extends StatelessWidget {
  const AdaptiveSegmentedControl({
    super.key,
    required this.children,
    required this.groupValue,
    required this.onValueChanged,
    this.borderColor,
    this.selectedColor,
    this.unselectedColor,
    this.pressedColor,
    this.padding,
  });

  final Map<T, Widget> children;
  final T groupValue;
  final ValueChanged<T> onValueChanged;
  final Color? borderColor;
  final Color? selectedColor;
  final Color? unselectedColor;
  final Color? pressedColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return Padding(
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
        child: CupertinoSegmentedControl<T>(
          children: children,
          groupValue: groupValue,
          onValueChanged: onValueChanged,
          borderColor: borderColor,
          selectedColor: selectedColor,
          unselectedColor: unselectedColor,
          pressedColor: pressedColor,
        ),
      );
    }

    return SegmentedButton<T>(
      segments: children.entries.map((entry) {
        return ButtonSegment<T>(value: entry.key, label: entry.value);
      }).toList(),
      selected: {groupValue},
      onSelectionChanged: (selected) {
        if (selected.isNotEmpty) {
          onValueChanged(selected.first);
        }
      },
      style: ButtonStyle(
        padding: WidgetStatePropertyAll(
          padding ?? const EdgeInsets.symmetric(horizontal: 16),
        ),
      ),
    );
  }
}
