import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// 音图 (yintu) Sonic Motion 设计系统色板。
///
/// 1:1 复刻 Stitch「Sonic Motion」设计系统：
/// - 主色：Electric Blue #0052ff（强调）/ #003ec7（按下态）
/// - 背景：#faf8ff（蓝紫调极浅）
/// - 字体：Plus Jakarta Sans（标题）、Inter（正文）、JetBrains Mono（标签）
/// - 圆角：8px 基础，16px 卡片
///
/// 兼容旧页面使用的字段（`textPrimary` / `textSecondary` / `accentCoral` 等），
/// 旧实现直接读取的色值仍指向一致的语义。
class AppColors {
  const AppColors._();

  // ── Sonic Motion 核心色 ──────────────────────────────────────────
  static const Color primary = Color(0xFF003EC7);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFF0052FF);
  static const Color onPrimaryContainer = Color(0xFFDDE1FF);

  static const Color secondary = Color(0xFF00677F);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFF00CCF9);
  static const Color onSecondaryContainer = Color(0xFF005266);

  static const Color tertiary = Color(0xFF5136B0);
  static const Color onTertiary = Color(0xFFFFFFFF);

  static const Color background = Color(0xFFFAF8FF);
  static const Color onBackground = Color(0xFF131B2E);

  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF131B2E);
  static const Color onSurfaceVariant = Color(0xFF434656);
  static const Color surfaceVariant = Color(0xFFF2F3FF);
  static const Color surfaceContainer = Color(0xFFEAEDFF);
  static const Color surfaceContainerHigh = Color(0xFFE2E7FF);

  static const Color outline = Color(0xFFE2E8F0);
  static const Color outlineVariant = Color(0xFFC3C5D9);
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFEAEDFF);

  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  // ── 兼容旧语义的别名（与 Sonic Motion 1:1 对齐） ─────────────────
  static const Color textPrimary = onSurface;
  static const Color textSecondary = onSurfaceVariant;
  static const Color textHint = Color(0xFF8E96A3);

  // ── 强调 / 装饰色（保持旧页面继续可用） ─────────────────────────
  static const Color accentCoral = Color(0xFFFF3B5C);
  static const Color accentOrange = Color(0xFFFF6B35);
  static const Color accentPurple = Color(0xFF6C63FF);
  static const Color accentBlueDark = Color(0xFF1976D2);
  static const Color accentBlueChat = Color(0xFF1A73E8);
  static const Color accentBlueSky = Color(0xFF0084FF);
  static const Color accentBlueBind = Color(0xFF4A90E2);
  static const Color accentBlueLogin = Color(0xFF007AFF);
  static const Color verifiedBadge = Color(0xFF0084FF);
  static const Color softPurple = Color(0xFFF0EEFF);

  // ── Sonic Motion 自定义令牌 ──────────────────────────────────────
  static const Color electricBlue = Color(0xFF0052FF);
  static const Color skyCyan = Color(0xFF00CCF9);
  static const Color digitalViolet = Color(0xFF5136B0);
  static const Color deepNavy = Color(0xFF020617);
  static const Color aiGlow = Color(0xFF7DD3FC);
  static const Color surfaceGray = Color(0xFFF8FAFC);
  static const Color borderSubtle = Color(0xFFE2E8F0);
  static const Color inversePrimary = Color(0xFFB7C4FF);
}

/// 字体标准定义（与 Stitch Sonic Motion 1:1 对齐）。
///
/// 字体阶梯：
/// - Plus Jakarta Sans：display / headline（标题）
/// - Inter：body（正文）
/// - JetBrains Mono：label（标签 / 元数据）
class AppTextStyles {
  const AppTextStyles._();

  // ── 字重阶梯 ─────────────────────────────────────────────────────
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semibold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extrabold = FontWeight.w800;

  // ── 字号阶梯（与 Sonic Motion 一致） ──────────────────────────────
  static const double displayLg = 48;
  static const double headlineLg = 32;
  static const double headlineLgMobile = 24;
  static const double headlineMd = 24;
  static const double headlineSm = 20;
  static const double bodyLg = 18;
  static const double bodyMd = 16;
  static const double bodySm = 14;
  static const double labelMd = 12;
  static const double labelSm = 10;

  // ── 兼容旧 adaptive widgets 的别名 ───────────────────────────────
  static const double labelLg = 12;
  static const double hero = 32;
  static const double display = 24;
  static const double headline = 20;
  static const double titleLg = 18;
  static const double titleMd = 16;
  static const double titleSm = 14;

  // ── 行高 ─────────────────────────────────────────────────────────
  static const double displayLgHeight = 56 / 48; // 1.17
  static const double headlineLgHeight = 40 / 32; // 1.25
  static const double headlineLgMobileHeight = 32 / 24; // 1.33
  static const double headlineMdHeight = 32 / 24; // 1.33
  static const double headlineSmHeight = 28 / 20; // 1.40
  static const double bodyLgHeight = 28 / 18; // 1.56
  static const double bodyMdHeight = 24 / 16; // 1.50
  static const double bodySmHeight = 20 / 14; // 1.43
  static const double labelMdHeight = 16 / 12; // 1.33
  static const double labelSmHeight = 14 / 10; // 1.40

