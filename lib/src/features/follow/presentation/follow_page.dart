import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/extensions/build_context_x.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 关注页 — 1:1 复刻 Stitch「关注页 (动态径向布局) - 音图」
/// (screenId 21996021a387473a96a52333a53dc0f1)。
///
/// 布局：Mobile 顶栏（推荐 / 关注 tabs + 搜索）→ Stories 横滑（4 头像，
/// 前 2 渐变环 + 后 2 灰环，第 1 个带 pulse-ring）→ 径向扩张 Feed
/// （4 圈 orbit ring + 中心头像 pulse + 7 个 orbit 节点，hover scale 1.1）。
class FollowPage extends StatefulWidget {
  const FollowPage({super.key});

  @override
  State<FollowPage> createState() => _FollowPageState();
}

class _FollowPageState extends State<FollowPage> with TickerProviderStateMixin {
  late final AnimationController _pulseCtrl;
  late final AnimationController _floatCtrl1;
  late final AnimationController _floatCtrl2;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    // pulse-ring: 2s 循环（scale 0.95→1 + 阴影外扩 0→6 渐隐）
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _pulse = CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut);

    // orbit-float: 6s 上下 -10px + 旋转 2°
    _floatCtrl1 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);

    // orbit-float-delayed: 8s 反向
    _floatCtrl2 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _floatCtrl1.dispose();
    _floatCtrl2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            _StoriesRow(pulse: _pulse),
            const SizedBox(height: 16),
            _RadialFeed(
              pulse: _pulse,
              float1: _floatCtrl1,
              float2: _floatCtrl2,
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ── Stories 横滑行 ─────────────────────────────────────────────

class _StoriesRow extends StatelessWidget {
  const _StoriesRow({required this.pulse});

  final Animation<double> pulse;

  static const _stories = <_StoryUser>[
    _StoryUser(
      handle: '@lin_ai',
      avatarUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDQtIB9zmuXPav0-JyxlsFH_QPj8Heyee1UFHRbbiENygnp44aoRUvX8nR1o30OdRH5I5cEN224id05oqTgZKts-TDAurPwkYZUBV-h18B58I-uwJpY-g07SfW7c3p8kXh1pZd-2X67pkgHwHSCFRcR-PBNs6TJcOSQyZ1EHEOz78hSnxsfx6J85UX0Rt9PFzERGz6Lfr8GxZml9quhNEAscVIL28oltyaBI7aZWqbVuYZrc8JTRew8X8aGEsbvA1NMHRaYbAII7po',
      ringStyle: _RingStyle.gradient,
      animate: true,
    ),
    _StoryUser(
      handle: '@max_beats',
      avatarUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBsA0XiSlb5b_4woThz4sKt06zCNuXMKylFVPm9krDZzm3-T0G2rJvfWFAjz8IxhRmiYkCEDU4t24cjbCp2_QqoXFzWUlePf_ClOKI7GdpFouPbnAAjzyhs3-PEyNopKlmjeSjL7t0dsBoHFHS_to_e_zXkhvh-TWqnnzUHRo7KJWTIqh-uNwYmsXBGWkQFpOAUGG-YnD0kNv1cT1UKy36CGzC86m3ljJ71qeWzAcIMZ0HAIviw1RMr0qaimEn3O3U6cKSQT8PIXTk',
      ringStyle: _RingStyle.gradient,
    ),
    _StoryUser(
      handle: '@sarah_v',
      avatarUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuD-D7SzEowQpHdsJvb38HYXcJdxUtqfZGY2X6fSk-WFRJKgOuqOJVUslvmTZgNEZ9U-GFdY6QJZzTX87SHg7XQbDUQpLA5d3R80GIgjpFtwKZqxKSkitK5UD52rMP2tsIc6caVI1piHEeF4HKkqvNERY_OIbm5fpewgo-9TNN3sDJ70XpiT2zMN4yxHeGsQseQj5S_Opchzra7lHUY66MymHMrTGEZnZnRCjKFJJpvSlKwgcqH7SRLa5pP0NMMBKI66yY0IL6aw0so',
      ringStyle: _RingStyle.gray,
    ),
    _StoryUser(
      handle: '@chloe_x',
      avatarUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDkdAcrzMwGNbpJlHFSzFGP8Dl_woeBFoOQaFH42ZqTkLh-GWwCuZ2heZdUuXqsdQ6woX3qsOMFz8L-Tw1-mNl195B8MMJCPbkfxs0BRgpYpQ63zat9diruxJHvcHmj932d5OLl6z6wNwRnxfxCERzYwLCTM4sAQFzQ3XmnFWVoYtj48u5-3FJ9yA0jZpSo2I6ayTWTnhgAJVhhUkjy-PsoX6rTWmySE9zGdNLrjXNaXpTwhReaJuh2eTiE-ML-PaJ6WZt_ByZ_5M8',
      ringStyle: _RingStyle.gray,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.borderSubtle, width: 1),
        ),
      ),
      child: SizedBox(
        height: 92,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _stories.length,
          separatorBuilder: (_, _) => const SizedBox(width: 16),
          itemBuilder: (_, i) => _StoryItem(user: _stories[i], pulse: pulse),
        ),
      ),
    );
  }
}

