import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 设置页 — 1:1 复刻 Stitch「设置 - 小红书风格」。
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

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
          t.settings,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          _Section(
            title: t.accountSecurity,
            items: [
              _Item(label: t.accountInfo, onTap: () {}),
              _Item(label: t.securityCenter, onTap: () {}),
            ],
          ),
          _Section(
            title: t.notifications,
            items: [
              _Item(label: t.pushNotifications, onTap: () {}),
              _Item(label: t.emailSubscriptions, onTap: () {}),
            ],
          ),
          _Section(
            title: t.privacy,
            items: [
              _Item(label: t.privacySettings, onTap: () {}),
              _Item(label: t.blockedAccounts, onTap: () {}),
            ],
          ),
          _Section(
            title: t.general,
            items: [
              _Item(label: t.language, value: t.english, onTap: () {}),
              _Item(label: t.clearCache, value: '124 MB', onTap: () {}),
            ],
          ),
          _Section(
            title: t.about,
            items: [
              _Item(label: t.aboutUs, onTap: () {}),
              _Item(label: t.termsOfService, onTap: () {}),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: _LogOutButton(label: t.logOut),
          ),
        ],
      ),
    );
  }

  static void _noop() {}
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.items});
  final String title;
  final List<_Item> items;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Text(
              title.toUpperCase(),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF8E8E93),
                letterSpacing: 0.5,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  items[i],
                  if (i != items.length - 1)
                    const Divider(
                      height: 0.5,
                      thickness: 0.5,
                      color: Color(0xFFE5E5EA),
                      indent: 16,
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.label, this.value, required this.onTap});
  final String label;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AdaptiveInkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            if (value != null) ...[
              Text(
                value!,
                style: const TextStyle(fontSize: 15, color: Color(0xFF8E8E93)),
              ),
              const SizedBox(width: 8),
            ],
            const AdaptiveIcon(
              Icons.chevron_right,
              color: Color(0xFFC7C7CC),
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

class _LogOutButton extends StatelessWidget {
  const _LogOutButton({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: AdaptiveInkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          alignment: Alignment.center,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.error,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
