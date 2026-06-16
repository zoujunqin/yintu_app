import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/features/home/widgets/audio_visualizer.dart';
import 'package:spring_slumber_app/src/features/home/widgets/tag_chip.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/extensions/build_context_x.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 首页 feed 卡片模型。
class HomePost {
  const HomePost({
    required this.id,
    required this.coverUrl,
    required this.tags,
    required this.authorHandle,
    required this.authorAvatar,
    required this.timestampLabel,
    required this.likes,
    required this.comments,
    required this.caption,
    required this.audioTitle,
    required this.audioSubtitle,
    required this.audioTag,
    this.playing = false,
  });

  final String id;
  final String coverUrl;
  final List<String> tags;
  final String authorHandle;
  final String authorAvatar;
  final String timestampLabel;
  final int likes;
  final int comments;
  final String caption;
  final String audioTitle;
  final String audioSubtitle;
  final String audioTag;
  final bool playing;
}

/// Sonic Motion 风格 feed 项（无外卡片，左右撑满到屏幕边）：
/// 顶部 70% 媒体 → 标签 → 作者信息 → 操作行 → 描述 → 音频签名。
class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});

  final HomePost post;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── 媒体区（占条目 70% 高度，4:3 比例，全宽） ─────────────
        Stack(
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Image.network(
                post.coverUrl,
                fit: BoxFit.cover,
                loadingBuilder: (_, child, p) =>
                    p == null ? child : _mediaPlaceholder(),
                errorBuilder: (_, _, _) => _mediaPlaceholder(),
              ),
            ),
            // 顶部品牌色发光（Aura 层）
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.electricBlue.withValues(alpha: 0.12),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.4],
                    ),
                  ),
                ),
              ),
            ),
            // 中央播放按钮（如果非 playing 则显示）
            if (!post.playing)
              Center(
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.surface.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.electricBlue.withValues(alpha: 0.3),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const AdaptiveIcon(
                    Icons.play_arrow_rounded,
                    size: 32,
                    color: AppColors.electricBlue,
                  ),
                ),
              ),
          ],
        ),

        // ── 标签行 ─────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: post.tags
                .map((tag) => TagChip(label: tag))
                .toList(growable: false),
          ),
        ),

        // ── 作者信息行 ─────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Row(
            children: [
              _AuthorAvatar(url: post.authorAvatar, handle: post.authorHandle),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      post.authorHandle,
                      style: context.textTheme.titleSmall?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      post.timestampLabel,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const AdaptiveIcon(
                Icons.more_horiz_rounded,
                size: 20,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),

        // ── 操作行（点赞 / 评论 / 分享） ──────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Row(
            children: [
              _ActionButton(
                icon: Icons.favorite_rounded,
                count: _formatCount(post.likes),
                iconColor: AppColors.electricBlue,
                onTap: () {},
              ),
              const SizedBox(width: 18),
              _ActionButton(
                icon: Icons.chat_bubble_rounded,
                count: _formatCount(post.comments),
                iconColor: AppColors.textSecondary,
                onTap: () {},
              ),
              const Spacer(),
              AdaptiveInkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      const AdaptiveIcon(
                        Icons.ios_share_rounded,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        t.share,
                        style: context.textTheme.labelMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // ── 描述 ───────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Text(
            post.caption,
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppColors.textPrimary,
              height: 1.45,
            ),
          ),
        ),

        // ── 音频签名 ──────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.aiGlow.withValues(alpha: 0.4),
                width: 0.5,
              ),
            ),
            child: Row(
              children: [
                const AdaptiveIcon(
                  Icons.music_note_rounded,
                  size: 16,
                  color: AppColors.electricBlue,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        post.audioTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: AppTextStyles.semibold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        post.audioSubtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                AudioVisualizer(
                  animated: post.playing,
                  color: post.playing
                      ? AppColors.electricBlue
                      : AppColors.secondaryContainer,
                  progress: post.playing ? 1.0 : 0.6,
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.electricBlue.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    post.audioTag,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: AppColors.electricBlue,
                      fontWeight: AppTextStyles.semibold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _mediaPlaceholder() => Container(
    color: AppColors.surfaceContainer,
    child: const Center(
      child: AdaptiveIcon(
        Icons.movie_creation_outlined,
        size: 40,
        color: AppColors.textHint,
      ),
    ),
  );

  String _formatCount(int n) {
    if (n >= 10000) {
      return '${(n / 10000).toStringAsFixed(1)}w';
    }
    if (n >= 1000) {
      return '${(n / 1000).toStringAsFixed(1)}k';
    }
    return n.toString();
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.count,
    required this.iconColor,
    required this.onTap,
  });

  final IconData icon;
  final String count;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AdaptiveInkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(
          children: [
            AdaptiveIcon(icon, size: 18, color: iconColor),
            const SizedBox(width: 6),
            Text(
              count,
              style: context.textTheme.labelMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: AppTextStyles.semibold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 作者头像：圆形描边 + 网络图，加载失败时回退到首字母占位。
///
/// 头像 URL 不可用（如 403、网络异常）时，[Image.network] 的 [errorBuilder]
/// 会返回 [_AvatarInitial]，避免抛出未处理的 [NetworkImageLoadException]，
/// 同时保留视觉占位。
class _AuthorAvatar extends StatelessWidget {
  const _AuthorAvatar({required this.url, required this.handle});

  final String url;
  final String handle;

  static const _palette = <Color>[
    Color(0xFF0052FF), // electric blue
    Color(0xFF5136B0), // digital violet
    Color(0xFF00CCF9), // sky cyan
    Color(0xFFFF3B5C), // accent coral
    Color(0xFF6C63FF), // accent purple
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _bgColorFor(handle),
        border: Border.all(
          color: AppColors.electricBlue.withValues(alpha: 0.4),
          width: 1.5,
        ),
      ),
      child: Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _AvatarInitial(handle: handle),
        loadingBuilder: (_, child, progress) =>
            progress == null ? child : const SizedBox.shrink(),
      ),
    );
  }

  Color _bgColorFor(String handle) {
    final hash = handle.codeUnits.fold<int>(0, (a, b) => (a + b) & 0x7fffffff);
    return _palette[hash % _palette.length];
  }
}

/// 头像占位：以作者 handle 首字母居中显示，配色由 [_AuthorAvatar._palette]
/// 按 handle 哈希稳定分配，让不同的作者有不同底色。
class _AvatarInitial extends StatelessWidget {
  const _AvatarInitial({required this.handle});

  final String handle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        _initialOf(handle),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
    );
  }

  String _initialOf(String handle) {
    if (handle.isEmpty) return '?';
    final stripped = handle.startsWith('@') ? handle.substring(1) : handle;
    return stripped.isEmpty ? '?' : stripped[0].toUpperCase();
  }
}
