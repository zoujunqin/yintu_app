import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 个人信息编辑页 — 1:1 复刻 Stitch「个人信息 - 小红书风格」。
class UserInfoPage extends StatelessWidget {
  const UserInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return AdaptiveScaffold(
      backgroundColor: AppColors.surfaceVariant,
      appBar: AdaptiveAppBar(
        backgroundColor: AppColors.surface,
        leading: const AdaptiveIconButton(
          icon: AdaptiveIcon(Icons.arrow_back),
          onPressed: _noop,
        ),
        title: Text(
          t.personalInfo,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: const Column(
        children: [
          _TopBar(),
          Expanded(child: _Body()),
        ],
      ),
    );
  }

  static void _noop() {}
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          AdaptiveIcon(Icons.explore, size: 20, color: Color(0xFF555555)),
          AdaptiveIcon(Icons.share, size: 20, color: Color(0xFF555555)),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const SizedBox(height: 12),
        const _ProfileSection(),
        const SizedBox(height: 12),
        _InfoCard(
          rows: [
            _InfoRow(label: t.username, value: 'Alex Morgan'),
            _InfoRow(label: t.userId, value: 'XHS-8839201'),
            _InfoRow(label: t.gender, value: 'Prefer not to say'),
            _InfoRow(label: t.birthday, value: '1995-08-14'),
            _InfoRow(label: t.region, value: 'San Francisco, CA'),
          ],
        ),
        const SizedBox(height: 12),
        _BioSection(),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Your profile information is visible to others according to your privacy settings.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _ProfileSection extends StatelessWidget {
  const _ProfileSection();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
              image: const DecorationImage(
                image: NetworkImage('https://i.pravatar.cc/200?img=8'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 12),
          AdaptiveInkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(4),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AdaptiveIcon(
                    Icons.photo_camera,
                    size: 18,
                    color: AppColors.accentBlueDark,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    t.changePhoto,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.accentBlueDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow {
  const _InfoRow({required this.label, required this.value});
  final String label;
  final String value;
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.rows});
  final List<_InfoRow> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: AppColors.divider, width: 0.5),
          bottom: BorderSide(color: AppColors.divider, width: 0.5),
        ),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            _InfoTile(row: rows[i]),
            if (i != rows.length - 1)
              const Divider(
                height: 0.5,
                thickness: 0.5,
                color: Color(0xFFF0F0F0),
                indent: 16,
              ),
          ],
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.row});
  final _InfoRow row;

  @override
  Widget build(BuildContext context) {
    return AdaptiveInkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            SizedBox(
              width: 100,
              child: Text(
                row.label,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF777777),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Expanded(
              child: Text(
                row.value,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: 4),
            const AdaptiveIcon(
              Icons.chevron_right,
              color: Color(0xFFB0B0B0),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

class _BioSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AdaptiveIcon(
                Icons.edit_note,
                size: 18,
                color: Color(0xFF777777),
              ),
              const SizedBox(width: 6),
              Text(
                t.bio,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF777777),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Digital designer specializing in clean, modern interfaces. Coffee enthusiast, amateur photographer, and always exploring new minimalist trends in urban environments.',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF333333),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
