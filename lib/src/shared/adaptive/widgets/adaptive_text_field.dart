import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

class AdaptiveTextField extends StatelessWidget {
  const AdaptiveTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.obscureText = false,
    this.obscuringCharacter = '•',
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.placeholder,
    this.prefix,
    this.suffix,
    this.suffixMode = OverlayVisibilityMode.always,
    this.clearButtonMode = OverlayVisibilityMode.never,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.enabled = true,
    this.readOnly = false,
    this.autocorrect = true,
    this.autofocus = false,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.inputFormatters,
    this.style,
    this.placeholderStyle,
    this.decoration,
    this.padding,
    this.textAlign = TextAlign.start,
    this.showCursor,
    this.cursorColor,
    this.cursorWidth = 2.0,
    this.scrollPadding = const EdgeInsets.all(20),
    this.enableSuggestions = true,
    this.buildCounter,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final bool obscureText;
  final String obscuringCharacter;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final String? placeholder;
  final Widget? prefix;
  final Widget? suffix;
  final OverlayVisibilityMode suffixMode;
  final OverlayVisibilityMode clearButtonMode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final bool enabled;
  final bool readOnly;
  final bool autocorrect;
  final bool autofocus;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final TextStyle? style;
  final TextStyle? placeholderStyle;
  final InputDecoration? decoration;
  final EdgeInsetsGeometry? padding;
  final TextAlign textAlign;
  final bool? showCursor;
  final Color? cursorColor;
  final double cursorWidth;
  final EdgeInsets scrollPadding;
  final bool enableSuggestions;
  final InputCounterWidgetBuilder? buildCounter;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return CupertinoTextField(
        controller: controller,
        focusNode: focusNode,
        obscureText: obscureText,
        obscuringCharacter: obscuringCharacter,
        maxLines: maxLines,
        minLines: minLines,
        maxLength: maxLength,
        placeholder: placeholder,
        prefix: prefix,
        suffix: suffix,
        suffixMode: suffixMode,
        clearButtonMode: clearButtonMode,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        textCapitalization: textCapitalization,
        enabled: enabled,
        readOnly: readOnly,
        autocorrect: autocorrect,
        autofocus: autofocus,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        onTap: onTap,
        inputFormatters: inputFormatters,
        style: style ?? CupertinoTheme.of(context).textTheme.textStyle,
        placeholderStyle: placeholderStyle,
        padding: padding ?? const EdgeInsets.all(12),
        textAlign: textAlign,
        showCursor: showCursor,
        cursorColor: cursorColor,
        cursorWidth: cursorWidth,
        scrollPadding: scrollPadding,
        enableSuggestions: enableSuggestions,
      );
    }

    return TextField(
      controller: controller,
      focusNode: focusNode,
      obscureText: obscureText,
      obscuringCharacter: obscuringCharacter,
      maxLines: maxLines,
      minLines: minLines,
      maxLength: maxLength,
      decoration:
          decoration ??
          InputDecoration(
            hintText: placeholder,
            prefixIcon: prefix,
            suffixIcon: suffix,
          ),
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      enabled: enabled,
      readOnly: readOnly,
      autofocus: autofocus,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTap: onTap,
      inputFormatters: inputFormatters,
      style: style,
      textAlign: textAlign,
      showCursor: showCursor,
      cursorColor: cursorColor,
      cursorWidth: cursorWidth,
      scrollPadding: scrollPadding,
      enableSuggestions: enableSuggestions,
      buildCounter: buildCounter,
    );
  }
}