enum _RingStyle { gradient, gray }

class _StoryUser {
  const _StoryUser({
    required this.handle,
    required this.avatarUrl,
    required this.ringStyle,
    this.animate = false,
  });

  final String handle;
  final String avatarUrl;
  final _RingStyle ringStyle;
  final bool animate;
}

class _StoryItem extends StatelessWidget {
  const _StoryItem({required this.user, required this.pulse});

  final _StoryUser user;
  final Animation<double> pulse;

  @override
  Widget build(BuildContext context) {
    final isGray = user.ringStyle == _RingStyle.gray;
    final ringWidget = Container(
      width: 64,
      height: 64,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: isGray
            ? null
            : const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primary, AppColors.secondaryContainer],
              ),
        color: isGray ? AppColors.outlineVariant : null,
      ),
      child: ClipOval(
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.background, width: 2),
            shape: BoxShape.circle,
          ),
          child: Image.network(
            user.avatarUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                Container(color: AppColors.surfaceVariant),
          ),
        ),
      ),
    );

    return Opacity(
      opacity: isGray ? 0.8 : 1.0,
      child: SizedBox(
        width: 72,
        child: Column(
          children: [
            user.animate
                ? AnimatedBuilder(
                    animation: pulse,
                    builder: (_, child) {
                      return Transform.scale(
                        scale: 0.95 + 0.05 * pulse.value,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(
                                  alpha: 0.7 * (1 - pulse.value),
                                ),
                                blurRadius: 6 * pulse.value,
                                spreadRadius: 2 * pulse.value,
                              ),
                            ],
                          ),
                          child: child,
                        ),
                      );
                    },
                    child: ringWidget,
                  )
                : ringWidget,
            const SizedBox(height: 8),
            Text(
              user.handle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'JetBrainsMono',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.6,
                height: 1.33,
                color: isGray
                    ? AppColors.onSurfaceVariant
                    : AppColors.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── 径向扩张 Feed（4 orbit rings + 中心头像 + 7 个节点）────────

class _RadialFeed extends StatelessWidget {
  const _RadialFeed({
    required this.pulse,
    required this.float1,
    required this.float2,
  });

  final Animation<double> pulse;
  final AnimationController float1;
  final AnimationController float2;

  static const _centerAvatarUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuAgyC5GFGpkEs-IbAoA64K1gFC3UpnBbSiMjT-0MmH7vxHIcGVCQ3ircSzyMlmYcekxuuxocrAJoEB8sz7R1hOo6ZpRd8zcwGZscact0gl99h1WUWhwyRsppTN61EnNWuRq4EZJyNouPwcuAXcx-vmTS1g7B8uqgsz9WHy9FYc_GDVCvX--0BUA6x9i3pvMbvL0Rii46Q5Wcf2w9Nk8xW1myCiTs9SI_cUIRNgiZQpncztSnW1qGxoJKSxEKt3ITUYxTbPnQYokS1c';
  static const _thumbUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuCMH0N04qPkJ9J7XQ02yLtP6eApjdasUkE5ErdvcVcZ3JR5FIhosvLhb4yza3oTEyGw1mSKXAF1vpCkgJZlBMjgGAg8sEIVOYv12e7Z1zQ2Rk6iaU6IkOSeN473lgzvpDdEib4xSa-Z87k_W4j0gKSsvcpwL34V9TpN-QvxtdCXaMeziugv5Ze8_4pzMN0C2hatHYQq1_6YJqdpZbY3DyMPa2phnAWX_TWIcAXLj97FhzSALg5NLtT5uBvaFVoDKs797sAGzuGa0Gs';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = 550.0;
        final cx = w / 2;
        final cy = h / 2;

        return SizedBox(
          width: w,
          height: h,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // 4 条 orbit rings（180/280/400/540，居中、border 渐淡）
              const _OrbitRing(size: 180, opacity: 0.1, dashed: false),
              const _OrbitRing(size: 280, opacity: 0.05, dashed: false),
              const _OrbitRing(size: 400, opacity: 0.05, dashed: true),
              const _OrbitRing(size: 540, opacity: 0.05, dashed: false),

              // 中心头像（w-20 h-20 = 80px，渐变环 + pulse + 标签）
              Positioned(
                top: cy - 40,
                left: cx - 40,
                child: _CenterAvatar(url: _centerAvatarUrl, pulse: pulse),
              ),

              // 7 个 orbit 节点
              _OrbitNode(
                url: _thumbUrl,
                size: 80,
                center: Offset(cx, cy),
                offset: const Offset(75, -65),
                z: 20,
                float: float1,
                borderWidth: 3,
                shadow: _Shadow.lg,
                opacity: 1.0,
                grayscale: 0,
                showAudio: true,
                audioSize: 14,
              ),
              _OrbitNode(
                url: _thumbUrl,
                size: 64,
                center: Offset(cx, cy),
                offset: const Offset(-60, 70),
                z: 10,
                float: float2,
                borderWidth: 2,
                shadow: _Shadow.md,
                opacity: 0.85,
                grayscale: 0.2,
                showAudio: true,
                audioSize: 12,
              ),
              _OrbitNode(
                url: _thumbUrl,
                size: 56,
                center: Offset(cx, cy),
                offset: const Offset(-90, -100),
                z: 10,
                float: float1,
                borderWidth: 2,
                shadow: _Shadow.sm,
                opacity: 0.75,
                grayscale: 0.4,
                showAudio: true,
                audioSize: 10,
              ),
              _OrbitNode(
                url: _thumbUrl,
                size: 56,
                center: Offset(cx, cy),
                offset: const Offset(80, 110),
                z: 10,
                float: float2,
                borderWidth: 2,
                shadow: _Shadow.sm,
                opacity: 0.75,
                grayscale: 0.4,
                showAudio: true,
                audioSize: 10,
              ),
              _OrbitNode(
                url: _thumbUrl,
                size: 40,
                center: Offset(cx, cy),
                offset: const Offset(160, -20),
                z: 0,
                float: float1,
                borderWidth: 1,
                shadow: _Shadow.none,
                opacity: 0.6,
                grayscale: 0.6,
              ),
              _OrbitNode(
                url: _thumbUrl,
                size: 40,
                center: Offset(cx, cy),
                offset: const Offset(-170, 20),
                z: 0,
                float: float2,
                borderWidth: 1,
                shadow: _Shadow.none,
                opacity: 0.6,
                grayscale: 0.6,
              ),
              _OrbitNode(
                url: _thumbUrl,
                size: 32,
                center: Offset(cx, cy),
                offset: const Offset(20, -160),
                z: 0,
                float: float1,
                borderWidth: 1,
                shadow: _Shadow.none,
                opacity: 0.45,
                grayscale: 0.8,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _OrbitRing extends StatelessWidget {
  const _OrbitRing({
    required this.size,
    required this.opacity,
    required this.dashed,
  });

  final double size;
  final double opacity;
  final bool dashed;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Center(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.primary.withValues(alpha: opacity),
              width: 1,
              style: dashed ? BorderStyle.solid : BorderStyle.solid,
            ),
          ),
        ),
      ),
    );
  }
}

