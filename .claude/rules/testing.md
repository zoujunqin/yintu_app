# 测试规范

## 概览

- 测试用 `package:test` / `package:flutter_test`
- 业务逻辑：**单元测试**（必须）
- UI 组件：**Widget 测试**（关键交互）
- 端到端：**Integration 测试**（按需）
- Mock：**优先 fake，慎用 mock**（用 `mocktail`）
- 断言：**`package:checks` > `package:test` 默认 matcher**

## 工具与版本

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  integration_test:
    sdk: flutter
  mocktail: ^1.0.5
  checks: ^0.0.0  # 最新版
```

## 文件结构

```
test/
├── unit/
│   ├── core/network/             # Dio 拦截器单测
│   └── features/<feature>/
│       └── application/          # Notifier 单测
├── widget/
│   └── features/<feature>/
│       └── presentation/         # Widget 测试
├── helper/
│   ├── test_doubles.dart         # 共享的 fake
│   └── pump_helpers.dart         # 共享的 pumpApp
└── integration/
    └── app_flows_test.dart       # 端到端
```

被测文件：`lib/src/features/<feature>/application/<x>_notifier.dart` → 测试文件：`test/unit/features/<feature>/application/<x>_notifier_test.dart`

## 单元测试

### Notifier 测试

```dart
import 'package:checks/checks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spring_slumber_app/src/features/auth/application/auth_notifier.dart';
import 'package:spring_slumber_app/src/features/auth/data/auth_repository.dart';
import 'package:spring_slumber_app/src/core/error/app_exception.dart';

class _FakeAuthRepository implements AuthRepository {
  String? _tokenToReturn;
  AppException? _errorToThrow;
  int callCount = 0;

  @override
  Future<String?> login(String email, String password) async {
    callCount++;
    if (_errorToThrow != null) throw _errorToThrow!;
    return _tokenToReturn;
  }
}

void main() {
  late ProviderContainer container;
  late _FakeAuthRepository fakeRepo;

  setUp(() {
    fakeRepo = _FakeAuthRepository();
    container = ProviderContainer(overrides: [
      authRepositoryProvider.overrideWithValue(fakeRepo),
    ]);
  });

  tearDown(() => container.dispose());

  test('login success transitions to authenticated', () async {
    fakeRepo._tokenToReturn = 'token-123';
    final notifier = container.read(authNotifierProvider.notifier);
    
    await notifier.login('a@b.com', 'pw');
    
    check(container.read(authNotifierProvider)).isA<AuthAuthenticated>()
        .has((s) => s.token, 'token').equals('token-123');
    check(fakeRepo.callCount).equals(1);
  });

  test('login failure transitions to error', () async {
    fakeRepo._errorToThrow = const NetworkException('offline');
    final notifier = container.read(authNotifierProvider.notifier);
    
    await notifier.login('a@b.com', 'pw');
    
    check(container.read(authNotifierProvider)).isA<AuthError>()
        .has((s) => s.message, 'message').equals('offline');
  });
}
```

### Dio 拦截器单测

```dart
test('AuthInterceptor adds Bearer token', () async {
  final container = ProviderContainer(overrides: [
    authProvider.overrideWith((ref) => FakeAuth(token: 'tk')),
  ]);
  final interceptor = AuthInterceptor(container.read(authProvider));
  
  final options = RequestOptions(path: '/x');
  final handler = _CapturingHandler();
  interceptor.onRequest(options, handler);
  
  check(options.headers['Authorization']).equals('Bearer tk');
});
```

## Widget 测试

```dart
testWidgets('PostCard shows title and likes', (tester) async {
  final post = Post(id: '1', title: 'Hello', likes: 5);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: PostCard(post: post)),
    ),
  );

  expect(find.text('Hello'), findsOneWidget);
  expect(find.text('5'), findsOneWidget);
});

testWidgets('tap on card invokes callback', (tester) async {
  var tapped = 0;
  final post = Post(id: '1', title: 'Hello', likes: 5);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: PostCard(post: post, onTap: () => tapped++),
      ),
    ),
  );

  await tester.tap(find.byType(PostCard));
  await tester.pump();

  expect(tapped, 1);
});
```

### 异步 Widget（Riverpod）

```dart
testWidgets('shows loading then data', (tester) async {
  final container = ProviderContainer(overrides: [
    postListProvider.overrideWith((ref) async {
      await Future.delayed(const Duration(milliseconds: 100));
      return [Post(id: '1', title: 'A', likes: 1)];
    }),
  ]);
  
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(home: PostListPage()),
    ),
  );
  await tester.pump();              // start loading
  expect(find.byType(CircularProgressIndicator), findsOneWidget);
  
  await tester.pumpAndSettle();    // complete future
  expect(find.text('A'), findsOneWidget);
});
```

## Fake vs Mock

- **优先 fake**（实现接口的简单类，比 mock 更易维护）
- 用 `mocktail` 仅在以下情况：
  - 验证方法是否被调用
  - 验证调用次数 / 参数
  - 抛特定异常路径

```dart
// Fake 优先
class FakeAuthRepository implements AuthRepository { ... }

// 偶尔 mocktail
class _MockStorage extends Mock implements SecureStorage {}
```

## 集成测试

```dart
// integration_test/app_flow_test.dart
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('login flow → home', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(LoginPage), findsOneWidget);
    
    await tester.enterText(find.byKey(const Key('email-field')), 'a@b.com');
    await tester.enterText(find.byKey(const Key('pw-field')), 'pw');
    await tester.tap(find.byKey(const Key('login-btn')));
    await tester.pumpAndSettle();
    
    expect(find.byType(HomePage), findsOneWidget);
  });
}
```

## Arrange-Act-Assert

```dart
test('xxx', () {
  // Arrange
  final notifier = ...;
  
  // Act
  notifier.doSomething();
  
  // Assert
  expect(...);
});
```

## 覆盖率

- 目标：**业务关键路径 ≥ 80%**
- CI 跑 `flutter test --coverage`
- 重点覆盖：
  - State 转换的每条分支（success / loading / error）
  - 关键业务规则
  - 错误处理路径
- 不强求覆盖：
  - 纯 UI 组件的样式断言
  - Trivial getter / setter

## 必须避免

- ❌ `testWidgets` 里 `await Future.delayed(...)`（用 `tester.pumpAndSettle()` 或 `tester.pump(Duration)`）
- ❌ Widget 测试里调真实 Dio（用 `overrideWith` 注入 fake）
- ❌ 测私有方法（通过公开 API 间接测）
- ❌ 测实现细节（耦合到具体 Notifier 类内部）
- ❌ 忽略 tearDown 释放资源
- ❌ 在测试里 `print`（用 `debugPrint` 或 `tester.takeException`）
