import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';
import 'package:spring_slumber_app/src/shared/adaptive/widgets/adaptive_icon.dart';

class AdaptiveSearchBar extends StatelessWidget {
  const AdaptiveSearchBar({
    super.key,
    this.controller,
    this.focusNode,
    this.hintText,
    this.leading,
    this.trailing,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.onClear,
    this.autofocus = false,
    this.enabled = true,
    this.padding,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hintText;
  final Widget? leading;
  final List<Widget>? trailing;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final VoidCallback? onClear;
  final bool autofocus;
  final bool enabled;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return Padding(
        padding:
            padding ?? const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: CupertinoSearchTextField(
          controller: controller,
          focusNode: focusNode,
          placeholder: hintText,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          onTap: onTap,
          onSuffixTap: onClear,
          autofocus: autofocus,
          backgroundColor: CupertinoColors.systemGrey6,
        ),
      );
    }

    return SearchBar(
      controller: controller,
      focusNode: focusNode,
      hintText: hintText,
      leading: leading ?? const AdaptiveIcon(Icons.search),
      trailing: trailing,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTap: onTap,
      enabled: enabled,
      padding: padding != null ? WidgetStatePropertyAll(padding) : null,
    );
  }
}
