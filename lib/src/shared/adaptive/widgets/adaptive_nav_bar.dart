import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';

class AdaptiveNavigationBar extends StatelessWidget {
  const AdaptiveNavigationBar({
    super.key,
    required this.destinations,
    required this.onDestinationSelected,
    this.selectedIndex = 0,
    this.backgroundColor,
    this.indicatorColor,
    this.labelBehavior,
    this.height,
  });

  final List<AdaptiveNavigationDestination> destinations;
  final ValueChanged<int> onDestinationSelected;
  final int selectedIndex;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final NavigationDestinationLabelBehavior? labelBehavior;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return Container(
        color: backgroundColor ?? CupertinoTheme.of(context).barBackgroundColor,
        padding: const EdgeInsets.only(top: 8),
        child: CupertinoTabBar(
          currentIndex: selectedIndex,
          onTap: onDestinationSelected,
          activeColor: CupertinoTheme.of(context).primaryColor,
          inactiveColor: CupertinoColors.systemGrey,
          backgroundColor:
              backgroundColor ?? CupertinoTheme.of(context).barBackgroundColor,
          items: destinations.map((d) {
            return BottomNavigationBarItem(
              icon: d.icon,
              activeIcon: d.selectedIcon,
              label: d.label,
            );
          }).toList(),
        ),
      );
    }

    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      destinations: destinations.map((d) {
        return NavigationDestination(
          icon: d.icon,
          selectedIcon: d.selectedIcon,
          label: d.label,
        );
      }).toList(),
      backgroundColor: backgroundColor,
      indicatorColor: indicatorColor,
      labelBehavior: labelBehavior,
      height: height,
    );
  }
}

class AdaptiveNavigationDestination {
  const AdaptiveNavigationDestination({
    required this.icon,
    required this.label,
    this.selectedIcon,
    this.tooltip,
  });

  final Widget icon;
  final String label;
  final Widget? selectedIcon;
  final String? tooltip;
}

class AdaptiveBottomNavBar extends StatelessWidget {
  const AdaptiveBottomNavBar({
    super.key,
    required this.items,
    required this.onTap,
    this.currentIndex = 0,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.backgroundColor,
    this.type,
    this.elevation,
  });

  final List<AdaptiveBottomNavItem> items;
  final ValueChanged<int> onTap;
  final int currentIndex;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;
  final Color? backgroundColor;
  final BottomNavigationBarType? type;
  final double? elevation;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();

    if (platform.isApple) {
      return CupertinoTabBar(
        currentIndex: currentIndex,
        onTap: onTap,
        activeColor:
            selectedItemColor ?? CupertinoTheme.of(context).primaryColor,
        inactiveColor: unselectedItemColor ?? CupertinoColors.systemGrey,
        backgroundColor:
            backgroundColor ?? CupertinoTheme.of(context).barBackgroundColor,
        items: items.map((item) {
          return BottomNavigationBarItem(
            icon: item.icon,
            activeIcon: item.activeIcon,
            label: item.label,
          );
        }).toList(),
      );
    }

    return BottomNavigationBar(
      items: items.map((item) {
        return BottomNavigationBarItem(
          icon: item.icon,
          activeIcon: item.activeIcon,
          label: item.label,
          tooltip: item.tooltip,
        );
      }).toList(),
      currentIndex: currentIndex,
      onTap: onTap,
      selectedItemColor: selectedItemColor,
      unselectedItemColor: unselectedItemColor,
      backgroundColor: backgroundColor,
      type: type ?? BottomNavigationBarType.fixed,
      elevation: elevation ?? 0,
    );
  }
}

class AdaptiveBottomNavItem {
  const AdaptiveBottomNavItem({
    required this.icon,
    required this.label,
    this.activeIcon,
    this.tooltip,
  });

  final Widget icon;
  final String label;
  final Widget? activeIcon;
  final String? tooltip;
}