enum _Shadow { none, sm, md, lg }

List<BoxShadow>? _shadowFor(_Shadow s) {
  switch (s) {
    case _Shadow.none:
      return null;
    case _Shadow.sm:
      return const [
        BoxShadow(
          color: Color(0x14000000),
          blurRadius: 2,
          offset: Offset(0, 1),
        ),
      ];
    case _Shadow.md:
      return const [
        BoxShadow(
          color: Color(0x1F000000),
          blurRadius: 4,
          offset: Offset(0, 2),
        ),
      ];
    case _Shadow.lg:
      return const [
        BoxShadow(
          color: Color(0x33000000),
          blurRadius: 8,
          offset: Offset(0, 4),
        ),
      ];
  }
}

/// 灰度系数（amount 0~1，与 identity 矩阵线性插值）。
ColorFilter? _grayscale(double amount) {
  if (amount <= 0) return null;
  const identity = <double>[
    1,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ];
  const gray = <double>[
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ];
  if (amount >= 1) return const ColorFilter.matrix(gray);
  final m = List<double>.generate(
    20,
    (i) => identity[i] * (1 - amount) + gray[i] * amount,
  );
  return ColorFilter.matrix(m);
}

class _OrbitNode extends StatefulWidget {
  const _OrbitNode({
    required this.url,
    required this.size,
    required this.center,
    required this.offset,
    required this.z,
    required this.float,
    required this.borderWidth,
    required this.shadow,
    required this.opacity,
    required this.grayscale,
    this.showAudio = false,
    this.audioSize = 12,
  });

