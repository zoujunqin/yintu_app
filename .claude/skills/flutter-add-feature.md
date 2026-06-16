---
name: flutter-add-feature
description: 完整新增一个 feature 模块（presentation + application + data + tests）
---

# flutter-add-feature

## 适用场景

- 用户说"加一个 XXX 模块"、"做一个完整的 XXX 功能"、"从零做一个 XXX feature"
- 需要一个独立的业务模块（带状态管理、网络层、UI 页面、测试）

## 输入参数

用户需要提供（或从对话中提取）：
- feature 名（如 `order`, `wallet`, `chat`）
- 主要业务对象（如 `Order`, `Wallet`）
- 主要交互流程
- API 端点（如有）

## 标准目录结构

```
lib/src/features/<feature>/
├── application/                    # 状态管理（Riverpod）
│   ├── <entity>_notifier.dart     # @riverpod class
│   ├── <entity>_state.dart        # sealed state
│   └── providers.dart             # 跨 controller 的派生 provider
├── domain/                         # 业务模型 + repository 接口
│   ├── models/
│   │   └── <entity>.dart
│   └── repositories/
│       └── <entity>_repository.dart
├── data/                           # repository 实现 + DTO
│   ├── dto/
│   │   └── <entity>_dto.dart      # @JsonSerializable
│   └── repositories/
│       └── <entity>_repository_impl.dart
└── presentation/                   # UI
    ├── <feature>_page.dart        # Page + PageBody
    └── widgets/
        └── <entity>_card.dart
```

```
test/
├── unit/features/<feature>/
│   └── application/
│       └── <entity>_notifier_test.dart
└── widget/features/<feature>/
    └── presentation/
        └── <entity>_card_test.dart
```

## 执行步骤

### 1. Domain 层（业务模型 + Repository 接口）

```dart
// domain/models/<entity>.dart
@immutable
class Order {
  const Order({
    required this.id,
    required this.amount,
    required this.status,
  });
  final String id;
  final int amount;
  final OrderStatus status;
}

// domain/repositories/order_repository.dart
abstract class OrderRepository {
  Future<List<Order>> list();
  Future<Order> byId(String id);
  Future<Order> create(OrderDraft draft);
}
```

### 2. Data 层（DTO + Repository 实现）

```dart
// data/dto/order_dto.dart
@JsonSerializable(fieldRename: FieldRename.snake)
class OrderDto {
  final String id;
  final int amount;
  final String status;
  OrderDto({required this.id, required this.amount, required this.status});
  factory OrderDto.fromJson(Map<String, dynamic> j) => _$OrderDtoFromJson(j);
  Map<String, dynamic> toJson() => _$OrderDtoToJson(this);
  Order toDomain() => Order(id: id, amount: amount, status: OrderStatusX.fromString(status));
}

// data/repositories/order_repository_impl.dart
class OrderRepositoryImpl implements OrderRepository {
  OrderRepositoryImpl(this._dio);
  final Dio _dio;

  @override
  Future<List<Order>> list() async {
    final res = await _dio.get<Map<String, dynamic>>('/orders');
    final list = res.data!['items'] as List;
    return list.map((e) => OrderDto.fromJson(e as Map<String, dynamic>).toDomain()).toList();
  }
  // ... 其他方法
}

// 别忘了：在 core/network/dio_provider.dart 旁加一个 repository provider
@riverpod
OrderRepository orderRepository(Ref ref) =>
    OrderRepositoryImpl(ref.read(dioProvider));
```

跑 `dart run build_runner build --delete-conflicting-outputs`。

### 3. Application 层（State + Notifier）

```dart
// application/order_state.dart
@immutable
sealed class OrderListState {
  const OrderListState();
  const factory OrderListState.initial() = OrderListInitial;
  const factory OrderListState.loading() = OrderListLoading;
  const factory OrderListState.loaded(List<Order> orders) = OrderListLoaded;
  const factory OrderListState.error(AppException e) = OrderListError;
}

// application/order_notifier.dart
@riverpod
class OrderListNotifier extends _$OrderListNotifier {
  @override
  OrderListState build() => const OrderListState.initial();

  Future<void> load() async {
    state = const OrderListState.loading();
    try {
      final list = await ref.read(orderRepositoryProvider).list();
      state = OrderListState.loaded(list);
    } on AppException catch (e) {
      state = OrderListState.error(e);
    }
  }
}
```

跑 `dart run build_runner build --delete-conflicting-outputs`。

### 4. Presentation 层（Page + Body）

```dart
// presentation/order_page.dart
class OrderPageBody extends ConsumerWidget {
  const OrderPageBody({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(orderListNotifierProvider);
    return AdaptiveScaffold(
      appBar: AdaptiveAppBar(title: Text(t.orders)),
      body: switch (state) {
        OrderListInitial() => const _InitialView(),
        OrderListLoading() => const Center(child: AdaptiveIndicator()),
        OrderListLoaded(:final orders) => _OrderList(orders: orders),
        OrderListError(:final error) => _ErrorView(error: error, onRetry: () {
          ref.read(orderListNotifierProvider.notifier).load();
        }),
      },
    );
  }
}

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});
  @override
  Widget build(BuildContext context) => AdaptiveScaffold(
    body: const OrderPageBody(),
    bottomNavigationBar: MainBottomNav(/* 视情况 */),
  );
}
```

### 5. l10n

在 `lib/l10n/app_en.arb` 和 `app_zh.arb` 加文案 key，跑 `flutter gen-l10n`。

### 6. 路由

在 `router.dart` 加 `AppRoute.order` 和 `GoRoute`。

### 7. 测试

**必须**写：
- Notifier 单测（state 转换的 success / loading / error 三个分支）
- 关键 Widget 测试（卡片、列表项）

```dart
test('load success transitions to loaded', () async {
  final container = ProviderContainer(overrides: [
    orderRepositoryProvider.overrideWith(FakeOrderRepository(items: [mock])),
  ]);
  await container.read(orderListNotifierProvider.notifier).load();
  expect(container.read(orderListNotifierProvider), isA<OrderListLoaded>());
});
```

## 自检清单

- [ ] 目录结构 4 层齐备（application / domain / data / presentation）
- [ ] Repository 接口在 domain，实现在 data
- [ ] DTO 用 `@JsonSerializable(fieldRename: FieldRename.snake)`
- [ ] Notifier 用 `@riverpod` + `sealed class` state
- [ ] 异步包 `try/catch AppException`
- [ ] 路由在 `router.dart` 注册
- [ ] 文案走 `t.xxx`
- [ ] UI 全用 `Adaptive*`
- [ ] 关键路径有单测
- [ ] `flutter analyze` 0 issues
- [ ] `flutter test` 通过
- [ ] `dart run build_runner build` 0 错误

## 反模式

- ❌ Domain 层 import data 层（依赖倒置）
- ❌ Notifier 直接 catch `DioException`（应 catch `AppException`）
- ❌ Widget 直接 `Dio().get(...)`（用 Provider 注入）
- ❌ Repository 在多个文件实现（应一个文件一个实现类）
- ❌ 业务代码用 `print`
- ❌ 任何 `dynamic`
- ❌ 状态用 `StateProvider`（用 Notifier）
