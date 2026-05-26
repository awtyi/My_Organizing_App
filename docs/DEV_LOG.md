# 开发记录

## 2026-05-26 - 入库名称校验与真实保存跳转（P0）

### 功能概述
完成入库表单的名称必填校验、保存失败提示和真实物品写入。保存成功后会进入新建物品详情页，供 DevEco 中继续验证主流程。

### 技术选型与依赖
- `ItemRepository.createItem`：写入本地 Repository，并在数据库可用时落到 `relationalStore`。
- `UIContext.getPromptAction().showToast`：展示保存成功、失败和名称为空的轻提示。
- `UIContext.getRouter().replaceUrl`：保存成功后跳转到详情页。

### 实现步骤
- 在入库页新增 `errorText` 和 `isSaving` 状态，处理校验错误和保存中按钮态。
- 名称为空时阻止保存，显示行内错误和 toast。
- 组装新的 `Item` 对象，写入默认分类、位置、数量、标签、提醒日期和时间戳。
- 调用 `ItemRepository.createItem` 保存，成功后携带新 id 跳转到 `ItemDetailPage`。
- 保存失败时恢复按钮状态，并展示失败提示。

### 测试验证点
- 命令行构建已通过：`assembleApp --no-daemon --no-parallel --stacktrace`。
- DevEco 手动测试建议：
  - 进入“入库”，不填写名称直接保存，应出现“名称不能为空/请先填写物品名称”提示。
  - 填写名称和备注后保存，应跳转到详情页。
  - 详情页名称、数量、标签、备注、位置应与新建数据一致。
  - 返回物品列表后，新建物品应在 Repository 数据中可见。

### 变更文件清单
- `entry/src/main/ets/features/item/ItemCreateView.ets`
- `docs/TODO.md`
- `docs/DEV_LOG.md`

### 已知限制 / 待优化
- 位置、类别、数量、标签和提醒仍使用默认值，后续由 P0-08/P0-09 继续补齐可编辑流程。
- 详情页仍使用全局 `router.getParams`，后续路由 API 统一改造时替换为 `UIContext` 入口。
- 数据库/Repository 层仍有 ArkTS “Function may throw exceptions” warning，后续集中补异常处理。

---

## 2026-05-26 - DevEco/Hvigor 构建链路验证（工程环境）

### 功能概述
验证本机 DevEco Studio 6.1 的命令行构建链路，确认当前工程可以通过 Hvigor 完成 `assembleApp`。同时确认 Trae 中新增的 CodeGenie MCP 暂未暴露到当前 Codex 会话。

### 技术选型与依赖
- DevEco Studio 6.1 自带 Hvigor、Node、JBR 和 HarmonyOS SDK。
- 使用项目内 `.sandbox-home/hvigor-user-home` 作为 `HVIGOR_USER_HOME`，避免构建缓存写入系统用户目录。
- 关键环境变量：
  - `OHOS_BASE_SDK_HOME=D:\DevEco Studio\sdk\default\openharmony`
  - `DEVECO_SDK_HOME=D:\DevEco Studio\sdk`
  - `JAVA_HOME=D:\DevEco Studio\jbr`

### 实现步骤
- 检查 MCP 工具和资源列表：当前会话未发现 CodeGenie 可调用工具。
- 定位 DevEco 安装路径、Hvigor wrapper、Node、SDK 和 Emulator 目录。
- 复用本机已有 pnpm wrapper 缓存到项目沙箱目录，绕过沙箱内网络下载限制。
- 修正 SDK 根路径：`DEVECO_SDK_HOME` 必须指向 `D:\DevEco Studio\sdk`，不是 `sdk\default`。
- 将 DevEco JBR 加入本次命令 PATH，解决打包阶段 `spawn java ENOENT`。

### 测试验证点
- `hvigorw tasks` 成功列出项目任务。
- `assembleApp --no-daemon --no-parallel --stacktrace` 构建成功。
- 输出 HAP：`entry/build/default/outputs/default/app/entry-default.hap`。
- 模拟器列表可读取，已发现 `Mate X7`、`MateBook Pro`、`MatePad Pro 13`、`Pura 90`，当时均未运行。

### 变更文件清单
- `docs/DEV_LOG.md`
- `docs/TODO.md`

### 已知限制 / 待优化
- 构建仍有 ArkTS warning：数据库和 Repository 调用可能抛异常，后续应补充错误处理。
- 多处 `router.pushUrl`、`router.back`、`router.getParams` 已废弃，后续路由改造时统一替换。
- 项目尚未配置 signingConfigs，构建时跳过签名。
- 启动模拟器属于 GUI 操作，需要单独授权或由用户在 DevEco 中执行。

---

## 2026-05-26 - 数据模型与本地持久化底座（P0）

### 功能概述
完成 MVP 第一轮数据底座：扩展物品字段，补充分类、照片、提醒、标签等实体，并将核心 mock 数据迁移到关系型本地数据库和轻量设置持久化。对应 TODO：P0-02、P0-03、P0-04、P0-05。

### 技术选型与依赖
- `@kit.ArkData` `relationalStore`：用于本地关系型数据表。
- `@kit.ArkData` `preferences`：用于轻量设置持久化。
- Stage 模型 `EntryAbility` 初始化数据层。

### 实现步骤
- 扩展 `Item` 字段：分类 ID、图片 URI、提醒/过期时间、最低库存、重要级别、扩展 JSON、创建/更新时间等。
- 新增 `Category`、`Photo`、`Reminder`、`Tag` 实体定义。
- 新增 `InitialData`，提供初始分类、标签、空间树和示例物品。
- 新增 `AppDatabase`，创建 `locations`、`categories`、`tags`、`items`、`photos`、`reminders` 表，并在空库时写入初始数据。
- 更新 `ItemRepository` 和 `LocationRepository`，支持从数据库加载、保存和删除，同时保留初始数据兜底。
- 新增 `SettingsRepository`，持久化首次启动、默认位置、同步开关。
- 在 `EntryAbility` 启动时初始化数据库、Repository 和设置。
- 首页最近物品改为从 `ItemRepository` 读取，并显示真实位置面包屑。

### 测试验证点
- 命令行构建已通过：`assembleApp` 成功生成 HAP。
- DevEco 手动测试建议：
  - 启动应用后首页能显示初始物品。
  - 空间页能显示初始空间树。
  - 最近物品的分类、名称、位置路径与初始数据一致。
  - 关闭并重新打开后，基础数据仍可读取。

### 变更文件清单
- `entry/src/main/ets/data/entities/Item.ets`
- `entry/src/main/ets/data/entities/Category.ets`
- `entry/src/main/ets/data/entities/Photo.ets`
- `entry/src/main/ets/data/entities/Reminder.ets`
- `entry/src/main/ets/data/entities/Tag.ets`
- `entry/src/main/ets/data/local/AppDatabase.ets`
- `entry/src/main/ets/data/seed/InitialData.ets`
- `entry/src/main/ets/data/repositories/ItemRepository.ets`
- `entry/src/main/ets/data/repositories/LocationRepository.ets`
- `entry/src/main/ets/data/repositories/SettingsRepository.ets`
- `entry/src/main/ets/entryability/EntryAbility.ets`
- `entry/src/main/ets/features/home/HomeView.ets`

### 已知限制 / 待优化
- 当前仍以初始数据和基础 Repository 为主，P0-06 之后的入库表单、真实保存跳转、筛选搜索等流程还未完成。
- `relationalStore` 相关调用需要补充更细的异常处理和错误提示。
- 还没有自动化测试用例，后续可为 Repository 和空间树计算补 Hypium/ArkTS 单元测试。

---
