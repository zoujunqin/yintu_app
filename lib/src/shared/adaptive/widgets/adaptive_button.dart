import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

class AdaptiveElevatedButton extends StatelessWidget {
  const AdaptiveElevatedButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.onLongPress,
    this.style,
    this.padding,
    this.minSize,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final VoidCallback? onLongPress;
  final ButtonStyle? style;
  final EdgeInsetsGeometry? padding;
  final Size? minSize;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return CupertinoButton.filled(
        onPressed: onPressed,
        padding:
            padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        minimumSize: minSize ?? const Size.fromHeight(44),
        child: child,
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      onLongPress: onLongPress,
      style: style,
      child: child,
    );
  }
}

class AdaptiveTextButton extends StatelessWidget {
  const AdaptiveTextButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.onLongPress,
    this.style,
    this.padding,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final VoidCallback? onLongPress;
  final ButtonStyle? style;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return CupertinoButton(
        onPressed: onPressed,
        padding:
            padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        minimumSize: Size.zero,
        child: child,
      );
    }

    return TextButton(
      onPressed: onPressed,
      onLongPress: onLongPress,
      style: style,
      child: child,
    );
  }
}

class AdaptiveOutlinedButton extends StatelessWidget {
  const AdaptiveOutlinedButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.onLongPress,
    this.style,
    this.padding,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final VoidCallback? onLongPress;
  final ButtonStyle? style;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 1),
        child: CupertinoButton(
          onPressed: onPressed,
          padding:
              padding ??
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          minimumSize: const Size.fromHeight(44),
          borderRadius: BorderRadius.circular(8),
          color: CupertinoColors.systemGrey6,
          child: child,
        ),
      );
    }

    return OutlinedButton(
      onPressed: onPressed,
      onLongPress: onLongPress,
      style: style,
      child: child,
    );
  }
}

class AdaptiveFilledButton extends StatelessWidget {
  const AdaptiveFilledButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.onLongPress,
    this.style,
    this.padding,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final VoidCallback? onLongPress;
  final ButtonStyle? style;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return CupertinoButton.filled(
        onPressed: onPressed,
        padding:
            padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        minimumSize: const Size.fromHeight(44),
        child: child,
      );
    }

    return FilledButton(
      onPressed: onPressed,
      onLongPress: onLongPress,
      style: style,
      child: child,
    );
  }
}

class AdaptiveIconButton extends StatelessWidget {
  const AdaptiveIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    this.style,
    this.tooltip,
    this.padding = const EdgeInsets.all(8),
    this.iconSize = 24,
  });

  final VoidCallback? onPressed;
  final Widget icon;
  final ButtonStyle? style;
  final String? tooltip;
  final EdgeInsetsGeometry padding;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    final button = platform.isApple
        ? CupertinoButton(
            onPressed: onPressed,
            padding: padding,
            minimumSize: const Size(44, 44),
            child: icon,
          )
        : IconButton(
            onPressed: onPressed,
            icon: icon,
            style: style,
            tooltip: tooltip,
            padding: padding,
            iconSize: iconSize,
          );

    if (tooltip != null && !platform.isApple) {
      return Tooltip(message: tooltip!, child: button);
    }

    return button;
  }
}

class AdaptiveFloatingActionButton extends StatelessWidget {
  const AdaptiveFloatingActionButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.tooltip,
    this.mini = false,
    this.elevation,
    this.backgroundColor,
    this.foregroundColor,
    this.heroTag,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final String? tooltip;
  final bool mini;
  final double? elevation;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return Container(
        width: mini ? 40 : 56,
        height: mini ? 40 : 56,
        decoration: BoxDecoration(
          color: backgroundColor ?? CupertinoTheme.of(context).primaryColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: CupertinoColors.systemGrey.withAlpha(128),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: CupertinoButton(
          onPressed: onPressed,
          padding: EdgeInsets.zero,
          minimumSize: Size.square(mini ? 40 : 56),
          child: child,
        ),
      );
    }

    return FloatingActionButton(
      onPressed: onPressed,
      child: child,
      tooltip: tooltip,
      mini: mini,
      elevation: elevation,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      heroTag: heroTag,
    );
  }
}
