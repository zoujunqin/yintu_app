import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

class AdaptiveDropdownButton<T> extends StatelessWidget {
  const AdaptiveDropdownButton({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.onTap,
    this.style,
    this.underline,
    this.icon,
    this.iconSize = 24,
    this.iconEnabledColor,
    this.iconDisabledColor,
    this.elevation = 8,
    this.isExpanded = false,
    this.isDense = true,
    this.itemHeight = kMinInteractiveDimension,
    this.focusColor,
    this.focusNode,
    this.autofocus = false,
    this.dropdownColor,
    this.menuMaxHeight,
    this.enableFeedback,
    this.alignment = AlignmentDirectional.centerStart,
    this.borderRadius,
    this.padding,
    this.disabledHint,
    this.hint,
    this.selectedItemBuilder,
  });

  final T value;
  final List<AdaptiveDropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final VoidCallback? onTap;
  final TextStyle? style;
  final Widget? underline;
  final Widget? icon;
  final double iconSize;
  final Color? iconEnabledColor;
  final Color? iconDisabledColor;
  final int elevation;
  final bool isExpanded;
  final bool isDense;
  final double itemHeight;
  final Color? focusColor;
  final FocusNode? focusNode;
  final bool autofocus;
  final Color? dropdownColor;
  final double? menuMaxHeight;
  final bool? enableFeedback;
  final AlignmentGeometry alignment;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Widget? disabledHint;
  final Widget? hint;
  final DropdownButtonBuilder? selectedItemBuilder;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return GestureDetector(
        onTap: () => _showCupertinoPicker(context),
        child: Container(
          padding:
              padding ??
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(color: CupertinoColors.systemGrey4),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _currentChild(context),
              const Icon(
                CupertinoIcons.chevron_down,
                size: 16,
                color: CupertinoColors.systemGrey,
              ),
            ],
          ),
        ),
      );
    }

    return DropdownButton<T>(
      value: value,
      items: items.map((item) {
        return DropdownMenuItem<T>(
          value: item.value,
          enabled: item.enabled,
          child: item.child,
        );
      }).toList(),
      onChanged: onChanged,
      onTap: onTap,
      style: style,
      underline: underline,
      icon: icon,
      iconSize: iconSize,
      iconEnabledColor: iconEnabledColor,
      iconDisabledColor: iconDisabledColor,
      elevation: elevation,
      isExpanded: isExpanded,
      isDense: isDense,
      itemHeight: itemHeight,
      focusColor: focusColor,
      focusNode: focusNode,
      autofocus: autofocus,
      dropdownColor: dropdownColor,
      menuMaxHeight: menuMaxHeight,
      enableFeedback: enableFeedback,
      alignment: alignment,
      borderRadius: borderRadius,
      padding: padding,
      disabledHint: disabledHint,
      hint: hint,
      selectedItemBuilder: selectedItemBuilder,
    );
  }

  Widget _currentChild(BuildContext context) {
    final currentItem = items.cast<AdaptiveDropdownMenuItem<T>?>().firstWhere(
      (item) => item?.value == value,
      orElse: () => null,
    );
    return currentItem?.child ?? hint ?? const SizedBox.shrink();
  }

  void _showCupertinoPicker(BuildContext context) {
    final selectedIndex = items.indexWhere((item) => item.value == value);

    showCupertinoModalPopup<void>(
      context: context,
      builder: (context) => Container(
        height: 260,
        color: CupertinoTheme.of(context).barBackgroundColor,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CupertinoButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                CupertinoButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Done'),
                ),
              ],
            ),
            Expanded(
              child: CupertinoPicker(
                scrollController: FixedExtentScrollController(
                  initialItem: selectedIndex >= 0 ? selectedIndex : 0,
                ),
                itemExtent: 32,
                onSelectedItemChanged: (index) {
                  onChanged?.call(items[index].value);
                },
                children: items
                    .map((item) => Center(child: item.child))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AdaptiveDropdownMenuItem<T> {
  const AdaptiveDropdownMenuItem({
    required this.child,
    required this.value,
    this.enabled = true,
  });

  final Widget child;
  final T value;
  final bool enabled;
}
