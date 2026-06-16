import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/extensions/build_context_x.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 搜索页 — 1:1 复刻 Stitch「搜索页 - 音图」
/// (screenId 40cc697b22764cbfbd329ba742e0adbd)。
///
/// 布局：固定顶栏（返回 + 圆角搜索输入）→ 最近搜索（横向滚动）
/// → Trending Now 卡片（surface-gray + border-subtle + shadow-sm）。
class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: const [
          _SearchTopBar(),
          Expanded(child: _SearchBody()),
        ],
      ),
    );
  }
}

// ── 固定顶栏（h-16, border-b, 返回 + 圆角搜索 + tune）─────────────

class _SearchTopBar extends StatelessWidget {
  const _SearchTopBar();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 64,
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.outlineVariant, width: 0.5),
            ),
          ),
          padding: const EdgeInsets.only(right: 16),
          child: Row(
            children: [
              AdaptiveInkWell(
                onTap: () => _goBack(context),
                borderRadius: BorderRadius.circular(20),
                width: 40,
                height: 40,
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: AdaptiveIcon(
                    Icons.arrow_back_rounded,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(width: 8),
              const Expanded(child: _PillSearchField()),
            ],
          ),
        ),
      ),
    );
  }

  void _goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/');
    }
  }
}

/// 圆角搜索输入：`bg-surface-container-low border border-border-subtle
/// rounded-full pl-10 py-2`。
class _PillSearchField extends StatelessWidget {
  const _PillSearchField();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 12),
            child: AdaptiveIcon(
              Icons.search_rounded,
              size: 20,
              color: AppColors.textSecondary,
            ),
          ),
          TextField(
            textInputAction: TextInputAction.search,
            style: context.textTheme.bodySmall,
            decoration: InputDecoration(
              isCollapsed: true,
              contentPadding: const EdgeInsets.fromLTRB(40, 12, 16, 12),
              hintText: t.searchHint,
              hintStyle: context.textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              filled: false,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Body：最近搜索 / 趋势榜 / 分类 ──────────────────────────────

class _SearchBody extends StatelessWidget {
  const _SearchBody();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: 24, bottom: 24),
      children: const [
        _RecentSearchesSection(),
        SizedBox(height: 32),
        _TrendingNowSection(),
      ],
    );
  }
}

// ── Recent Searches（横向滚动，4 个 chip）──────────────────────

const _recentTags = <String>[
  'Cyberpunk',
  '8-bit remix',
  'Cat memes',
  'Synthwave',
];

class _RecentSearchesSection extends StatelessWidget {
  const _RecentSearchesSection();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  t.recentSearches,
                  style: context.textTheme.headlineMedium?.copyWith(
                    fontSize: 20,
                    color: AppColors.textPrimary,
                    height: 1.3,
                  ),
                ),
              ),
              AdaptiveIconButton(
                icon: const AdaptiveIcon(
                  Icons.delete_outline_rounded,
                  size: 20,
                  color: AppColors.textSecondary,
                ),
                onPressed: () {},
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // 与设计稿 1:1：`flex overflow-x-auto hide-scrollbar gap-2 pb-2`
        // 用 ListView 横向 + 关闭滚动指示器模拟 hide-scrollbar。
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _recentTags.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, i) => _RecentSearchChip(label: _recentTags[i]),
          ),
        ),
      ],
    );
  }
}

/// `bg-primary-container/10 text-primary-fixed-dim border-primary-container/20
///  px-4 py-2 rounded-full font-label-md`。
class _RecentSearchChip extends StatelessWidget {
  const _RecentSearchChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return AdaptiveInkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(9999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.primaryContainer.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(9999),
          border: Border.all(
            color: AppColors.primaryContainer.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: 'JetBrainsMono',
            fontSize: 12,
            fontWeight: FontWeight.w500,
            height: 1.33,
            letterSpacing: 0.6,
            color: AppColors.inversePrimary,
          ),
        ),
      ),
    );
  }
}

// ── Trending Now 卡片（surface-gray + border-subtle + shadow-sm）────

enum _Trend { rising, flat, falling }

class _TrendingItem {
  const _TrendingItem({
    required this.rank,
    required this.label,
    required this.count,
    required this.trend,
  });

  final int rank;
  final String label;
  final String count;
  final _Trend trend;
}

const _trendingItems = <_TrendingItem>[
  _TrendingItem(
    rank: 1,
    label: '#SummerVibes',
    count: '245k',
    trend: _Trend.rising,
  ),
  _TrendingItem(
    rank: 2,
    label: 'Neon Nights',
    count: '182k',
    trend: _Trend.rising,
  ),
  _TrendingItem(
    rank: 3,
    label: 'Lo-fi Beats',
    count: '150k',
    trend: _Trend.flat,
  ),
];

class _TrendingNowSection extends StatelessWidget {
  const _TrendingNowSection();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceGray,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderSubtle, width: 1),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000), // shadow-sm
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const AdaptiveIcon(
                  Icons.trending_up_rounded,
                  size: 18,
                  color: AppColors.electricBlue,
                ),
                const SizedBox(width: 6),
                Text(
                  t.trendingNow,
                  style: context.textTheme.headlineMedium?.copyWith(
                    fontSize: 20,
                    color: AppColors.textPrimary,
                    height: 1.3,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (final item in _trendingItems) ...[
              _TrendingRow(item: item),
              if (item != _trendingItems.last) const SizedBox(height: 4),
            ],
          ],
        ),
      ),
    );
  }
}

class _TrendingRow extends StatefulWidget {
  const _TrendingRow({required this.item});

  final _TrendingItem item;

  @override
  State<_TrendingRow> createState() => _TrendingRowState();
}

class _TrendingRowState extends State<_TrendingRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return AdaptiveInkWell(
      onTap: () {},
      onHover: (v) => setState(() => _hovered = v),
      borderRadius: BorderRadius.circular(8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: _hovered ? AppColors.borderSubtle : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 24,
              child: Text(
                '${widget.item.rank}',
                textAlign: TextAlign.center,
                style: context.textTheme.headlineMedium?.copyWith(
                  fontSize: 20,
                  color: AppColors.outline,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: context.textTheme.bodyMedium!.copyWith(
                      fontWeight: AppTextStyles.medium,
                      color: _hovered
                          ? AppColors.electricBlue
                          : AppColors.textPrimary,
                    ),
                    child: Text(widget.item.label),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    t.posts(widget.item.count),
                    style: context.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            _TrendIcon(trend: widget.item.trend),
          ],
        ),
      ),
    );
  }
}

class _TrendIcon extends StatelessWidget {
  const _TrendIcon({required this.trend});

  final _Trend trend;

  @override
  Widget build(BuildContext context) {
    switch (trend) {
      case _Trend.rising:
        return const AdaptiveIcon(
          Icons.arrow_upward_rounded,
          size: 20,
          color: AppColors.secondary,
        );
      case _Trend.flat:
        return const AdaptiveIcon(
          Icons.remove_rounded,
          size: 20,
          color: AppColors.outline,
        );
      case _Trend.falling:
        return const AdaptiveIcon(
          Icons.arrow_downward_rounded,
          size: 20,
          color: AppColors.electricBlue,
        );
    }
  }
}
