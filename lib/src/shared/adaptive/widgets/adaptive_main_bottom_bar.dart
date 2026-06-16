import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';
import 'package:spring_slumber_app/src/shared/adaptive/widgets/adaptive_icon.dart';
import 'package:spring_slumber_app/src/shared/adaptive/widgets/adaptive_ink_well.dart';
import 'package:spring_slumber_app/src/shared/extensions/build_context_x.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 通用型平台自适应 BottomNavBar。
///
/// 能力：
/// - 每个 item 可自定义渲染（[AdaptiveMainBottomBarItem.builder]），
///   不传 builder 时回退到默认 icon + label
/// - 选中态自动高亮：自定义 builder 自行处理 `selected` 参数；默认渲染自动
///   应用 icon 颜色 + 文字颜色 / 字重高亮
/// - 每个 item 有唯一 [T] 类型的 [AdaptiveMainBottomBarItem.id]；
///   [onTap] 收到 id，父级可据此处理不同逻辑（切 tab / 触发动作 / 跳页）
///
/// 平台差异（通过 [currentAdaptivePlatform] 分发）：
/// - iOS / iPadOS → 49pt 高度，Cupertino 风格（顶部分割线、激活态电蓝）
/// - Android / HarmonyOS → 68pt 高度，Material 风格
///
/// 泛型 `T` 是 item id 的类型；调用方传入自己的枚举 / String / int，
/// [onTap] 收到的也是 `T`，自适应层不依赖任何具体枚举。
///
/// 用法：
/// ```dart
/// // 默认 icon + label
/// AdaptiveMainBottomBar<ShellRouterEnum>(
///   items: [
///     AdaptiveMainBottomBarItem(
///       id: ShellRouterEnum.home,
///       icon: Icons.home_outlined,
///       activeIcon: Icons.home_rounded,
///       label: t.home,
///     ),
///   ],
///   currentId: _current,
///   onTap: (id) {
///     // id 是 UI 语义，由 onTap 翻译成路由或动作
///     switch (id) {
///       case ShellRouterEnum.create:
///         showCreateSheet();
///       case ShellRouterEnum.home:
///         context.go(AppRoute.home.path);
///       // ...
///     }
///   },
/// )
///
/// // 自定义 builder
/// AdaptiveMainBottomBarItem<ShellRouterEnum>(
///   id: ShellRouterEnum.me,
///   builder: (context, selected) => MyAvatar(selected: selected),
/// )
/// ```
class AdaptiveMainBottomBar<T extends Object> extends StatelessWidget {
  const AdaptiveMainBottomBar({
    super.key,
    required this.items,
    required this.currentId,
    required this.onTap,
    this.height,
    this.backgroundColor,
    this.activeColor,
    this.inactiveColor,
    this.borderColor,
  });

  /// Item 列表。长度任意（通常 3-5 个）。
  final List<AdaptiveMainBottomBarItem<T>> items;

  /// 当前激活 item 的 id；与某项 [AdaptiveMainBottomBarItem.id] 相等时该项
  /// 高亮。`null` 时没有高亮项。
  final T? currentId;

  /// 点击任意 item 触发；参数为被点击 item 的 id。
  final ValueChanged<T> onTap;

  /// 整体内容高度（不含 SafeArea 底补）。`null` 时按平台默认（iOS 49，
  /// Android / HarmonyOS 68）。
  final double? height;

  /// 背景色。`null` 时走 [AppColors.surface]。
  final Color? backgroundColor;

  /// 激活态 icon / 文字颜色。`null` 时走 [AppColors.electricBlue]。
  final Color? activeColor;

  /// 未激活态 icon / 文字颜色。`null` 时走 [AppColors.textSecondary]。
  final Color? inactiveColor;

  /// 顶部分割线颜色。`null` 时走 [AppColors.border]。
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final platform = currentAdaptivePlatform();
    final effectiveHeight =
        height ?? (platform.isApple ? _kAppleHeight : _kAndroidHeight);

    if (platform.isApple) {
      return _AppleBottomBar<T>(
        items: items,
        currentId: currentId,
        onTap: onTap,
        height: effectiveHeight,
        backgroundColor: backgroundColor,
        activeColor: activeColor,
        inactiveColor: inactiveColor,
        borderColor: borderColor,
      );
    }

    return _AndroidBottomBar<T>(
      items: items,
      currentId: currentId,
      onTap: onTap,
      height: effectiveHeight,
      backgroundColor: backgroundColor,
      activeColor: activeColor,
      inactiveColor: inactiveColor,
      borderColor: borderColor,
    );
  }
}

