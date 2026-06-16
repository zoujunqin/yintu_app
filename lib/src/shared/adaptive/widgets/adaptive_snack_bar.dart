import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

class AdaptiveSnackBar {
  static void show({
    required BuildContext context,
    required Widget content,
    Color? backgroundColor,
    double? elevation,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
    double? width,
    ShapeBorder? shape,
    SnackBarBehavior? behavior,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
    Animation<double>? animation,
    VoidCallback? onVisible,
    DismissDirection dismissDirection = DismissDirection.down,
    Clip clipBehavior = Clip.hardEdge,
  }) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      showCupertinoDialog(
        context: context,
        builder: (context) => Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            margin: margin ?? const EdgeInsets.all(16),
            padding:
                padding ??
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: backgroundColor ?? CupertinoColors.darkBackgroundGray,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Expanded(
                  child: DefaultTextStyle(
                    style: const TextStyle(color: CupertinoColors.white),
                    child: content,
                  ),
                ),
                if (action != null)
                  CupertinoButton(
                    onPressed: action.onPressed,
                    padding: const EdgeInsets.only(left: 16),
                    minimumSize: Size.zero,
                    child: Text(
                      action.label,
                      style: TextStyle(
                        color: CupertinoTheme.of(context).primaryColor,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );

      Future.delayed(duration, () {
        if (context.mounted) {
          Navigator.of(context, rootNavigator: true).maybePop();
        }
      });
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: content,
        backgroundColor: backgroundColor,
        elevation: elevation,
        margin: margin,
        padding: padding,
        width: width,
        shape: shape,
        behavior: behavior,
        action: action,
        duration: duration,
        animation: animation,
        onVisible: onVisible,
        dismissDirection: dismissDirection,
        clipBehavior: clipBehavior,
      ),
    );
  }
}
