---
name: flutter-localize
description: 加 / 改 ARB 文案，跑 gen-l10n，生成 Dart 本地化代码
---

# flutter-localize

## 适用场景

- 新页面 / 新组件需要显示文案
- 修改现有文案
- 加新语言（暂只 zh + en）

## 输入

- 文案 key（英文 snake_case）
- 中文 / 英文文案
- 是否有占位符 / 复数 / 性别选择

## 标准流程

### 1. 改两个 ARB 文件

`lib/l10n/app_en.arb`：
```json
{
  "@@locale": "en",
  "postSaved": "Post saved successfully",
  "postSavedFailed": "Save failed: {error}",
  "@postSavedFailed": {
    "description": "Snackbar after save failure",
    "placeholders": {
      "error": { "type": "String" }
    }
  },
  "commentCount": "{count, plural, =0{No comments} =1{1 comment} other{{count} comments}}",
  "@commentCount": {
    "placeholders": {
      "count": { "type": "int" }
    }
  }
}
```

`lib/l10n/app_zh.arb`：
```json
{
  "@@locale": "zh",
  "postSaved": "发布成功",
  "postSavedFailed": "保存失败：{error}",
  "commentCount": "{count, plural, other{评论 {count}}}"
}
```

**注意**：两个 ARB 的 key 集合必须**完全一致**（value 可以不同）。

### 2. 跑生成

```bash
flutter gen-l10n
```

产物：
- `lib/src/shared/l10n/app_localizations.dart`（`AppLocalizations` 抽象类）
- `lib/src/shared/l10n/app_localizations_en.dart`（英文实现）
- `lib/src/shared/l10n/app_localizations_zh.dart`（中文实现）

**注意**：上面 `app_localizations.dart` 是生成的，**不要手改**。

### 3. 在代码里用

```dart
import 'package:spring_slumber_app/src/shared/l10n/app_localizations.dart';

final t = AppLocalizations.of(context);
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(t.postSaved)),
);
```

### 4. 占位符用法

```dart
// ARB: "postSavedFailed": "Save failed: {error}"
t.postSavedFailed(e.message)  // "Save failed: timeout"

// ARB: "commentCount": "{count, plural, ...}"
t.commentCount(5)  // "5 评论" / "5 comments"
```

### 5. 复数 / 性别选择

占位符 `format` 类型：
- `int`（默认 10 进制）
- `compact`（1.2k / 1.5M）
- `currency`
- `percent`
- `date` / `time`

```json
"followerCount": "{count, plural, =0{No followers} =1{1 follower} other{{count} followers}}",
"@followerCount": {
  "placeholders": {
    "count": { "type": "int", "format": "compact" }
  }
}
```

## ARB 元数据

每个 key 都应写 `@key` 描述（dartdoc 用）：

```json
"searchHint": "Search",
"@searchHint": {
  "description": "Hint text shown in the search bar"
}
```

## 必须避免

- ❌ 漏改其中一个 ARB（**两个文件必须同步**）
- ❌ 中文 / 英文用同一个 ARB（必须 `@@locale` 区分）
- ❌ ARB 里写代码片段 / URL / 动态数据
- ❌ 用拼音做 key
- ❌ key 用 camelCase / PascalCase
- ❌ 数字 / 日期 / 货币格式写在 ARB 里（用 `intl` 包运行时格式化）
- ❌ 手改生成的 `app_localizations.dart` / `app_localizations_en.dart` / `app_localizations_zh.dart`
- ❌ 漏跑 `flutter gen-l10n`

## 校验工具

CI 阶段：
```yaml
- name: 校验 ARB 一致性
  run: |
    # 提取 key 集合，diff
    en_keys=$(jq -r 'keys[] | select(.|startswith("@")|not)' lib/l10n/app_en.arb | sort)
    zh_keys=$(jq -r 'keys[] | select(.|startswith("@")|not)' lib/l10n/app_zh.arb | sort)
    diff <(echo "$en_keys") <(echo "$zh_keys") || (echo "❌ ARB key 不一致" && exit 1)

- name: 校验 gen-l10n 无 diff
  run: |
    flutter gen-l10n
    git diff --exit-code lib/src/shared/l10n/
```

## 测试

```dart
testWidgets('zh 显示中文', (tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [localeProvider.overrideWith((_) => const Locale('zh'))],
      child: const MyApp(),
    ),
  );
  expect(find.text('搜索'), findsOneWidget);
});
```

## 切换语言

```dart
@riverpod
class LocaleNotifier extends _$LocaleNotifier {
  @override
  Locale build() => const Locale('zh');

  Future<void> setLocale(Locale locale) async {
    state = locale;
    await ref.read(secureStorageProvider).write('locale', locale.toString());
  }
}

// MaterialApp
MaterialApp.router(
  locale: ref.watch(localeNotifierProvider),
  // 跟随系统：locale: null，
  // 用户偏好：locale: ref.watch(localeNotifierProvider)，
  // 默认中文：locale: const Locale('zh')
)
```

## 一句话总结

> 改两个 ARB → 跑 `flutter gen-l10n` → 代码用 `t.xxx`。
> 不要在 ARB 里放数字 / 日期格式（用 `intl`），不要漏文件，不要手改生成代码。
