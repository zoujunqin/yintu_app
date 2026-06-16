import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

class AdaptiveAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AdaptiveAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.centerTitle,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation,
    this.bottom,
    this.automaticallyImplyLeading = true,
    this.largeTitle = false,
    this.previousPageTitle,
    this.trailing,
    this.border,
  });

  final Widget? title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool? centerTitle;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? elevation;
  final PreferredSizeWidget? bottom;
  final bool automaticallyImplyLeading;
  final bool largeTitle;
  final String? previousPageTitle;
  final Widget? trailing;
  final Border? border;

  @override
  Size get preferredSize {
    final base = bottom != null
        ? Size.fromHeight(kToolbarHeight + bottom!.preferredSize.height)
        : const Size.fromHeight(kToolbarHeight);
    return largeTitle ? const Size.fromHeight(96) : base;
  }

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    return platform.when(
      iOS: () {
        if (largeTitle) {
          return CupertinoSliverNavigationBar(
            largeTitle: title is Text
                ? (title as Text).data != null
                      ? Text((title as Text).data!)
                      : title!
                : title!,
            leading: leading,
            trailing:
                trailing ??
                (actions != null && actions!.isNotEmpty
                    ? Row(mainAxisSize: MainAxisSize.min, children: actions!)
                    : null),
            backgroundColor:
                backgroundColor ??
                CupertinoTheme.of(context).barBackgroundColor,
            border: border,
            previousPageTitle: previousPageTitle,
            automaticallyImplyLeading: automaticallyImplyLeading,
          );
        }
        return CupertinoNavigationBar(
          leading: leading,
          middle: title,
          trailing:
              trailing ??
              (actions != null && actions!.isNotEmpty
                  ? Row(mainAxisSize: MainAxisSize.min, children: actions!)
                  : null),
          backgroundColor:
              backgroundColor ?? CupertinoTheme.of(context).barBackgroundColor,
          border: border,
          previousPageTitle: previousPageTitle,
          automaticallyImplyLeading: automaticallyImplyLeading,
        );
      },
      android: () => AppBar(
        title: title,
        leading: leading,
        actions: actions,
        centerTitle: centerTitle,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        elevation: elevation,
        bottom: bottom,
        automaticallyImplyLeading: automaticallyImplyLeading,
      ),
    );
  }
}

class AdaptiveSliverAppBar extends StatelessWidget {
  const AdaptiveSliverAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.centerTitle,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation,
    this.bottom,
    this.expandedHeight,
    this.flexibleSpace,
    this.pinned = true,
    this.floating = false,
    this.snap = false,
    this.stretch = false,
    this.largeTitle,
    this.collapsedTitle,
  });

  final Widget? title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool? centerTitle;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? elevation;
  final PreferredSizeWidget? bottom;
  final double? expandedHeight;
  final Widget? flexibleSpace;
  final bool pinned;
  final bool floating;
  final bool snap;
  final bool stretch;
  final Widget? largeTitle;
  final Widget? collapsedTitle;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple && largeTitle != null) {
      return CupertinoSliverNavigationBar(
        largeTitle: largeTitle,
        leading: leading,
        backgroundColor:
            backgroundColor ?? CupertinoTheme.of(context).barBackgroundColor,
        automaticallyImplyLeading: true,
      );
    }

    return SliverAppBar(
      title: title,
      leading: leading,
      actions: actions,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: elevation,
      bottom: bottom,
      expandedHeight: expandedHeight,
      flexibleSpace: flexibleSpace,
      pinned: pinned,
      floating: floating,
      snap: snap,
      stretch: stretch,
    );
  }
}
