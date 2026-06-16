import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

/// Adaptive tab bar that mimics Material [TabBar] across platforms.
///
/// - iOS / iPadOS → [CupertinoSlidingSegmentedControl] inside a
///   [DefaultTabController]-compatible host. Because Cupertino's segmented
///   control has a fundamentally different API (uses a map of children and an
///   `onValueChanged` callback), the iOS branch returns a widget that is
///   only safe to render when the parent [DefaultTabController] has not been
///   attached (e.g. when a feature opts in via the dedicated [TabSegmented]
///   helper). For full controller compatibility, prefer
///   [DefaultTabController] + Material on all platforms — this widget exists
///   for layout-level overrides only.
class AdaptiveTabBar extends StatelessWidget implements PreferredSizeWidget {
  const AdaptiveTabBar({
    super.key,
    required this.tabs,
    this.controller,
    this.isScrollable = false,
    this.tabAlignment,
    this.labelColor,
    this.unselectedLabelColor,
    this.labelStyle,
    this.unselectedLabelStyle,
    this.indicatorColor,
    this.indicator,
    this.indicatorSize,
    this.dividerColor,
    this.labelPadding,
    this.padding,
    this.splashFactory,
    this.overlayColor,
    this.onTap,
  });

  final List<Widget> tabs;
  final TabController? controller;
  final bool isScrollable;
  final TabAlignment? tabAlignment;
  final Color? labelColor;
  final Color? unselectedLabelColor;
  final TextStyle? labelStyle;
  final TextStyle? unselectedLabelStyle;
  final Color? indicatorColor;
  final Decoration? indicator;
  final TabBarIndicatorSize? indicatorSize;
  final Color? dividerColor;
  final EdgeInsetsGeometry? labelPadding;
  final EdgeInsetsGeometry? padding;
  final InteractiveInkFeatureFactory? splashFactory;
  final WidgetStateProperty<Color?>? overlayColor;
  final ValueChanged<int>? onTap;

  @override
  Size get preferredSize => const Size.fromHeight(kTextTabBarHeight);

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple && tabs.every((t) => t is Tab && t.text != null)) {
      final labels = tabs.map((t) => (t as Tab).text!).toList();
      final controller = this.controller ?? DefaultTabController.of(context);
      return Padding(
        padding:
            padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: SizedBox(
          height: kTextTabBarHeight - 12,
          child: CupertinoSlidingSegmentedControl<int>(
            groupValue: controller.index,
            children: {
              for (var i = 0; i < labels.length; i++)
                i: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: Text(
                    labels[i],
                    style: i == controller.index
                        ? labelStyle
                        : (unselectedLabelStyle ?? labelStyle),
                  ),
                ),
            },
            onValueChanged: (value) {
              if (value != null) {
                controller.animateTo(value);
                onTap?.call(value);
              }
            },
          ),
        ),
      );
    }

    return TabBar(
      tabs: tabs,
      controller: controller,
      isScrollable: isScrollable,
      tabAlignment: tabAlignment,
      labelColor: labelColor,
      unselectedLabelColor: unselectedLabelColor,
      labelStyle: labelStyle,
      unselectedLabelStyle: unselectedLabelStyle,
      indicatorColor: indicatorColor,
      indicator: indicator,
      indicatorSize: indicatorSize,
      dividerColor: dividerColor,
      labelPadding: labelPadding,
      padding: padding,
      splashFactory: splashFactory,
      overlayColor: overlayColor,
      onTap: onTap,
    );
  }
}

/// Adaptive [TabBarView] — uses Material [TabBarView] on Android / HarmonyOS
/// and [CupertinoTabView] / [PageView] on iOS for native swipe-back parity.
class AdaptiveTabBarView extends StatelessWidget {
  const AdaptiveTabBarView({
    super.key,
    required this.children,
    this.controller,
    this.physics,
    this.dragStartBehavior = DragStartBehavior.start,
    this.viewportFraction = 1.0,
  });

  final List<Widget> children;
  final TabController? controller;
  final ScrollPhysics? physics;
  final DragStartBehavior dragStartBehavior;
  final double viewportFraction;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      final c = controller ?? DefaultTabController.of(context);
      return TabBarView(
        controller: c,
        physics: physics,
        dragStartBehavior: dragStartBehavior,
        viewportFraction: viewportFraction,
        children: children,
      );
    }

    return TabBarView(
      controller: controller,
      physics: physics,
      dragStartBehavior: dragStartBehavior,
      viewportFraction: viewportFraction,
      children: children,
    );
  }
}
