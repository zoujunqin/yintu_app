# 项目 AI 规则

* **必须遵守**
* 只要是 ios ，android，鸿蒙 三个平台会有兼容性的问题，首先要做兼容性处理，兼容写法用 `adaptive-xxx`，放置在 `shared/adaptive/widgets` 文件夹下。
* 一定要支持多语言，默认是中文和英文，可以跟随系统。

## 技术栈

* Flutter 3.35 + Dart 3.8
* Riverpod 3.3（推荐 `@riverpod` 代码生成）
* GoRouter 17（`StatefulShellRoute.indexedStack` 处理多 tab）
* Dio 5.9（Interceptor + CancelToken）

## 命令

```bash
fvm flutter run            # FVM 运行
flutter run                # 不带 FVM
flutter test               # 测试
flutter analyze            # 静态分析
dart run build_runner build --delete-conflicting-outputs   # 代码生成
flutter gen-l10n           # 重新生成本地化
```

## 项目结构

```
lib/
├── main.dart                            # 入口：ProviderScope + SpringSlumberApp
└── src/
    ├── app/
    │   └── spring_slumber_app.dart      # MaterialApp.router + GoRouter 注入
    ├── router/                          # ⭐ 独立路由模块（GoRouter 17）
    │   ├── app_router.dart              # routerProvider + GoRouter 主配置
    │   ├── app_route.dart               # AppRoute 枚举（路径 / 名称 / 鉴权标志）
    │   ├── route_guards.dart            # redirect 鉴权重定向
    │   ├── router_refresh_notifier.dart # 状态驱动的 refreshListenable
    │   ├── router_observer.dart         # NavigatorObserver（埋点 / 历史）
    │   ├── router_transitions.dart      # 自定义页面转场（fade / slide）
    │   ├── main_shell_scaffold.dart     # 4 tab Shell 容器
    │   ├── route_error_page.dart        # 404 / 错误兜底页
    │   └── extensions/
    │       └── context_router_x.dart    # context.goRoute / pushRoute 类型化跳转
    ├── core/
    │   ├── config/app_config.dart       # App 配置
    │   ├── env/app_environment.dart     # 环境检测
    │   ├── error/app_exception.dart     # 业务异常
    │   ├── network/dio_provider.dart    # Dio 客户端
    │   ├── network/api_exception.dart   # API 异常映射
    │   ├── storage/local_storage.dart   # 持久化
    │   └── logger/app_logger.dart       # 结构化日志
    ├── features/
    │   └── <feature>/
    │       ├── application/             # controller + state（Riverpod）
    │       ├── domain/                  # 业务模型 + repository 接口
    │       ├── data/                    # repository 实现 + dto
    │       └── presentation/            # Widget + Page
    └── shared/
        ├── extensions/                 # BuildContext / String / DateTime 扩展
        ├── theme/                      # AppColors / AppTextStyles / AppTheme
        ├── adaptive/                   # 跨端自适应组件
        │   ├── adaptive_platform.dart  # 平台判断
        │   └── widgets/                # adaptive_button.dart 等
        ├── widgets/                    # 跨 feature 通用业务组件
        ├── l10n/                       # 本地化（gen_l10n）
        └── utils/                      # 纯函数工具
```

## 配套规则

| 主题 | 规则文件 | 必读场景 |
|------|---------|---------|
| Flutter / Dart 编码 | `.claude/rules/flutter-dev.md` | 写任何 Dart / Flutter 代码 |
| Riverpod 状态管理 | `.claude/rules/riverpod.md` | 写 controller / provider |
| GoRouter 路由 | `.claude/rules/go-router.md` | 改路由、加页面、深链 |
| Dio 网络层 | `.claude/rules/dio.md` | 写接口调用、拦截器、取消 |
| 跨平台适配 | `.claude/rules/cross-platform.md` | 涉及 UI / 设备能力 / 动效 |
| 国际化 | `.claude/rules/i18n.md` | 加文案、改语言 |
| 测试 | `.claude/rules/testing.md` | 写单测 / widget test |
| Dart 风格 | `.claude/rules/code-style.md` | 命名 / 格式 / 注释 |

## Skills

| Skill | 用途 |
|-------|------|
| `flutter-create-screen` | 新建页面（生成 Page + 路由 + Riverpod controller 骨架） |
| `flutter-add-feature` | 完整新增一个 feature 模块 |
| `flutter-debug-network` | 排查 Dio 请求 / 响应 / 拦截器 |
| `flutter-localize` | 加 ARB 文案并跑 `flutter gen-l10n` |

## 命名规则

1. 文件 / 文件夹：snake_case
2. 类 / Widget / 枚举：PascalCase
3. 变量 / 方法：camelCase
4. 全局常量：UPPER_SNAKE_CASE

## 组件规则

1. 点击组件：Material 页面用 `InkWell`，iOS 风格用 `GestureDetector`，统一封 `AdaptiveInkWell`
2. 长列表必须用 `ListView.builder`，禁止全量渲染
3. 页面代码过大必须拆分子组件，单个 `build()` 不超过 30 行
4. 底部导航用 `StatefulShellRoute.indexedStack` 保证各 Tab 独立页面栈

## 路由规则

1. 全部用 `go_router`，统一路由表，优先命名路由跳转
2. 页面传参走路由参数（`state.pathParameters` / `state.uri.queryParameters`），禁止全局变量
3. 登录、鉴权、404 统一用 `redirect` + `errorBuilder` 处理
4. 路由路径用 `AppRoute` 枚举集中定义

## 样式规范

1. 色值、字号、圆角、间距统一走 `AppColors` / `AppTextStyles`，禁止硬编码
2. 三端差异化适配，兼顾 iOS / Android / 鸿蒙体验
3. 网络图片统一封装：占位图、错误视图、缓存
4. 字体：`google_fonts`（Plus Jakarta Sans + Inter + JetBrains Mono）

## 编码要求

1. 提交前跑 `dart format` 格式化
2. 异步 / 网络代码必须 `try/catch` 捕获异常
3. 正式包移除调试日志，禁止提交密钥、临时文件
4. 状态区分局部状态 / 全局状态，**统一用 Riverpod** 不混用
5. 公共 API 写 `///` dartdoc；私有用 `//` 简短说明

## Git 提交规范

```
<type>(<scope>): <subject>

<body>

<footer>
```

- type: `feat` / `fix` / `refactor` / `test` / `docs` / `style` / `chore`
- 例：`feat(auth): add biometric login`

## 规则执行优先级

1. 用户在本次对话里的明确指示
2. `CLAUDE.md`（本文件）
3. `.claude/rules/*.md`（按主题）
4. `.claude/skills/*.md`（流程模板）
5. 一般 Flutter / Dart 最佳实践

## 黄金法则

- **简单优先**：能用 `Map` 解决的别用 class；能用 `record` 返回多值的别写 DTO
- **小而纯**：函数不超过 20 行；UI 拆成小 Widget 复用
- **const 优先**：所有 Widget / 容器都加 `const`，减少 rebuild
- **平台自适应**：永远走 `AdaptiveScaffold` / `AdaptiveInkWell` / `AdaptiveIcon`，别直接用原生
- **不可变**：Widget 保持不可变；State 类只持有可变状态
- **无平台后缀**：iOS 专属代码放 `ios/`，Dart 代码放 `lib/`，别写 `foo_ios.dart`
- **业务异常统一**：catch `AppException`，不直接 catch `DioException` / `Exception`
