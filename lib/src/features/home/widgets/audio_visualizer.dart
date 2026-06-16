import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// Sonic Motion 标志性组件：音频可视化条。
///
/// 静态版（默认）：10 根等高条，用 [secondaryContainer]（Sky Cyan）渲染。
/// 动画版（[animated]）：在 [controller] 控制下做对称波形摆动，
/// 用于卡片右下角表达「正在播放」。
class AudioVisualizer extends StatelessWidget {
  const AudioVisualizer({
    super.key,
    this.barCount = 10,
    this.height = 16,
    this.barWidth = 2.5,
    this.gap = 2,
    this.color,
    this.progress = 1.0,
    this.animated = false,
  });

  final int barCount;
  final double height;
  final double barWidth;
  final double gap;
  final Color? color;
  final double progress;
  final bool animated;

  @override
  Widget build(BuildContext context) {
    if (animated) {
      return _AnimatedVisualizer(
        barCount: barCount,
        height: height,
        barWidth: barWidth,
        gap: gap,
        color: color ?? AppColors.secondaryContainer,
        progress: progress,
      );
    }
    return _StaticVisualizer(
      barCount: barCount,
      height: height,
      barWidth: barWidth,
      gap: gap,
      color: color ?? AppColors.secondaryContainer,
      progress: progress,
    );
  }
}

class _StaticVisualizer extends StatelessWidget {
  const _StaticVisualizer({
    required this.barCount,
    required this.height,
    required this.barWidth,
    required this.gap,
    required this.color,
    required this.progress,
  });

  final int barCount;
  final double height;
  final double barWidth;
  final double gap;
  final Color color;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List<Widget>.generate(barCount, (i) {
          // 用 i 模拟固定波形（[0.35, 0.85, 0.6, 1.0, 0.45, ...]）
          final phase = (i * 0.7) % (2 * math.pi);
          final amp = (0.4 + 0.6 * (0.5 + 0.5 * math.sin(phase))) * height;
          return Padding(
            padding: EdgeInsets.only(right: i == barCount - 1 ? 0 : gap),
            child: Container(
              width: barWidth,
              height: amp,
              decoration: BoxDecoration(
                color: color.withValues(alpha: progress),
                borderRadius: BorderRadius.circular(barWidth / 2),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _AnimatedVisualizer extends StatefulWidget {
  const _AnimatedVisualizer({
    required this.barCount,
    required this.height,
    required this.barWidth,
    required this.gap,
    required this.color,
    required this.progress,
  });

  final int barCount;
  final double height;
  final double barWidth;
  final double gap;
  final Color color;
  final double progress;

  @override
  State<_AnimatedVisualizer> createState() => _AnimatedVisualizerState();
}

class _AnimatedVisualizerState extends State<_AnimatedVisualizer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List<Widget>.generate(widget.barCount, (i) {
              final t = _ctrl.value * 2 * math.pi;
              final phase = (i * 0.7) % (2 * math.pi);
              final wave = 0.45 + 0.55 * (0.5 + 0.5 * math.sin(t + phase));
              final amp = wave * widget.height;
              return Padding(
                padding: EdgeInsets.only(
                  right: i == widget.barCount - 1 ? 0 : widget.gap,
                ),
                child: Container(
                  width: widget.barWidth,
                  height: amp,
                  decoration: BoxDecoration(
                    color: widget.color.withValues(alpha: widget.progress),
                    borderRadius: BorderRadius.circular(widget.barWidth / 2),
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
