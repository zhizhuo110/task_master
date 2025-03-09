<!--
 * @Author: zhizhuo110
 * @Date: 2025-03-09 12:11:20
 * @LastEditors: zhizhuo110
 * @LastEditTime: 2025-03-09 19:43:54
 * @FilePath: /time_tracker/README.md
-->
# Flutter 时间管理应用

一个简洁优雅的时间管理应用，帮助您更好地规划和追踪任务。使用 Flutter 开发，支持中英文，具有现代化的 UI 设计。

## 📱 功能特性

- 📝 任务管理
  - 添加、编辑、删除任务
  - 设置任务截止日期
  - 任务完成状态追踪
  - 任务描述支持
  
- 📊 数据统计
  - 每周任务完成情况图表
  - 已完成/待完成任务统计
  - 直观的数据可视化

- 🌐 国际化
  - 支持中文和英文
  - 易于扩展其他语言

- 🎨 主题
  - 支持亮色/暗色主题
  - 现代化 Material Design 3
  - 优雅的动画效果

## 🚀 快速开始

### 前置要求

- Flutter 3.0.0 或更高版本
- Dart 3.0.0 或更高版本

### 安装步骤

1. 克隆项目
```bash
git clone https://github.com/your-username/time_tracker.git
cd time_tracker
```

2. 安装依赖
```bash
flutter pub get
```

3. 生成国际化文件
```bash
flutter gen-l10n
```

4. 运行应用
```bash
flutter run
```

> **注意**: 步骤 3 是必需的，因为国际化相关的代码文件需要在本地生成。这些生成的文件位于 `lib/generated` 目录下，它们不包含在版本控制中。

## 🛠️ 技术栈

- **状态管理**: Provider
- **数据持久化**: Hive
- **图表**: fl_chart
- **国际化**: Flutter Intl
- **UI组件**: Material Design 3
- **动画**: Flutter Animations

## 📦 项目结构

```
lib/
├── l10n/               # 国际化资源
├── models/             # 数据模型
├── pages/             # 页面
├── providers/         # 状态管理
├── theme/            # 主题配置
├── widgets/          # 可重用组件
└── main.dart         # 应用入口
```

## 🤝 贡献指南

欢迎提交 Pull Request 或创建 Issue！

1. Fork 项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开 Pull Request

## 📄 开源协议

本项目采用 MIT 协议 - 详见 [LICENSE](LICENSE) 文件

## 💖 支持项目

如果这个项目对您有帮助，欢迎：

1. ⭐ 给项目点个星
2. 🔄 分享给更多人




## 📱 应用截图

| 主页 | 统计页面 | 暗色模式 |
|:---:|:---:|:---:|
| ![主页](assets/images/screenshot_home.png) | ![统计](assets/images/screenshot_stats.png) | ![暗色](assets/images/screenshot_dark.png) |

## 🔄 更新日志

### [1.0.0] - 2024-03-09
- 初始版本发布
- 基础任务管理功能
- 数据统计和可视化
- 中英文支持
- 亮暗主题支持

## 👥 贡献者

感谢所有为这个项目做出贡献的开发者！

## 📞 联系方式

如有任何问题或建议，欢迎联系：

- 邮箱：your.email@example.com
- GitHub: [@your-username](https://github.com/your-username)

---

如果您觉得这个项目有帮助，请给个 ⭐️ 鼓励一下！ 