  // ── 兼容旧行高 ──────────────────────────────────────────────────
  static const double heroHeight = 40 / 32;
  static const double displayHeight = 32 / 24;
  static const double headlineHeight = 28 / 20;
  static const double titleLgHeight = 26 / 18;
  static const double titleMdHeight = 24 / 16;
  static const double titleSmHeight = 20 / 14;
  static const double bodySmHeightLegacy = 18 / 12;
  static const double labelLgHeight = 16 / 12;

  // ── 字距 ─────────────────────────────────────────────────────────
  static const double displayLgLetterSpacing = -0.02;
  static const double headlineLgLetterSpacing = -0.01;
  static const double labelLetterSpacing = 0.05;
}

/// 音图 (yintu) 应用主题。
///
/// 1:1 复刻 Stitch「Sonic Motion」设计系统。
/// - 字体：Plus Jakarta Sans（标题）、Inter（正文）、JetBrains Mono（标签）
/// - 主色：Electric Blue #0052ff（容器） / #003ec7（按下态）
/// - 圆角：8px 基础，16px 卡片
class AppTheme {
  const AppTheme._();

  static ThemeData get light => _buildTheme(Brightness.light);
  static ThemeData get dark => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isLight = brightness == Brightness.light;

    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.electricBlue,
      brightness: brightness,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryContainer,
      onPrimaryContainer: AppColors.onPrimaryContainer,
      secondary: AppColors.secondary,
      onSecondary: AppColors.onSecondary,
      secondaryContainer: AppColors.secondaryContainer,
      onSecondaryContainer: AppColors.onSecondaryContainer,
      tertiary: AppColors.tertiary,
      onTertiary: AppColors.onTertiary,
      surface: isLight ? AppColors.surface : const Color(0xFF131B2E),
      onSurface: isLight ? AppColors.onSurface : const Color(0xFFE2E7FF),
      onSurfaceVariant: isLight
          ? AppColors.onSurfaceVariant
          : const Color(0xFFC3C5D9),
      surfaceContainerHighest: isLight
          ? AppColors.surfaceContainerHigh
          : const Color(0xFF283044),
      outline: AppColors.outline,
      outlineVariant: AppColors.outlineVariant,
      error: AppColors.error,
      onError: AppColors.onError,
    );

    // 基础 Material 字体（用于 Plus Jakarta Sans 注入的基线）。
    final baseTextTheme = isLight
        ? Typography.material2021().black
        : Typography.material2021().white;

    // Sonic Motion 三层字体：标题用 Plus Jakarta Sans、正文用 Inter、
    // 标签用 JetBrains Mono。整体覆盖在 Google Fonts 之后通过 copyWith 调字重 / 字号。
    final textTheme = GoogleFonts.interTextTheme(baseTextTheme).copyWith(
      // ── Display (48/w800) — Plus Jakarta Sans ─────────────────
      displayLarge: GoogleFonts.plusJakartaSans(
        fontWeight: AppTextStyles.extrabold,
        fontSize: AppTextStyles.displayLg,
        height: AppTextStyles.displayLgHeight,
        letterSpacing: AppTextStyles.displayLgLetterSpacing,
        color: AppColors.textPrimary,
      ),

      // ── Headline 32/w700 / 24/w700 / 24/w600 / 20/w500 ───────
      displayMedium: GoogleFonts.plusJakartaSans(
        fontWeight: AppTextStyles.bold,
        fontSize: AppTextStyles.headlineLg,
        height: AppTextStyles.headlineLgHeight,
        letterSpacing: AppTextStyles.headlineLgLetterSpacing,
        color: AppColors.textPrimary,
      ),
      displaySmall: GoogleFonts.plusJakartaSans(
        fontWeight: AppTextStyles.bold,
        fontSize: AppTextStyles.headlineLgMobile,
        height: AppTextStyles.headlineLgMobileHeight,
        color: AppColors.textPrimary,
      ),
      headlineLarge: GoogleFonts.plusJakartaSans(
        fontWeight: AppTextStyles.bold,
        fontSize: AppTextStyles.headlineLg,
        height: AppTextStyles.headlineLgHeight,
        letterSpacing: AppTextStyles.headlineLgLetterSpacing,
        color: AppColors.textPrimary,
      ),
      headlineMedium: GoogleFonts.plusJakartaSans(
        fontWeight: AppTextStyles.semibold,
        fontSize: AppTextStyles.headlineMd,
        height: AppTextStyles.headlineMdHeight,
        color: AppColors.textPrimary,
      ),
      headlineSmall: GoogleFonts.plusJakartaSans(
        fontWeight: AppTextStyles.medium,
        fontSize: AppTextStyles.headlineSm,
        height: AppTextStyles.headlineSmHeight,
        color: AppColors.textPrimary,
      ),

      // ── Title 18/w600 / 16/w600 / 14/w600 ───────────────────
      titleLarge: GoogleFonts.plusJakartaSans(
        fontWeight: AppTextStyles.semibold,
        fontSize: AppTextStyles.titleLg,
        height: AppTextStyles.titleLgHeight,
        color: AppColors.textPrimary,
      ),
      titleMedium: GoogleFonts.plusJakartaSans(
        fontWeight: AppTextStyles.semibold,
        fontSize: AppTextStyles.titleMd,
        height: AppTextStyles.titleMdHeight,
        letterSpacing: 0.01,
        color: AppColors.textPrimary,
      ),
      titleSmall: GoogleFonts.plusJakartaSans(
        fontWeight: AppTextStyles.semibold,
        fontSize: AppTextStyles.titleSm,
        height: AppTextStyles.titleSmHeight,
        letterSpacing: 0.01,
        color: AppColors.textPrimary,
      ),

      // ── Body 18/w400 / 16/w400 / 14/w400 — Inter ─────────────
      bodyLarge: GoogleFonts.inter(
        fontWeight: AppTextStyles.regular,
        fontSize: AppTextStyles.bodyLg,
        height: AppTextStyles.bodyLgHeight,
        color: AppColors.textPrimary,
      ),
      bodyMedium: GoogleFonts.inter(
        fontWeight: AppTextStyles.regular,
        fontSize: AppTextStyles.bodyMd,
        height: AppTextStyles.bodyMdHeight,
        color: AppColors.textPrimary,
      ),
      bodySmall: GoogleFonts.inter(
        fontWeight: AppTextStyles.regular,
        fontSize: AppTextStyles.bodySm,
        height: AppTextStyles.bodySmHeight,
        color: AppColors.textSecondary,
      ),

      // ── Label 12/w500 / 10/w500 — JetBrains Mono ────────────
      labelLarge: GoogleFonts.jetBrainsMono(
        fontWeight: AppTextStyles.medium,
        fontSize: AppTextStyles.labelMd,
        height: AppTextStyles.labelMdHeight,
        letterSpacing: AppTextStyles.labelLetterSpacing,
        color: AppColors.textSecondary,
      ),
      labelMedium: GoogleFonts.jetBrainsMono(
        fontWeight: AppTextStyles.medium,
        fontSize: AppTextStyles.labelSm,
        height: AppTextStyles.labelSmHeight,
        letterSpacing: AppTextStyles.labelLetterSpacing,
        color: AppColors.textSecondary,
      ),
      labelSmall: GoogleFonts.jetBrainsMono(
        fontWeight: AppTextStyles.medium,
        fontSize: AppTextStyles.labelSm,
        height: AppTextStyles.labelSmHeight,
        letterSpacing: AppTextStyles.labelLetterSpacing,
        color: AppColors.textSecondary,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      canvasColor: AppColors.background,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      fontFamily: GoogleFonts.inter().fontFamily,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontWeight: AppTextStyles.bold,
          fontSize: AppTextStyles.headlineLgMobile,
          height: AppTextStyles.headlineLgMobileHeight,
          letterSpacing: AppTextStyles.headlineLgLetterSpacing,
          color: AppColors.textPrimary,
        ),
        iconTheme: const IconThemeData(color: AppColors.textPrimary, size: 24),
      ),
      cardTheme: CardThemeData(
        clipBehavior: Clip.antiAlias,
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.border, width: 0.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: textTheme.titleSmall,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          side: const BorderSide(color: AppColors.border, width: 0.5),
          textStyle: textTheme.titleSmall,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(textStyle: textTheme.titleSmall),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceVariant,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.electricBlue,
            width: 1.5,
          ),
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: AppColors.textHint),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 0.5,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.textPrimary,
        unselectedLabelColor: AppColors.textSecondary,
        indicatorColor: AppColors.electricBlue,
        dividerColor: Colors.transparent,
        labelStyle: GoogleFonts.plusJakartaSans(
          fontWeight: AppTextStyles.bold,
          fontSize: AppTextStyles.bodyMd,
          height: AppTextStyles.bodyMdHeight,
        ),
        unselectedLabelStyle: GoogleFonts.plusJakartaSans(
          fontWeight: AppTextStyles.medium,
          fontSize: AppTextStyles.bodyMd,
          height: AppTextStyles.bodyMdHeight,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.electricBlue,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: textTheme.labelMedium,
        unselectedLabelStyle: textTheme.labelMedium,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.onPrimary;
          }
          return AppColors.border;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.electricBlue;
          }
          return AppColors.border;
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surfaceVariant,
        side: BorderSide.none,
        labelStyle: GoogleFonts.jetBrainsMono(
          fontWeight: AppTextStyles.medium,
          fontSize: AppTextStyles.labelSm,
          letterSpacing: AppTextStyles.labelLetterSpacing,
          color: AppColors.primary,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }
}
