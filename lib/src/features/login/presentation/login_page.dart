import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/extensions/build_context_x.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 登录页 — 1:1 复刻 Stitch「登录页 - 音图」。
///
/// 设计要点：
/// - 顶部返回按钮
/// - 品牌大字标题 + 副标题
/// - 一键登录主按钮（蓝→紫渐变，阴影带 Electric Blue 12% 透明）
/// - 底部带链接的协议说明
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  /// 演示用脱敏手机号（与设计稿 1:1）。
  static const String _maskedPhone = '138 **** 8888';

  void _onBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/');
    }
  }

  void _onOneTapLogin(BuildContext context) {
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return AdaptiveScaffold(
      backgroundColor: AppColors.background,
      appBar: AdaptiveAppBar(
        backgroundColor: AppColors.background,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: AdaptiveIconButton(
            icon: const AdaptiveIcon(
              Icons.arrow_back_rounded,
              color: AppColors.textPrimary,
            ),
            onPressed: () => _onBack(context),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(flex: 2),
              Text(
                t.loginTitle,
                style: context.textTheme.displaySmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: AppTextStyles.bold,
                  height: 1.15,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                t.loginSubtitleYintu,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const Spacer(flex: 3),
              _OneTapLoginButton(
                label: t.oneTapLogin(_maskedPhone),
                onPressed: () => _onOneTapLogin(context),
              ),
              const SizedBox(height: 16),
              Center(
                child: _AgreementText(
                  text: t.oneTapAgreement(t.userAgreement, t.privacyPolicy),
                  linkColor: AppColors.electricBlue,
                  baseColor: AppColors.textHint,
                ),
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}

class _OneTapLoginButton extends StatelessWidget {
  const _OneTapLoginButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            AppColors.electricBlue, // #0052FF
            AppColors.tertiary, // #5136B0 (Digital Violet)
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.electricBlue.withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 8),
            spreadRadius: -2,
          ),
        ],
      ),
      child: AdaptiveInkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Center(
          child: Text(
            label,
            style: context.textTheme.titleMedium?.copyWith(
              color: AppColors.onPrimary,
              fontWeight: AppTextStyles.bold,
              fontSize: 16,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
    );
  }
}

class _AgreementText extends StatelessWidget {
  const _AgreementText({
    required this.text,
    required this.linkColor,
    required this.baseColor,
  });

  final String text;
  final Color linkColor;
  final Color baseColor;

  static const _linkKeys = <String>[
    '用户协议',
    '隐私政策',
    'User Agreement',
    'Privacy Policy',
  ];

  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];
    final remaining = StringBuffer(text);

    while (remaining.isNotEmpty) {
      // 找最近的链接关键词
      int? nearestStart;
      String? nearestWord;
      for (final word in _linkKeys) {
        final idx = remaining.toString().indexOf(word);
        if (idx >= 0 && (nearestStart == null || idx < nearestStart)) {
          nearestStart = idx;
          nearestWord = word;
        }
      }
      if (nearestStart == null || nearestWord == null) {
        spans.add(TextSpan(text: remaining.toString()));
        break;
      }
      if (nearestStart > 0) {
        spans.add(
          TextSpan(text: remaining.toString().substring(0, nearestStart)),
        );
      }
      spans.add(
        TextSpan(
          text: nearestWord,
          style: TextStyle(
            color: linkColor,
            fontWeight: AppTextStyles.semibold,
            decoration: TextDecoration.none,
          ),
          recognizer: TapGestureRecognizer()..onTap = () {},
        ),
      );
      remaining
        ..clear()
        ..write(
          remaining.toString().substring(nearestStart + nearestWord.length),
        );
    }

    return Text.rich(
      TextSpan(
        style: context.textTheme.bodySmall?.copyWith(
          color: baseColor,
          height: 1.55,
          fontSize: 12,
        ),
        children: spans,
      ),
      textAlign: TextAlign.center,
    );
  }
}