  final String url;
  final double size;
  final Offset center;
  final Offset offset;
  final double z;
  final AnimationController float;
  final double borderWidth;
  final _Shadow shadow;
  final double opacity;
  final double grayscale;
  final bool showAudio;
  final double audioSize;

  @override
  State<_OrbitNode> createState() => _OrbitNodeState();
}

class _OrbitNodeState extends State<_OrbitNode> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final top = widget.center.dy + widget.offset.dy - widget.size / 2;
    final left = widget.center.dx + widget.offset.dx - widget.size / 2;
    return AnimatedBuilder(
      animation: widget.float,
      builder: (context, child) {
        // float: 0→-10px Y + 0→2° rotate（reversing 自动往返）
        final t = widget.float.value;
        return Transform.translate(
          offset: Offset(0, -10 * t),
          child: Transform.rotate(angle: 0.035 * t, child: child),
        );
      },
      child: Positioned(
        top: top,
        left: left,
        child: AdaptiveInkWell(
          onTap: () {},
          onHover: (v) => setState(() => _hovered = v),
          borderRadius: BorderRadius.circular(widget.size / 2),
          child: AnimatedScale(
            scale: _hovered ? 1.1 : 1.0,
            duration: const Duration(milliseconds: 200),
            child: Opacity(
              opacity: widget.opacity,
              child: SizedBox(
                width: widget.size,
                height: widget.size,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.background,
                          width: widget.borderWidth,
                        ),
                        color: AppColors.deepNavy,
                        boxShadow: _shadowFor(widget.shadow),
                      ),
                      child: ClipOval(
                        child: ColorFiltered(
                          colorFilter:
                              _grayscale(widget.grayscale) ??
                              const ColorFilter.mode(
                                Colors.transparent,
                                BlendMode.dst,
                              ),
                          child: Image.network(
                            widget.url,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) =>
                                Container(color: AppColors.deepNavy),
                          ),
                        ),
                      ),
                    ),
                    if (widget.showAudio)
                      Positioned(
                        bottom: widget.size * 0.1,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Icon(
                            Icons.graphic_eq_rounded,
                            size: widget.audioSize,
                            color: AppColors.secondaryContainer,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CenterAvatar extends StatelessWidget {
  const _CenterAvatar({required this.url, required this.pulse});

  final String url;
  final Animation<double> pulse;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulse,
      builder: (context, child) {
        return Transform.scale(
          scale: 0.95 + 0.05 * pulse.value,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(
                    alpha: 0.7 * (1 - pulse.value),
                  ),
                  blurRadius: 6 * pulse.value,
                  spreadRadius: 2 * pulse.value,
                ),
              ],
            ),
            child: child,
          ),
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primary, AppColors.secondaryContainer],
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0x29000000),
                  blurRadius: 24,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.background, width: 3),
              ),
              child: ClipOval(
                child: Image.network(
                  url,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      Container(color: AppColors.surfaceVariant),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.background.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(9999),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Text(
              '@lin_ai',
              style: context.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── 底部 5 项导航已抽到 shared/widgets/main_bottom_nav.dart ─────────
