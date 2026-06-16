import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/extensions/build_context_x.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 消息页 — 1:1 复刻 Stitch「消息页 - 音图」
/// (screenId 687fb48573ff48ff95931293b1d26c2f)。
///
/// 布局：顶栏（搜索 / Sonic Motion 标题 / 设置）→ Segmented Control
/// （Messages / Notifications）→ 消息列表（3 条：未读-音频 / 已读-GIF /
/// 已读-文字首字母头像）。
class MessagePage extends StatelessWidget {
  const MessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      backgroundColor: AppColors.background,
      body: const Column(
        children: [
          _MessageTopBar(),
          Expanded(child: _MessageBody()),
        ],
      ),
    );
  }
}

// ── 顶栏：搜索 / Sonic Motion 标题 / 设置 ─────────────────────

class _MessageTopBar extends StatelessWidget {
  const _MessageTopBar();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Material(
      color: AppColors.background,
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 64,
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.borderSubtle, width: 0.5),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              AdaptiveIconButton(
                icon: const AdaptiveIcon(
                  Icons.search_rounded,
                  color: AppColors.onSurfaceVariant,
                ),
                onPressed: () {},
              ),
              Expanded(
                child: Center(
                  child: Text(
                    t.appName,
                    style: context.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              AdaptiveIconButton(
                icon: const AdaptiveIcon(
                  Icons.settings_rounded,
                  color: AppColors.onSurfaceVariant,
                ),
                onPressed: () => context.go('/settings'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Body：Segmented Control + 消息列表 ────────────────────────

class _MessageBody extends StatelessWidget {
  const _MessageBody();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: const [
        _SegmentedControl(),
        SizedBox(height: 24),
        _MessagesList(),
      ],
    );
  }
}

class _SegmentedControl extends StatelessWidget {
  const _SegmentedControl();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _SegmentItem(label: t.inbox, active: true, onTap: () {}),
          ),
          Expanded(
            child: _SegmentItem(
              label: t.notifications,
              active: false,
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentItem extends StatelessWidget {
  const _SegmentItem({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AdaptiveInkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: active ? AppColors.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: active
              ? const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 2,
                    offset: Offset(0, 1),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'JetBrainsMono',
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.6,
            color: active ? AppColors.primary : AppColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _MessagesList extends StatelessWidget {
  const _MessagesList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _MessageItem(
          handle: '@beat_master',
          preview: 'Sent a sound mix',
          time: '2m',
          avatarUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuCk7--w1bMy7s0qpCvfKsaoU8jardt5BE_WTY3Z7AEjDD1IH92BqxTCPegJOWH_HBTm2QT2Y8hBR_970L4hJJ9craAfWq51cyw0DFqrMJZrYm2i2cgpSagdPkqBreB0bRwWd-gHDxO_za_4fOI_eUu3Iy9emEmZVF7jpc1X-TWMC2j6msIvvG7RMMLJrK_ywNnKjyMxx-ggp2KhEudiZeygCCGKPkTp5YlWFtu0Pb7aMYtZnusvZJWkJ0B-ifQxHrAnrUCbuXXLSgU',
          unread: 2,
          online: true,
          iconKind: _MessageIconKind.audio,
          unreadLabel: '2',
        ),
        SizedBox(height: 16),
        _MessageItem(
          handle: '@vibe_queen',
          preview: 'Shared a trending visual',
          time: '1h',
          avatarUrl:
              'https://lh3.googleusercontent.com/aida-public/AB6AXuAITIcbXkJozoIGrSd5YD6WX90AeX-HgwmGxYUi1ELZj9A_f66lgbB_jjUwJQd1J0vfcy62rnK_YU30y7um9Cjt-QBxFnI0GuIKp6MZOp4WLcgIbuA_6BE5aCPGhax-pUFfJzn9BklXE1kFvKjvQI0oqgpPn4Equhe0fo9AeIHyYZmY5BXvi1y_PHJ17y1KnwReBUIfjdqS2tp10_wDPhq02VSux5JIiqO27Gfg0QSVQZRrJ2_f1XJSuD9b3kOOL2Oh20PFluLnSG0',
          iconKind: _MessageIconKind.gif,
        ),
        SizedBox(height: 16),
        _MessageItem(
          handle: '@synth_wave',
          preview: 'That last drop was insane 🔥',
          time: '5h',
          iconKind: _MessageIconKind.text,
          initial: 'S',
        ),
      ],
    );
  }
}

enum _MessageIconKind { audio, gif, text }

class _MessageItem extends StatelessWidget {
  const _MessageItem({
    required this.handle,
    required this.preview,
    required this.time,
    required this.iconKind,
    this.avatarUrl,
    this.initial,
    this.unread = 0,
    this.online = false,
    this.unreadLabel,
  });

  final String handle;
  final String preview;
  final String time;
  final _MessageIconKind iconKind;
  final String? avatarUrl;
  final String? initial;
  final int unread;
  final bool online;
  final String? unreadLabel;

  @override
  Widget build(BuildContext context) {
    final read = unread == 0;
    return AdaptiveInkWell(
      onTap: () => context.go('/chat'),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _Avatar(url: avatarUrl, initial: initial, online: online),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Expanded(
                        child: Text(
                          handle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: read
                                ? FontWeight.w400
                                : FontWeight.w600,
                            color: AppColors.onSurface,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        time,
                        style: TextStyle(
                          fontFamily: 'JetBrainsMono',
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.5,
                          color: read
                              ? AppColors.onSurfaceVariant
                              : AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (iconKind == _MessageIconKind.audio)
                        const Icon(
                          Icons.graphic_eq_rounded,
                          size: 16,
                          color: AppColors.secondary,
                        )
                      else if (iconKind == _MessageIconKind.gif)
                        const Icon(
                          Icons.gif_box_rounded,
                          size: 16,
                          color: AppColors.onSurfaceVariant,
                        ),
                      if (iconKind != _MessageIconKind.text)
                        const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          preview,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodySmall?.copyWith(
                            fontWeight: read
                                ? FontWeight.w400
                                : FontWeight.w600,
                            color: read
                                ? AppColors.onSurfaceVariant
                                : AppColors.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (unreadLabel != null) ...[
              const SizedBox(width: 12),
              _UnreadBadge(label: unreadLabel!),
            ],
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({this.url, this.initial, this.online = false});

  final String? url;
  final String? initial;
  final bool online;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 56,
      child: Stack(
        children: [
          if (url != null)
            ClipOval(
              child: Image.network(
                url!,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    Container(color: AppColors.surfaceVariant),
              ),
            )
          else
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.tertiary,
              ),
              child: Text(
                initial!,
                style: context.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.onTertiary,
                ),
              ),
            ),
          if (online)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        shape: BoxShape.circle,
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'JetBrainsMono',
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
          color: AppColors.onPrimaryContainer,
        ),
      ),
    );
  }
}

// ── 底部 5 项导航已抽到 shared/widgets/main_bottom_nav.dart ─────────
