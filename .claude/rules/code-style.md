# Dart 代码风格

## 工具

- `dart format`（项目强制）
- `dart fix`（自动修可修问题）
- `dart analyze`（静态检查）
- `flutter_lints`（lint 规则）

## 文件结构

```dart
// 1. 版权 / 文件头（项目自定）
// 2. dartdoc 注释（仅库入口）
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:spring_slumber_app/src/...';
import 'models/foo.dart';

part 'foo.g.dart';
```

- `import` 顺序：dart → package → 项目相对 → part
- 各组之间空行
- `part` 放最后

## 命名（重申）

| 元素 | 风格 |
|------|------|
| 类 / 枚举 / typedef / 扩展 | PascalCase |
| 私有类 | `_PascalCase` |
| 文件 | `snake_case.dart` |
| 私有文件 | `_snake_case.dart` |
| 库 / 目录 | `snake_case` |
| 局部 / 成员 / 函数 | `camelCase` |
| 静态 const | `camelCase` |
| 枚举值 | `lowerCamelCase` |
| 命名参数 | `lowerCamelCase` |
- 缩写 ≥ 2 字母当作单词：`httpClient` 而非 `HTTPClient`
- 类型参数：`T`, `K`, `V` 单字母；或 `TKey`, `TValue` 描述性

## 注释

```dart
/// 简明摘要，单句以句号结束。
///
/// 详细段落，与首句空行隔开，方便 dartdoc 工具拆出摘要。
///
/// 示例:
/// ```dart
/// final foo = compute(); // 1
/// print(foo);           // 2
/// ```
class Foo { ... }
```

- 公共 API 一律 `///`
- 私有 API `//` 简短说明
- **不写行尾注释**
- **不写显而易见的注释**
- 解释**为什么**（why），不是**做什么**（what）
- 复杂算法 / 性能 trick 写 why
- TODO: `// TODO(username): description`

## 注释的反面

```dart
// ❌ 行尾注释
final count = items.length; // 计数

// ❌ 显而易见的注释
i++; // i 加 1

// ❌ 重复代码语义
// 调用 fetchData
fetchData();

// ❌ 没有 why 的 why
// 优化性能
for (var i = 0; i < n; i++) { ... }
```

## 文档符号

- 用反引号包代码：`build()`、`T`、`List<int>`
- 不使用 HTML 标签
- 不滥用 markdown

## 错误处理注释

```dart
/// 抛出 [AppException]；调用方应 catch 并转换 UI 提示。
```

## 函数风格

### 简单 → 箭头
```dart
int square(int x) => x * x;
```

### 复杂 → 块
```dart
List<Post> filterPosts(List<Post> posts, String keyword) {
  if (keyword.isEmpty) return posts;
  final lower = keyword.toLowerCase();
  return posts.where((p) => p.title.toLowerCase().contains(lower)).toList();
}
```

## 表达式优先

```dart
// ✅ 表达式
final label = switch (status) {
  Status.loading => '加载中',
  Status.success => '成功',
  Status.error => '失败',
};

// ❌ if-else
String label;
if (status == Status.loading) {
  label = '加载中';
} else if (status == Status.success) {
  label = '成功';
} else {
  label = '失败';
}
```

## 控制流

- **Early return** 优于嵌套 if
- 嵌套 if ≤ 2 层
- 循环不超过 3 层嵌套

```dart
// ✅ Early return
Post? findPost(List<Post> posts, String id) {
  if (id.isEmpty) return null;
  if (posts.isEmpty) return null;
  return posts.firstWhere(
    (p) => p.id == id,
    orElse: () => null,
  );
}

// ❌ 嵌套
Post? findPost(List<Post> posts, String id) {
  if (id.isNotEmpty) {
    if (posts.isNotEmpty) {
      return posts.firstWhere(...);
    } else {
      return null;
    }
  } else {
    return null;
  }
}
```

## 字符串

- 单引号（`flutter_lints` 默认）
- 多行用三引号
- 拼接用插值（`$var` 或 `${expr}`）

```dart
final greeting = 'Hello, $name!';
final msg = 'Error: ${error.message}';
```

## Collections

- 字面量尽量 const
- 长集合分行写
- 推导式 / where / map 优于 for 循环

```dart
final active = users
    .where((u) => u.isActive)
    .map((u) => u.name)
    .toList();
```

## 必须避免（汇总）

- ❌ 超过 80 字符
- ❌ 隐式类型（`final x = 5;` → `final int x = 5;`）
- ❌ 过度嵌套
- ❌ 任何 `print` / `debugPrint`（业务代码用 `AppLogger`）
- ❌ `dynamic`（用 `Object?` 或具体类型）
- ❌ 硬编码字符串 / 数字（用常量或配置）
- ❌ 行尾注释
- ❌ 注释解释 what 而非 why
- ❌ 忽略 `dart format` 的差异
- ❌ 修改生成的 `.g.dart` 文件

## EditorConfig

项目根 `.editorconfig`：

```ini
[*.dart]
indent_style = space
indent_size = 2
end_of_line = lf
charset = utf-8
trim_trailing_whitespace = true
insert_final_newline = true
max_line_length = 80
```

## Git

- 单次 commit 单一目的
- commit message 格式：

  ```
  <type>(<scope>): <subject>
  
  <body>
  
  <footer>
  ```

- type: `feat`, `fix`, `refactor`, `test`, `docs`, `style`, `chore`
- 例：`feat(auth): add biometric login`
- 中文项目可中英混用，但 type 保持英文
