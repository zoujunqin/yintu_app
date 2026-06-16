import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/extensions/build_context_x.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// Sonic Motion 风格标签 chip：
/// 半透明蓝紫底 + 深蓝文字 + JetBrains Mono 字体。
class TagChip extends StatelessWidget {
  const TagChip({
    super.key,
    required this.label,
    this.color,
    this.foreground,
    this.dense = false,
  });

  final String label;
  final Color? color;
  final Color? foreground;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final bg = color ?? AppColors.surfaceContainerHigh;
    final fg = foreground ?? AppColors.primary;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 8 : 10,
        vertical: dense ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '#$label',
        style: context.textTheme.labelSmall?.copyWith(
          color: fg,
          fontWeight: AppTextStyles.semibold,
          letterSpacing: 0.04,
        ),
      ),
    );
  }
}
