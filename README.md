# My Organizing App

鸿蒙收纳应用 MVP 工程骨架。

## 开发模式

- Codex + Trae：负责需求拆解、项目结构、ArkTS 代码迭代和静态检查。
- DevEco Studio：负责真实编译、预览、模拟器/真机/云测试、签名和上架包构建。

## 当前状态

- 已创建 Stage 模型 ArkTS 单模块骨架。
- 已搭建首页、入库、物品列表、详情、空间、空间维护、提醒、展柜、设置等首批页面。
- 当前数据层为内存 mock，后续迁移到 ArkData/关系型数据库。

## DevEco 打开方式

用 DevEco Studio 打开当前目录：

```text
D:\DevEcoProjects\My_Organizing_App
```

如果 SDK 或 hvigor 版本提示不匹配，以 DevEco 自动修复建议为准，再把修改同步回仓库。
