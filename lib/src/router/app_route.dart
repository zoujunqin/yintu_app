import 'package:spring_slumber_app/src/const/shell_router_enum.dart';

/// 路由路径 / 名称集中枚举。
///
/// 规则：调用方一律用 `context.goRoute(AppRoute.xxx)` 或
/// `context.go(AppRoute.xxx.path)`，**禁止散落字符串**。
///
/// 命名路由名（[routeName]）的来源：
/// - Shell tab 路由 → [ShellRouterEnum.name]（单一源，方便跟 shell scaffold 互通）
/// - 其它路由 → Dart 内置的 enum `name` getter
enum AppRoute {
  // ── 鉴权 / 启动流 ───────────────────────────────────────
  login('/login'),
  bindPhone('/bind-phone'),

  // ── 主 tab（4 个 + 中央 + 按钮） ───────────────────────
  home('/'),
  follow('/follow'),
  message('/message'),
  userCenter('/me'),

  // ── 一级路由 ───────────────────────────────────────────
  search('/search'),
  settings('/settings'),

  // ── 二级 / 详情路由 ─────────────────────────────────────
  userInfo('/user-info'),
  chat('/chat'),

  // ── 嵌套子路由（settings） ──────────────────────────────
  settingsAccount('/settings/account'),
  settingsNotifications('/settings/notifications'),
  settingsPrivacy('/settings/privacy'),
  settingsAbout('/settings/about');

  const AppRoute(this.path);

  /// URL 路径（带前导 `/`）。
  final String path;

  /// 命名路由名（供 `context.goNamed(...)` 使用）。
  ///
  /// Shell tab 路由复用 [ShellRouterEnum] 的 `name`，与 shell scaffold
  /// 保持单一源；其它路由回退到 enum 内置的 [name]。
  String get routeName => switch (this) {
    home => ShellRouterEnum.home.name,
    follow => ShellRouterEnum.follow.name,
    message => ShellRouterEnum.message.name,
    userCenter => ShellRouterEnum.me.name,
    _ => name,
  };

  /// 是否需要登录才能访问（用于 `redirect`）。
  bool get requiresAuth => this != login && this != bindPhone;

  /// 是否是底部 tab 目的地。
  bool get isShellTab => switch (this) {
    home || follow || message || userCenter => true,
    _ => false,
  };

  /// 在 shell 内的索引（用于 `StatefulShellBranch` 排序与 `IndexedStack`）。
  /// 返回 -1 表示非 shell 路由。
  int get shellIndex => switch (this) {
    home => 0,
    follow => 1,
    message => 2,
    userCenter => 3,
    _ => -1,
  };
}
