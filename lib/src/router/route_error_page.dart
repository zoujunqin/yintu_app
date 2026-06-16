import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spring_slumber_app/src/const/shell_router_enum.dart';

import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';
import 'package:spring_slumber_app/src/shared/widgets/main_bottom_nav.dart';

/// 路由 404 / 错误兜底页（由 [GoRouter.errorBuilder] 调用）。
class RouteErrorPage extends StatelessWidget {
  const RouteErrorPage({required this.error, super.key});

  final Exception? error;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return AdaptiveScaffold(
      appBar: AppBar(title: Text(t.routeNotFound)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AdaptiveIcon(
                Icons.error_outline_rounded,
                size: 64,
                color: AppColors.textHint,
              ),
              const SizedBox(height: 16),
              Text(
                t.routeNotFound,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                error?.toString() ?? t.routeNotFoundDesc,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => context.go('/'),
                child: const Text('Back to Home'),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: MainBottomNav(
        current: ShellRouterEnum.home,
        onTap: (_) => context.go('/'),
      ),
    );
  }
}
