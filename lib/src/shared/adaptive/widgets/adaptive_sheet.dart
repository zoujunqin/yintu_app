import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

class AdaptiveBottomSheet {
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    Color? backgroundColor,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    bool enableDrag = true,
    bool? showDragHandle,
    bool useRootNavigator = false,
    bool isScrollControlled = false,
    bool useSafeArea = true,
    RouteSettings? routeSettings,
    AnimationController? transitionAnimationController,
    Color? barrierColor,
    bool barrierDismissible = true,
    String? barrierLabel,
    double? anchorPoint,
  }) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return showCupertinoModalPopup<T>(
        context: context,
        builder: (context) => CupertinoActionSheet(
          actions: [builder(context)],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ),
        barrierColor: barrierColor ?? CupertinoColors.systemGroupedBackground,
        barrierDismissible: barrierDismissible,
        useRootNavigator: useRootNavigator,
        routeSettings: routeSettings,
      );
    }

    return showModalBottomSheet<T>(
      context: context,
      builder: builder,
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      enableDrag: enableDrag,
      showDragHandle: showDragHandle,
      useRootNavigator: useRootNavigator,
      isScrollControlled: isScrollControlled,
      useSafeArea: useSafeArea,
      routeSettings: routeSettings,
      transitionAnimationController: transitionAnimationController,
      barrierColor: barrierColor,
    );
  }
}

class AdaptiveActionSheet {
  static Future<T?> show<T>({
    required BuildContext context,
    Widget? title,
    Widget? message,
    List<AdaptiveActionSheetAction> actions = const [],
    VoidCallback? onCancel,
  }) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return showCupertinoModalPopup<T>(
        context: context,
        builder: (context) => CupertinoActionSheet(
          title: title,
          message: message,
          actions: actions.map((action) {
            return CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
                action.onPressed?.call();
              },
              isDefaultAction: action.isDefaultAction,
              isDestructiveAction: action.isDestructiveAction,
              child: action.child,
            );
          }).toList(),
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ),
      );
    }

    return showModalBottomSheet<T>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (title != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                child: DefaultTextStyle(
                  style: Theme.of(context).textTheme.titleMedium!,
                  child: title,
                ),
              ),
            if (message != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                child: DefaultTextStyle(
                  style: Theme.of(context).textTheme.bodyMedium!,
                  child: message,
                ),
              ),
            ...actions.map(
              (action) => ListTile(
                title: action.child,
                onTap: () {
                  Navigator.pop(context);
                  action.onPressed?.call();
                },
                titleTextStyle: TextStyle(
                  color: action.isDestructiveAction
                      ? Theme.of(context).colorScheme.error
                      : null,
                ),
              ),
            ),
            ListTile(
              title: const Text('Cancel'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

class AdaptiveActionSheetAction {
  const AdaptiveActionSheetAction({
    required this.child,
    this.onPressed,
    this.isDefaultAction = false,
    this.isDestructiveAction = false,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final bool isDefaultAction;
  final bool isDestructiveAction;
}
