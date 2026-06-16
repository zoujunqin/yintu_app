import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 把任意 Riverpod 状态变化桥接为 [Listenable]，喂给 GoRouter 的
/// `refreshListenable`，实现**状态驱动的路由刷新**（典型场景：登录态
/// 变化时自动重新执行 `redirect`）。
///
/// 用法：
/// ```dart
/// final routerRefresh = GoRouterRefreshStream(
///   ref.watch(authNotifierProvider),
/// );
/// final router = GoRouter(
///   refreshListenable: routerRefresh,
///   redirect: (context, state) => _guard(ref, state),
/// );
/// ```
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<Object?> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<Object?> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

/// 把任意 Provider 的 ref.listen 桥接为 [Listenable]。
///
/// 适配 `Ref.listen(...)` 的场景（无法直接传 [Stream]）。
/// 用法：
/// ```dart
/// final refresh = GoRouterRefreshListener(
///   ref: ref,
///   onChange: (ref) => ref.listen(authNotifierProvider, (_, _) {}),
/// );
/// ```
class GoRouterRefreshListener extends ChangeNotifier {
  GoRouterRefreshListener({
    required Ref ref,
    required void Function(Ref) onChange,
  }) {
    onChange(ref);
    _ref = ref;
  }

  late final Ref _ref;

  @override
  void dispose() {
    _ref.invalidateSelf();
    super.dispose();
  }
}
