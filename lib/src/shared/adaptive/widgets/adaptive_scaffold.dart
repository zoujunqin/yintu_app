import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';
import 'package:spring_slumber_app/src/shared/adaptive/widgets/adaptive_app_bar.dart';

class AdaptiveScaffold extends StatelessWidget {
  const AdaptiveScaffold({
    super.key,
    this.appBar,
    this.body,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.bottomNavigationBar,
    this.drawer,
    this.endDrawer,
    this.drawerScrimColor,
    this.backgroundColor,
    this.resizeToAvoidBottomInset,
    this.primary = true,
    this.drawerDragStartBehavior = DragStartBehavior.start,
    this.extendBody = false,
    this.extendBodyBehindAppBar = false,
    this.tabBar,
    this.tabBuilder,
  });

  final PreferredSizeWidget? appBar;
  final Widget? body;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final Widget? endDrawer;
  final Color? drawerScrimColor;
  final Color? backgroundColor;
  final bool? resizeToAvoidBottomInset;
  final bool primary;
  final DragStartBehavior drawerDragStartBehavior;
  final bool extendBody;
  final bool extendBodyBehindAppBar;
  final Widget? tabBar;
  final IndexedWidgetBuilder? tabBuilder;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple && bottomNavigationBar != null) {
      return CupertinoPageScaffold(
        navigationBar: appBar is AdaptiveAppBar
            ? _buildCupertinoNavBar(appBar as AdaptiveAppBar, context)
            : null,
        child: Column(
          children: [
            Expanded(child: body ?? const SizedBox.shrink()),
            bottomNavigationBar!,
          ],
        ),
        backgroundColor: backgroundColor,
      );
    }

    if (platform.isApple && appBar != null) {
      return CupertinoPageScaffold(
        navigationBar: appBar is AdaptiveAppBar
            ? _buildCupertinoNavBar(appBar as AdaptiveAppBar, context)
            : null,
        child: body ?? const SizedBox.shrink(),
        backgroundColor: backgroundColor,
      );
    }

    return Scaffold(
      appBar: platform.isApple ? null : appBar,
      body: body,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      bottomNavigationBar: bottomNavigationBar,
      drawer: drawer,
      endDrawer: endDrawer,
      drawerScrimColor: drawerScrimColor,
      backgroundColor: backgroundColor,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      primary: primary,
      drawerDragStartBehavior: drawerDragStartBehavior,
      extendBody: extendBody,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
    );
  }

  CupertinoNavigationBar? _buildCupertinoNavBar(
    AdaptiveAppBar appBar,
    BuildContext context,
  ) {
    final titleWidget = appBar.title;
    return CupertinoNavigationBar(
      leading: appBar.leading,
      middle: titleWidget,
      trailing: appBar.trailing,
      backgroundColor:
          appBar.backgroundColor ??
          CupertinoTheme.of(context).barBackgroundColor,
      previousPageTitle: appBar.previousPageTitle,
    );
  }
}
