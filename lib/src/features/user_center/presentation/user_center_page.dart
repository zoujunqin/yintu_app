import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 个人中心页。
class UserCenterPage extends StatelessWidget {
  const UserCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return AdaptiveScaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            _TopBar(title: '${t.me} - ${t.appName}'),
            const SizedBox(height: 8),
            const _ProfileHeader(),
            const SizedBox(height: 12),
            const _Tabs(),
            const SizedBox(height: 8),
            ..._demoNotes.map(
              (n) => Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
                child: _NoteCard(note: n),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          const AdaptiveIconButton(
            icon: AdaptiveIcon(Icons.more_horiz),
            onPressed: _noop,
          ),
          const AdaptiveIconButton(
            icon: AdaptiveIcon(Icons.share_outlined),
            onPressed: _noop,
          ),
        ],
      ),
    );
  }

  static void _noop() {}
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceVariant,
                  image: const DecorationImage(
                    image: NetworkImage('https://i.pravatar.cc/200?img=3'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Container(
                width: 22,
                height: 22,
                margin: const EdgeInsets.only(bottom: 2, right: 2),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                ),
                child: const AdaptiveIcon(
                  Icons.verified,
                  color: AppColors.verifiedBadge,
                  size: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Elena Rostova',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text.rich(
            const TextSpan(
              style: TextStyle(fontSize: 13, color: Color(0xFF86888B)),
              children: [
                TextSpan(text: 'ID: elena_designs · '),
                TextSpan(
                  text: 'IP: New York',
                  style: TextStyle(color: AppColors.textPrimary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StatItem(num: '128', label: t.statFollowing),
              const SizedBox(width: 24),
              _StatItem(num: '14.5k', label: t.statFollowers),
              const SizedBox(width: 24),
              _StatItem(num: '120k', label: t.statLikes),
            ],
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              t.interiorDesigner,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                height: 1.45,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: [
              _Tag(text: t.tagFemale),
              _Tag(text: t.tagAge),
              _Tag(text: t.tagDesign),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 40,
            child: AdaptiveInkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {},
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F1F2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const AdaptiveIcon(
                        Icons.edit_outlined,
                        size: 16,
                        color: AppColors.textPrimary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        t.editProfileSettings,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const AdaptiveIcon(
                        Icons.settings_outlined,
                        size: 16,
                        color: AppColors.textPrimary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.num, required this.label});
  final String num;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          num,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF86888B)),
        ),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F2),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
      ),
    );
  }
}

class _Tabs extends StatelessWidget {
  const _Tabs();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFF1F1F2), width: 0.5),
        ),
      ),
      child: Row(
        children: [
          _TabItem(label: '${t.notes} 2', active: true),
          _TabItem(label: t.collections, active: false),
          _TabItem(label: t.liked, active: false),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({required this.label, required this.active});
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: active ? AppColors.textPrimary : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              color: active ? AppColors.textPrimary : const Color(0xFF86888B),
            ),
          ),
        ),
      ),
    );
  }
}

class _Note {
  const _Note({
    required this.title,
    required this.author,
    required this.authorAvatar,
    required this.cover,
    required this.likes,
  });

  final String title;
  final String author;
  final String authorAvatar;
  final String cover;
  final int likes;
}

const _demoNotes = <_Note>[
  _Note(
    title: 'Creating the perfect reading nook: lighting matters',
    author: 'Elena R.',
    authorAvatar: 'https://i.pravatar.cc/100?img=3',
    cover: 'https://images.unsplash.com/photo-1519710164239-da123dc03ef4?w=600',
    likes: 1200,
  ),
  _Note(
    title: 'Morning coffee station setup ☕️',
    author: 'Elena R.',
    authorAvatar: 'https://i.pravatar.cc/100?img=3',
    cover: 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=600',
    likes: 842,
  ),
  _Note(
    title: 'WFH essentials: Keeping it clean',
    author: 'Elena R.',
    authorAvatar: 'https://i.pravatar.cc/100?img=3',
    cover: 'https://images.unsplash.com/photo-1499951360447-b19be8fe80f5?w=600',
    likes: 2100,
  ),
];

class _NoteCard extends StatelessWidget {
  const _NoteCard({required this.note});
  final _Note note;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 3 / 4,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                note.cover,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: AppColors.surfaceVariant,
                  child: const Center(
                    child: AdaptiveIcon(
                      Icons.image_outlined,
                      size: 48,
                      color: AppColors.textHint,
                    ),
                  ),
                ),
              ),
            ),
            const Positioned(top: 12, left: 12, child: _PlayBadge()),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.75),
                    ],
                    stops: const [0.5, 1],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1),
                          image: DecorationImage(
                            image: NetworkImage(note.authorAvatar),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          note.author,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withValues(alpha: 0.95),
                          ),
                        ),
                      ),
                      const AdaptiveIcon(
                        Icons.favorite,
                        color: Colors.white,
                        size: 14,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        _format(note.likes),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _format(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}k';
    return n.toString();
  }
}

class _PlayBadge extends StatelessWidget {
  const _PlayBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.4),
        shape: BoxShape.circle,
      ),
      child: const AdaptiveIcon(
        Icons.play_arrow,
        color: Colors.white,
        size: 18,
      ),
    );
  }
}
