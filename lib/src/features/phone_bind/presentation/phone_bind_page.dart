import 'dart:async';

import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 绑定手机号弹窗页 — 1:1 复刻 Stitch「绑定手机号弹窗」。
class PhoneBindPage extends StatefulWidget {
  const PhoneBindPage({super.key});

  @override
  State<PhoneBindPage> createState() => _PhoneBindPageState();
}

class _PhoneBindPageState extends State<PhoneBindPage> {
  int _seconds = 0;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onSendCode() {
    if (_seconds > 0) return;
    setState(() => _seconds = 60);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds <= 1) {
        timer.cancel();
        setState(() => _seconds = 0);
      } else {
        setState(() => _seconds--);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return AdaptiveScaffold(
      backgroundColor: AppColors.surfaceVariant,
      appBar: AdaptiveAppBar(
        backgroundColor: AppColors.surface,
        title: Text(
          t.bindPhoneTitle,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    t.bindPhoneDescription,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF666666),
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 28),
                  _Label(text: t.phoneNumber),
                  const SizedBox(height: 8),
                  _InputWrapper(
                    child: Row(
                      children: [
                        _CountryCode(text: t.countryCode),
                        const SizedBox(width: 16),
                        Expanded(
                          child: AdaptiveTextField(
                            keyboardType: TextInputType.phone,
                            placeholder: t.phoneBindHint,
                            style: const TextStyle(
                              fontSize: 15,
                              color: AppColors.textPrimary,
                            ),
                            placeholderStyle: const TextStyle(
                              color: Color(0xFFBBBBBB),
                              fontSize: 15,
                            ),
                            decoration: const InputDecoration(
                              counterText: '',
                              border: InputBorder.none,
                              isCollapsed: true,
                              contentPadding: EdgeInsets.zero,
                              filled: false,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  _Label(text: t.verificationCode),
                  const SizedBox(height: 8),
                  _InputWrapper(
                    child: Row(
                      children: [
                        Expanded(
                          child: AdaptiveTextField(
                            keyboardType: TextInputType.number,
                            style: const TextStyle(
                              fontSize: 15,
                              color: AppColors.textPrimary,
                              letterSpacing: 1,
                            ),
                            placeholderStyle: const TextStyle(
                              color: Color(0xFFBBBBBB),
                              fontSize: 15,
                              letterSpacing: 0,
                            ),
                            decoration: const InputDecoration(
                              counterText: '',
                              border: InputBorder.none,
                              isCollapsed: true,
                              contentPadding: EdgeInsets.zero,
                              filled: false,
                            ),
                          ),
                        ),
                        _SendCodeButton(
                          seconds: _seconds,
                          onTap: _onSendCode,
                          label: t.sendCode,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  _ConfirmButton(label: t.confirmBind),
                  const SizedBox(height: 20),
                  Center(
                    child: Text.rich(
                      TextSpan(
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF999999),
                        ),
                        children: [
                          TextSpan(text: t.bindAgreementPrefix),
                          TextSpan(
                            text: t.userAgreement,
                            style: const TextStyle(
                              color: AppColors.accentBlueBind,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          AdaptiveInkWell(
            onTap: () => Navigator.of(context).maybePop(),
            child: Container(
              height: 52,
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  top: BorderSide(color: Color(0xFFF0F0F0), width: 0.5),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                t.close,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF666666),
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        color: Color(0xFF888888),
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _InputWrapper extends StatelessWidget {
  const _InputWrapper({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: const Color(0xFFE8E8E8), width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: child,
    );
  }
}

class _CountryCode extends StatelessWidget {
  const _CountryCode({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          const AdaptiveIcon(
            Icons.keyboard_arrow_down,
            size: 16,
            color: Color(0xFF999999),
          ),
        ],
      ),
    );
  }
}

class _SendCodeButton extends StatelessWidget {
  const _SendCodeButton({
    required this.seconds,
    required this.onTap,
    required this.label,
  });

  final int seconds;
  final VoidCallback onTap;
  final String label;

  @override
  Widget build(BuildContext context) {
    final disabled = seconds > 0;
    return AdaptiveTextButton(
      onPressed: disabled ? null : onTap,
      child: Text(
        disabled ? '${seconds}s' : label,
        style: TextStyle(
          color: disabled ? const Color(0xFFCCCCCC) : AppColors.accentBlueBind,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _ConfirmButton extends StatelessWidget {
  const _ConfirmButton({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.accentBlueBind, Color(0xFF357ABD)],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentBlueBind.withValues(alpha: 0.28),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: AdaptiveInkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