/// 单个 item 的数据。
///
/// 两种渲染方式（构造时 assert 校验任选其一必填）：
/// - [builder]：完全自定义 widget，接收 `selected` 参数
/// - [icon] + [activeIcon] + [label]：默认渲染（icon + 文字）
class AdaptiveMainBottomBarItem<T extends Object> {
  const AdaptiveMainBottomBarItem({
    required this.id,
    this.builder,
    this.icon,
    this.activeIcon,
    this.label,
  }) : assert(
         builder != null || (icon != null && label != null),
         'AdaptiveMainBottomBarItem: provide either builder or (icon + label).',
       );

  /// 唯一 id（任意可相等比较的引用类型），用于匹配激活态和回传给 [onTap]。
  final T id;

  /// 自定义渲染。给定时忽略 [icon] / [activeIcon] / [label]。
  /// `selected` 为 true 表示该 item 是当前激活项 — builder 自行决定如何
  /// 应用高亮（颜色 / 尺寸 / 动效 / 角标等）。
  final Widget Function(BuildContext context, bool selected)? builder;

  /// 未激活图标（默认渲染时使用）。
  final IconData? icon;

  /// 激活图标（默认渲染时使用）。不传时回退到 [icon]。
  final IconData? activeIcon;

  /// 文字 label（默认渲染时使用）。
  final String? label;
}

// ── iOS 实现 ─────────────────────────────────────────────────────────

class _AppleBottomBar<T extends Object> extends StatelessWidget {
  const _AppleBottomBar({
    required this.items,
    required this.currentId,
    required this.onTap,
    required this.height,
    required this.backgroundColor,
    required this.activeColor,
    required this.inactiveColor,
    required this.borderColor,
  });

  final List<AdaptiveMainBottomBarItem<T>> items;
  final T? currentId;
  final ValueChanged<T> onTap;
  final double height;
  final Color? backgroundColor;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface,
        border: Border(
          top: BorderSide(color: borderColor ?? AppColors.border, width: 0.5),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: height,
          child: Row(
            children: <Widget>[
              for (final item in items)
                Expanded(
                  child: _ItemSlot<T>(
                    item: item,
                    selected: item.id == currentId,
                    activeColor: activeColor ?? AppColors.electricBlue,
                    inactiveColor: inactiveColor ?? AppColors.textSecondary,
                    onTap: () => onTap(item.id),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Android / HarmonyOS 实现 ────────────────────────────────────────

class _AndroidBottomBar<T extends Object> extends StatelessWidget {
  const _AndroidBottomBar({
    required this.items,
    required this.currentId,
    required this.onTap,
    required this.height,
    required this.backgroundColor,
    required this.activeColor,
    required this.inactiveColor,
    required this.borderColor,
  });

  final List<AdaptiveMainBottomBarItem<T>> items;
  final T? currentId;
  final ValueChanged<T> onTap;
  final double height;
  final Color? backgroundColor;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface,
        border: Border(
          top: BorderSide(color: borderColor ?? AppColors.border, width: 0.5),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: height,
          child: Row(
            children: <Widget>[
              for (final item in items)
                Expanded(
                  child: _ItemSlot<T>(
                    item: item,
                    selected: item.id == currentId,
                    activeColor: activeColor ?? AppColors.electricBlue,
                    inactiveColor: inactiveColor ?? AppColors.textSecondary,
                    onTap: () => onTap(item.id),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── 共享 item 渲染 ───────────────────────────────────────────────────

class _ItemSlot<T extends Object> extends StatelessWidget {
  const _ItemSlot({
    required this.item,
    required this.selected,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  final AdaptiveMainBottomBarItem<T> item;
  final bool selected;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AdaptiveInkWell(
      onTap: onTap,
      child: Center(
        child:
            item.builder?.call(context, selected) ??
            _DefaultItemRender(
              icon: selected ? (item.activeIcon ?? item.icon!) : item.icon!,
              label: item.label!,
              selected: selected,
              activeColor: activeColor,
              inactiveColor: inactiveColor,
            ),
      ),
    );
  }
}

/// 默认 icon + label 渲染（无 [AdaptiveMainBottomBarItem.builder] 时使用）。
class _DefaultItemRender extends StatelessWidget {
  const _DefaultItemRender({
    required this.icon,
    required this.label,
    required this.selected,
    required this.activeColor,
    required this.inactiveColor,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final Color activeColor;
  final Color inactiveColor;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? activeColor : inactiveColor;
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AdaptiveIcon(icon, size: 24, color: fg),
        const SizedBox(height: 4),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.labelSmall?.copyWith(
            color: fg,
            fontWeight: selected
                ? AppTextStyles.semibold
                : AppTextStyles.medium,
            fontSize: 10,
            letterSpacing: 0.02,
          ),
        ),
      ],
    );
  }
}

// ── 常量 ─────────────────────────────────────────────────────────────

const double _kAppleHeight = 49;
const double _kAndroidHeight = 68;
