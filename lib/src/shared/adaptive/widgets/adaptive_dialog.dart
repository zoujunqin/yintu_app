import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

class AdaptiveAlertDialog extends StatelessWidget {
  const AdaptiveAlertDialog({
    super.key,
    this.title,
    this.content,
    this.actions,
    this.isDestructiveActionLast = false,
  });

  final Widget? title;
  final Widget? content;
  final List<Widget>? actions;
  final bool isDestructiveActionLast;

  static Future<bool?> show({
    required BuildContext context,
    Widget? title,
    Widget? content,
    List<Widget>? actions,
    bool barrierDismissible = true,
    bool isDestructiveActionLast = false,
  }) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return showCupertinoDialog<bool>(
        context: context,
        barrierDismissible: barrierDismissible,
        builder: (context) => CupertinoAlertDialog(
          title: title,
          content: content,
          actions: actions ?? [],
        ),
      );
    }

    return showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) =>
          AlertDialog(title: title, content: content, actions: actions),
    );
  }

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return CupertinoAlertDialog(
        title: title,
        content: content,
        actions: actions ?? [],
      );
    }

    return AlertDialog(title: title, content: content, actions: actions);
  }
}

class AdaptiveSimpleDialog extends StatelessWidget {
  const AdaptiveSimpleDialog({
    super.key,
    this.title,
    this.children = const <Widget>[],
  });

  final Widget? title;
  final List<Widget> children;

  static Future<T?> show<T>({
    required BuildContext context,
    Widget? title,
    List<Widget> children = const <Widget>[],
  }) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return showCupertinoDialog<T>(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: title,
          content: Column(mainAxisSize: MainAxisSize.min, children: children),
          actions: [
            CupertinoDialogAction(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
    }

    return showDialog<T>(
      context: context,
      builder: (context) => SimpleDialog(title: title, children: children),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(title: title, children: children);
  }
}

class AdaptiveDialogAction extends StatelessWidget {
  const AdaptiveDialogAction({
    super.key,
    required this.onPressed,
    required this.child,
    this.isDefaultAction = false,
    this.isDestructiveAction = false,
  });

  final VoidCallback onPressed;
  final Widget child;
  final bool isDefaultAction;
  final bool isDestructiveAction;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return CupertinoDialogAction(
        onPressed: onPressed,
        isDefaultAction: isDefaultAction,
        isDestructiveAction: isDestructiveAction,
        child: child,
      );
    }

    return TextButton(
      onPressed: onPressed,
      style: isDestructiveAction
          ? TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            )
          : null,
      child: child,
    );
  }
}
