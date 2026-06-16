import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spring_slumber_app/src/features/home/widgets/home_app_bar.dart';
import 'package:spring_slumber_app/src/features/home/widgets/post_card.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive.dart';
import 'package:spring_slumber_app/src/shared/extensions/build_context_x.dart';
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

/// 首页 — 1:1 复刻 Stitch「首页 - 单列流布局（音图）」。
///
/// 布局：顶栏（推荐 / 关注 Tab 居中 + 搜索）→ 单列 feed 卡片。
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_handleTabChange);
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _tabController.dispose();
    super.dispose();
  }

  void _handleTabChange() {
    if (_tabController.indexIsChanging) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return AdaptiveScaffold(
      backgroundColor: AppColors.background,
      appBar: HomeAppBar(
        tabController: _tabController,
        tabLabels: <String>[t.recommended, t.follow],
        onSearchTap: () => context.go('/search'),
      ),
      body: TabBarView(
        controller: _tabController,
        physics: const BouncingScrollPhysics(),
        children: <Widget>[
          _FeedList(posts: _recommendedPosts),
          _FeedList(posts: _followedPosts, emptyHint: t.follow),
        ],
      ),
    );
  }
}

class _FeedList extends StatelessWidget {
  const _FeedList({required this.posts, this.emptyHint = '暂无内容'});

  final List<HomePost> posts;
  final String emptyHint;

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return _EmptyFeed(hint: emptyHint);
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 4, bottom: 24),
      itemCount: posts.length,
      itemBuilder: (_, i) => PostCard(post: posts[i]),
    );
  }
}

class _EmptyFeed extends StatelessWidget {
  const _EmptyFeed({required this.hint});
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: const AdaptiveIcon(
              Icons.graphic_eq_rounded,
              size: 36,
              color: AppColors.electricBlue,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            hint,
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

// ── 演示数据 ─────────────────────────────────────────────────────
const _recommendedPosts = <HomePost>[
  HomePost(
    id: 'p1',
    coverUrl:
        'https://images.unsplash.com/photo-1517849845537-4d257902454a?w=900',
    tags: ['搞笑', '热门'],
    authorHandle: '@MemeKing',
    authorAvatar:
        'https://api.dicebear.com/7.x/avataaars/png?seed=MemeKing&size=150',
    timestampLabel: '2小时前',
    likes: 12000,
    comments: 342,
    caption: '当你在周一早上试图唤醒自己…… 🐶☕️',
    audioTitle: '搞笑配乐 - 周一综合症',
    audioSubtitle: '原声 · MemeKing',
    audioTag: 'sync',
  ),
  HomePost(
    id: 'p2',
    coverUrl:
        'https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=900',
    tags: ['赛博朋克'],
    authorHandle: '@VisualArtist',
    authorAvatar:
        'https://api.dicebear.com/7.x/avataaars/png?seed=VisualArtist&size=150',
    timestampLabel: '5小时前',
    likes: 8500,
    comments: 128,
    caption: '尝试了新的音视合成工具，这低音简直绝了 🎧✨',
    audioTitle: 'Cyber Bass Drop v2',
    audioSubtitle: '混音 · @VisualArtist',
    audioTag: 'sync',
    playing: true,
  ),
  HomePost(
    id: 'p3',
    coverUrl:
        'https://images.unsplash.com/photo-1483030865878-bb16be8f8640?w=900',
    tags: ['搞笑', '原创'],
    authorHandle: '@DailyVibes',
    authorAvatar:
        'https://api.dicebear.com/7.x/avataaars/png?seed=DailyVibes&size=150',
    timestampLabel: '昨天',
    likes: 5600,
    comments: 89,
    caption: '路过街角的猫，被当场抓包 😼',
    audioTitle: 'Lofi Cat - 慵懒午后',
    audioSubtitle: '原声 · @DailyVibes',
    audioTag: 'sync',
  ),
  HomePost(
    id: 'p4',
    coverUrl:
        'https://images.unsplash.com/photo-1493612276216-ee3925520721?w=900',
    tags: ['热门', '生活'],
    authorHandle: '@SlowLife',
    authorAvatar:
        'https://api.dicebear.com/7.x/avataaars/png?seed=SlowLife&size=150',
    timestampLabel: '2天前',
    likes: 23000,
    comments: 1024,
    caption: '日落、咖啡、加一点点爵士乐。一天的完美收尾。🌅☕',
    audioTitle: 'Sunset Jazz - Live Mix',
    audioSubtitle: '原声 · @SlowLife',
    audioTag: 'sync',
  ),
];

const _followedPosts = <HomePost>[];
