import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/extensions/build_context_x.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 音图首页顶部栏。
///
/// 包装 [AdaptiveAppBar]，使其在 iOS / iPadOS 上自动转为
/// [CupertinoNavigationBar]，在 Android / HarmonyOS 上使用 Material [AppBar]。
/// 在同一行承载「推荐 / 关注」Tab 与搜索按钮，Tab 居中到设备宽度。
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    super.key,
    required this.tabController,
    required this.tabLabels,
    this.onSearchTap,
  });

  final TabController tabController;
  final List<String> tabLabels;
  final VoidCallback? onSearchTap;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AdaptiveAppBar(
      backgroundColor: AppColors.background,
      centerTitle: true,
      title: _InlineFeedTabs(controller: tabController, labels: tabLabels),
      actions: [
        AdaptiveIconButton(
          icon: const AdaptiveIcon(
            Icons.search_rounded,
            color: AppColors.textPrimary,
          ),
          onPressed: onSearchTap ?? () {},
        ),
        const SizedBox(width: 4),
      ],
    );
  }
}

/// 行内 Tab —— 与搜索按钮处于同一栏，水平居中。
///
/// 每个 Tab 自带 [AnimatedContainer] 底部边框作为指示器：
/// - 选中时边框颜色与 [AnimatedDefaultTextStyle] 同步在 280ms 内淡入；
/// - 切走时同步淡出。
///
/// 直接驱动外层 [TabController]，与 [TabBarView] 保持联动（左右滑动切 Tab）。
class _InlineFeedTabs extends StatelessWidget {
  const _InlineFeedTabs({required this.controller, required this.labels});

  final TabController controller;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            for (var i = 0; i < labels.length; i++)
              _FeedTabButton(
                label: labels[i],
                selected: i == controller.index,
                onTap: () => controller.animateTo(i),
              ),
          ],
        );
      },
    );
  }
}

class _FeedTabButton extends StatelessWidget {
  const _FeedTabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  static const Duration _animDuration = Duration(milliseconds: 280);

  @override
  Widget build(BuildContext context) {
    return AdaptiveInkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: _animDuration,
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: selected ? AppColors.electricBlue : Colors.transparent,
              width: 2.5,
            ),
          ),
        ),
        child: AnimatedDefaultTextStyle(
          duration: _animDuration,
          curve: Curves.easeOutCubic,
          style: context.textTheme.titleMedium!.copyWith(
            fontWeight: selected ? AppTextStyles.bold : AppTextStyles.medium,
            fontSize: 16,
            letterSpacing: -0.2,
            color: selected ? AppColors.textPrimary : AppColors.textSecondary,
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
