-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: test_thrive
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `article`
--

DROP TABLE IF EXISTS `article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '文章ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '文章标题',
  `description` varchar(200) DEFAULT NULL COMMENT '文章介绍',
  `content` text NOT NULL COMMENT '文章主要内容',
  `cover` varchar(300) DEFAULT NULL COMMENT '文章封面',
  `view` int DEFAULT '0' COMMENT '文章浏览量',
  `comment` int DEFAULT '0' COMMENT '评论数量',
  `like_count` int NOT NULL DEFAULT '0' COMMENT '点赞数',
  `share_count` int NOT NULL DEFAULT '0' COMMENT '分享数',
  `is_top` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否置顶',
  `create_time` bigint DEFAULT NULL COMMENT '文章创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  FULLTEXT KEY `ft_article_title` (`title`) WITH PARSER ngram
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article`
--

LOCK TABLES `article` WRITE;
/*!40000 ALTER TABLE `article` DISABLE KEYS */;
INSERT INTO `article` (`id`, `title`, `description`, `content`, `cover`, `view`, `comment`, `like_count`, `share_count`, `create_time`) VALUES (1,'Hello World','当你看到这篇文章时就意味着安装成功，一切就绪！','当你看到这篇文章时就意味着安装成功，一切就绪！\n',NULL,12,0,0,0,1729224230508),(2,'🎉 ThriveX 现代化博客管理系统','ThriveX 是一个简而不简单的现代化博客管理系统，专注于分享技术文章和知识，为技术爱好者和从业者提供一个分享、交流和学习的平台。用户可以在平台上发表自己的技术文章，或浏览其他用户分享的文章，并与他们进行讨论和互动。','<p align=\"center\">\n    <a href=\"https://liuyuyang.net\" target=\"_blank\">\n        <img width=\"120\" src=\"https://bu.dusays.com/2024/11/17/6739adf188f64.png\" alt=\"ThriveX logo\" />\n    </a>\n</p>\n<h1 align=\"center\" style=\"margin: 20px 0; font-weight: 700; padding-bottom:10px;\">ThriveX Admin</h1>\n\n\n<p align=\"center\">\n    <a href=\"https://github.com/LiuYuYang01/ThriveX-Admin/blob/main/LICENSE\" target=\"_blank\">\n        <img alt=\"License: AGPL-3.0\" src=\"https://img.shields.io/badge/License-AGPL--3.0-blue.svg?style=flat-square&logo=gnu\" />\n    </a>\n    <a href=\"https://github.com/LiuYuYang01/ThriveX-Admin/stargazers\" target=\"_blank\">\n        <img alt=\"Stars\" src=\"https://img.shields.io/github/stars/LiuYuYang01/ThriveX-Admin?style=flat-square&logo=github&color=gold\" />\n    </a>\n    <a href=\"https://github.com/LiuYuYang01/ThriveX-Admin/network\" target=\"_blank\">\n        <img alt=\"Forks\" src=\"https://img.shields.io/github/forks/LiuYuYang01/ThriveX-Admin?style=flat-square&logo=github\" />\n    </a>\n</p>\n\n## 📖 项目简介\n\n**ThriveX Admin** 是 ThriveX 博客系统的现代化管理后台，采用 Next.js 15 + React 19 + Ant Design 构建，提供全功能的内容管理、用户管理、系统配置等一站式解决方案。\n\n作为 ThriveX 全栈解决方案的核心组成部分，Admin 控制端与前端博客（[ThriveX-Blog](https://github.com/LiuYuYang01/ThriveX-Blog)）和后端服务（[ThriveX-Server](https://github.com/LiuYuYang01/ThriveX-Server)）共同构成了一个完整的开源博客生态系统。\n\n\n\n## ✨ 核心特性\n\n- 🎨 **现代化 UI**：基于 Ant Design 6.x + Tailwind CSS 4.x，提供优雅的视觉体验\n- 📝 **富文本编辑器**：集成 WangEditor + ByteMD，支持 Markdown/HTML 双模式\n- 📊 **数据可视化**：ECharts 图表展示访问统计、文章分类、用户增长等关键指标\n- 🎯 **权限管理**：细粒度的 RBAC 权限控制，支持角色分配与权限配置\n- 📁 **文件管理**：支持本地存储与多种 OSS 服务商（阿里云、腾讯云、七牛云等）\n- 📧 **邮件系统**：内置 SMTP 邮件服务，支持评论回复、通知推送\n- 📱 **响应式设计**：完美适配桌面端与平板设备\n- 🌓 **暗色模式**：支持主题切换，保护用户视力\n- ⚡ **性能优化**：代码分割、懒加载、缓存策略，确保极致性能\n\n\n\n## 📸 界面预览\n\n<div align=\"center\">\n    <img src=\"https://bu.dusays.com/2026/03/08/69ad27c95c51f.jpg\" alt=\"ThriveX Admin Dashboard\" style=\"border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.1)\" />\n</div>\n\n\n## 🚀 快速开始\n\nhttps://docs.liuyuyang.net/docs/项目部署/1Panel.html\n\n\n\n## 📂 项目结构\n\n```\nThriveX-Admin/\n├── src/\n│   ├── api/              # API 接口定义\n│   ├── components/       # 公共组件\n│   ├── hooks/            # 自定义 Hooks\n│   ├── layout/           # 布局组件\n│   ├── pages/            # 页面路由\n│   │   ├── article/      # 文章管理\n│   │   ├── cate/         # 分类管理\n│   │   ├── comment/      # 评论管理\n│   │   ├── config/       # 系统配置\n│   │   ├── dashboard/    # 仪表盘\n│   │   ├── file/         # 文件管理\n│   │   ├── storage/      # 存储配置\n│   │   └── user/         # 用户管理\n│   ├── services/         # 服务层\n│   ├── stores/           # 状态管理\n│   ├── styles/           # 样式文件\n│   ├── types/            # TypeScript 类型定义\n│   └── utils/            # 工具函数\n├── public/               # 静态资源\n├── .env                  # 环境变量配置\n├── package.json          # 项目配置\n└── vite.config.js        # Vite 配置\n```\n\n\n\n## 🌐 项目链接\n\n| 名称        | 链接                                                                                         | 说明         |\n| ----------- | -------------------------------------------------------------------------------------------- | ------------ |\n| 博客预览    | [https://liuyuyang.net](https://liuyuyang.net)                                               | 前端博客展示 |\n| 官网地址    | [https://thrivex.liuyuyang.net](https://thrivex.liuyuyang.net)                               | 项目官网     |\n| 文档中心    | [https://docs.liuyuyang.net](https://docs.liuyuyang.net)                                     | 使用文档     |\n| GitHub 主页 | [https://github.com/LiuYuYang01/ThriveX-Admin](https://github.com/LiuYuYang01/ThriveX-Admin) | 源码仓库     |\n\n\n\n## 📝 开源协议\n\n本项目采用 **AGPL-3.0** 许可证。\n\n**使用须知**：\n\n- ✅ 允许商业使用、修改、分发\n- ✅ 必须保留原始版权说明\n- ✅ 修改后的版本必须开源\n- ❌ 禁止任何闭源商业行为\n\n在项目 Star 突破 2K 后，您可以自由选择保留或删除版权信息。\n\n\n\n## ⭐ Star History\n\n[![Star History Chart](https://api.star-history.com/svg?repos=LiuYuYang01/ThriveX-Admin&type=Date)](https://star-history.com/#LiuYuYang01/ThriveX-Admin&Date)\n\n\n\n## 👨‍💻 作者信息\n\n**刘宇阳**\n\n- GitHub: [@LiuYuYang01](https://github.com/LiuYuYang01)\n- 我的博客: [https://liuyuyang.net](https://liuyuyang.net)\n- 关于我：[https://my.liuyuyang.net](https://my.liuyuyang.net)\n- 邮箱: [liuyuyang1024@yeah.net](mailto:liuyuyang1024@yeah.net)\n\n\n\n## 💬 交流群\n\n欢迎加入 ThriveX 官方交流群，与开发者和其他用户交流：\n\n<div align=\"center\">\n    <img src=\"https://bu.dusays.com/2025/06/03/683e96eb43ad8.jpg\" alt=\"WeChat Group\" style=\"width: 300px; border-radius: 8px;\" />\n</div>\n\n**加群方式**：添加微信 `liuyuyang2023`，备注 \"ThriveX\"\n\n\n\n## 🙏 鸣谢\n\n感谢所有为 ThriveX 项目做出贡献的开发者和用户！\n\n特别感谢以下项目提供的灵感与技术支持：\n\n- [zw-blog](https://blog.zwying.com/)\n- [blatr](https://www.blatr.cn/)\n- [poetize](https://poetize.cn/)\n\n\n\n## 🔒 免责声明\n\n本项目仅供学习交流使用，不提供任何技术咨询或技术支持服务。使用者在使用本项目时应遵守当地法律法规，不得用于任何违法活动。\n','https://bu.dusays.com/2025/08/29/68b16f22981d4.jpg',100000,0,0,0,1731833778995),(5,'Markdown 文章样式','','# Markdown 样式\n\n## 一、字符效果\n\n| 类型 | 使用方法 | 效果 |  \n| :--: | :--: | :--: |\n| 删除线 | \\~\\~文本\\~\\~ | ~~文本效果~~ |\n| 斜体字 | \\_文本\\_ | _文本效果_ |\n| 粗体字 | \\*\\*文本\\*\\* | **文本效果** |\n| 上标 | \\~文本\\~ | ~文本效果~ |\n| 下标 | \\^文本\\^ | ^文本效果^ |\n| 标记 | \\=\\=文本\\=\\= | ==文本效果== |\n\n## 二、列表\n\n### 1、无序列表\n\n- 福建\n  - 厦门\n  - 福州\n- 浙江\n- 江苏\n\n### 2、有序列表\n\n1. 动物\n   1. 人类\n   2. 犬类\n2. 植物\n3. 微生物\n\n### 3、任务列表\n\n- [x] 预习计算机网络\n- [ ] 复习现代控制理论\n- [ ] 刷现代控制理论历年卷\n  - [ ] 2019 年期末试卷\n  - [ ] 2020 年期末试卷\n\n# 三、链接\n\n## 1、超链接\n\n1. 使用方法：\\[普通链接\\]\\(链接地址)\n2. 效果展示：[ThriveX 官网](https://thrivex.liuyuyang.net/)\n3. 在新窗口打开（待完善）：<a href=\"https://docs.liuyuyang.net/\" target=\"_blank\">ThriveX 文档</a>\n\n## 2、图片链接\n\n1. 使用方法：\\[图片名称\\]\\(图片地址)\n2. 效果展示：![星空宇航员](https://bu.dusays.com/2024/04/24/6628990012b51.jpg)\n\n## 四、引用\n\n1. 使用方法：\\> 这里写引用的内容\n2. 效果展示：\n> 这里写引用的内容\n\n## 五、脚注\n1. 使用方法：\\[^1\\]\n2. 效果展示：\n这是一个简单的脚注 [^1] 而这是一个更长的脚注 [^bignote].\n\n[^1]: 这是第一个脚注.\n[^bignote]: 这是一个非常长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长长的脚注.\n\n## 六、代码\n\n### 1、行内代码\n\n1. 使用方法：\\` 代码 \\`\n2. 效果展示：`npm install marked`\n\n### 2、代码片段\n\n1. 使用方法：\n    1. 以\\`\\`\\` 开头  以\\`\\`\\` 结尾\n    2. \n2. 效果展示：\n```html\n<!DOCTYPE html>\n<html>\n    <head>\n        <mate charest=\"utf-8\" />\n        <title>Hello world!</title>\n    </head>\n    <body>\n        <h1>Hello world!</h1>\n    </body>\n</html>\n```\n\n## 七、数学公式\n\n### 1、行间公式：\n$\n\\sin(\\alpha)^{\\theta}=\\sum_{i=0}^{n}(x^i + \\cos(f))\n$\n\n### 2、行内公式\n$E=mc^2$\n\n## 八、特殊符号\n\n&copy; & &uml; &trade; &iexcl; &pound;\n&amp; &lt; &gt; &yen; &euro; &reg; &plusmn; &para; &sect; &brvbar; &macr; &laquo; &middot;\n\nX&sup2; Y&sup3; &frac34; &frac14; &times; &divide; &raquo;\n\n18&ordm;C &quot; &apos;\n\n## 九、Emoji 表情 🎉\n\n- 马：🐎\n- 星星：✨\n- 笑脸：😀\n- 跑步：🏃‍\n\n## 十、提示信息\n- 使用方法: \n    -  \\> \\[!类型\\] 标题 开头\n    -  \\> 正文\n\n> [!note] Note\n> 用于强调即使用户在快速浏览时也应考虑的重点信息。\n\n\n> [!Tip] Tip\n> 用于帮助用户更成功的可选信息。\n\n\n> [!Check] Check\n> xxxxxxxx\n\n\n> [!warning] Warning\n> 由于存在潜在风险，需要用户立即关注的关键内容。\n\n\n> [!Danger] Danger\n> 一个行为的潜在负面后果。# 数学公式\n\n\n## 视频\n\n### 自定义视频\n\n<h3>单视频</h3>\n<video width=\"640\" height=\"360\" controls>\n    <source src=\"http://vjs.zencdn.net/v/oceans.mp4\" type=\"video/mp4\">\n    您的浏览器不支持 HTML5 视频标签。\n</video>\n\n<h3>视频尺寸</h3>\n<video width=\"800\" controls>\n    <source src=\"http://vjs.zencdn.net/v/oceans.mp4\" type=\"video/mp4\">\n    您的浏览器不支持 HTML5 视频标签。\n</video>\n\n<h3>视频加封面</h3>\n<video width=\"640\" height=\"360\" controls poster=\"https://bu.dusays.com/2024/09/17/66e9704b2b809.png\">\n    <source src=\"http://vjs.zencdn.net/v/oceans.mp4\" type=\"video/mp4\">\n    您的浏览器不支持 HTML5 视频标签。\n</video>\n\n<h3>视频加封面加尺寸</h3>\n<video width=\"100%\" controls poster=\"https://bu.dusays.com/2024/09/17/66e9704b2b809.png\">\n    <source src=\"http://vjs.zencdn.net/v/oceans.mp4\" type=\"video/mp4\">\n    您的浏览器不支持 HTML5 视频标签。\n</video>\n\n\n### 哔哩哔哩视频\n\n<h3>默认宽度</h3>\n<iframe src=\"//player.bilibili.com/player.html?isOutside=true&aid=113651931481594&bvid=BV1yaB7YbEy6&cid=27343916591&p=1\" scrolling=\"no\" border=\"0\" frameborder=\"no\" framespacing=\"0\" allowfullscreen></iframe>\n\n<h3>自定义尺寸</h3>\n<iframe src=\"//player.bilibili.com/player.html?isOutside=true&aid=113651931481594&bvid=BV1yaB7YbEy6&cid=27343916591&p=1\" scrolling=\"no\" border=\"0\" frameborder=\"no\" framespacing=\"0\" allowfullscreen style=\"width:100%;height:500px\"></iframe>\n\n\n## 其他\n\n### 折叠\n<details>\n<summary>点击展开</summary>\n\n这里是折叠内容。\n\n</details>\n\n\n### 分割线\n___\n\n***\n\n---\n\n\n### 解析 HTML 标签\n<div style=\"color: red; font-size:30px\">ThriveX 现代化博客管理系统</div>','',13,0,0,0,1744980393520),(14,'记得点个免费的 Star 支持一下作者','','记得点个免费的 Star 支持一下作者','',0,0,0,0,1775230885372),(15,'ThriveX 4.0 还是那个起点，还是那份炽热','ThriveX 4.0 是一次大版本升级。新版重点提升了后台管理体验、首次安装流程、评论互动、文件管理、分类导航、性能优化、系统安全和部署配置，让整个博客系统更好用、更稳定，也更适合长期维护','# ThriveX 4.0 还是那个起点，还是那份炽热\n\nThriveX 4.0 是一次大版本升级。新版重点提升了后台管理体验、首次安装流程、评论互动、文件管理、分类导航、性能优化、系统安全和部署配置，让整个博客系统更好用、更稳定，也更适合长期维护。\n\n\n\n## 这次更新主要带来了什么\n\n### 更顺畅的首次安装体验\n\n新版本加入了完整的项目初始化流程。第一次部署 `ThriveX` 时，可以按步骤完成账号、网站信息、邮箱、安全项和存储配置，不再需要一开始就手动摸索各种配置。\n\n这对新用户会更友好，装好系统后跟着页面一步步走，就能更快完成基础设置。\n\n\n\n### 后台管理更清晰\n\n管理后台做了比较大的整理，菜单、页面、加载效果和整体样式都更统一。\n\n你会看到这些变化：\n\n- 侧边栏菜单更清楚，功能分组更合理。\n- 后台新增或优化了多个页面的加载状态，不再是一片空白等待。\n- 设置页面拆分成了“系统配置”和“第三方配置”，找配置项更方便。\n- 页面配置、文件系统、评论管理、分类管理等模块都做了重构。\n- 顶部、侧边栏、标签页、按钮、圆角和表格样式更加统一。\n\n简单说，就是后台从“功能都在”进一步变成了“功能更好找、更好用”。\n\n\n\n### 评论功能更完整\n\n4.0 对评论系统做了重点升级。\n\n现在不仅文章评论管理更清晰，说说也加入了评论能力。用户可以在前端对说说进行评论，后台也可以单独管理说说评论。\n\n本次评论相关更新包括：\n\n- 前端说说页面支持评论。\n- 后台评论管理区分文章评论和说说评论。\n- 评论列表和评论项样式更清爽。\n- 评论回复邮件通知更加完善。\n- 评论异常处理更稳定。\n\n如果你经常发布说说、动态或日常记录，这次更新会让互动体验明显更完整。\n\n\n\n### 升级文件系统\n\n后台文件系统进行了大幅升级与优化。\n\n新版支持更完整的文件操作能力，包括分页查看、批量删除、目录相关操作等。文件列表和操作体验也更加接近一个真正的文件管理器。\n\n同时，七牛云相关的存储路径处理也做了修复，减少上传路径重复、文件地址异常等问题。也引入了大文件上传，以及图片优化等方案\n\n\n\n### 分类、轮播和友链可以排序\n\n4.0 增强了内容展示顺序的控制能力。\n\n现在可以更方便地调整：\n\n- 分类排序\n- 轮播图排序\n- 友链排序\n- 前端导航顺序\n\n分类还新增了显示和隐藏能力。被隐藏的分类不会在前端正常展示，适合用来管理暂不公开、内部整理或暂时下线的内容分类。\n\n\n\n### 新增页面类型支持\n\n分类新增了页面类型支持，前端导航和侧边栏也做了相应适配。\n\n这意味着 `ThriveX` 不只是展示普通文章分类，也能更灵活地承载一些独立页面或特殊页面入口，比如“关于我”“项目展示”“状态页”等类似内容。\n\n\n\n### 前端展示更顺滑\n\n前端也做了不少细节优化。\n\n主要变化包括：\n\n- 说说页面新增评论交互。\n- 评论样式更舒服。\n- 分类导航链接处理更准确。\n- 隐藏分类不会继续出现在前端。\n- RSS、站点地图、搜索、文章、标签、分类等接口适配了新版数据结构。\n\n这些变化不会让页面看起来完全变成另一个产品，但会让访问和浏览体验更加稳定、自然。\n\n\n\n### 部署配置更灵活\n\n`Admin` 和 `Blog` 都加入了 `public/config.json` 配置方式。\n\n这意味着线上部署时，可以通过配置文件调整接口地址、缓存时间等内容，减少因为改一个配置就必须重新打包的情况。\n\n对普通用户来说，它的好处是：部署和迁移更方便。  \n对站长来说，它的好处是：后期改配置更省事。\n\n\n\n### 系统安全和稳定性提升\n\n4.0 在后端做了不少看不见但很重要的增强。\n\n包括：\n\n- 登录等敏感操作增加限流保护。\n- 请求参数校验更严格。\n- 生产环境错误信息更安全，避免暴露过多系统细节。\n- 邮箱配置校验更完善。\n- 接口分页、数据格式和返回结构更统一。\n- 后端核心结构进行了整理，后续维护和扩展会更轻松。\n\n这些内容用户可能不会直接看到，但会影响系统长期运行的稳定性。\n\n\n\n## 已调整或不再保留的功能\n\n为了让 4.0 更简洁、更稳定，一些旧功能和旧入口做了调整。\n\n### 旧版 RBAC 权限管理已移除\n\n旧版的 `RBAC`：菜单、角色等功能已经移除，改为单用户模式\n\n### 相册和照片相关接口已移除\n\n旧版后台中的相册、照片相关接口已经移除。新版文件能力主要集中在文件系统和存储管理方向。\n\n### 旧版存储管理页面已移除\n\n原来的存储管理入口被移除，相关配置调整到了新的系统配置和第三方配置中。\n\n### 旧版的多平台存储方式已移除\n\n旧版支持阿里云、腾讯云、华为云、七牛云、百度云等各大主流平台的对象存储，在新版已经全部移除，只保留了七牛云，这样可以加强文件系统的操作与管理，否则无法同时兼容这么多平台\n\n### 旧版配置页面已拆分\n\n原来的配置页不再作为主要入口。现在配置被拆分为：\n\n- 系统配置\n- 第三方配置\n- 页面配置\n\n这样分类更清楚，也更容易找到对应设置。\n\n### 旧版分页参数不再推荐使用\n\n新版接口统一使用 `pageNum` 和 `pageSize` 表示分页。\n\n普通用户一般不用关心这一点；如果你自己做过二次开发、插件或外部调用，需要检查一下接口参数。\n\n### OSS 相关旧结构已移除\n\n数据库中旧的 OSS 表结构和初始化数据已移除。新版主要围绕当前文件服务和七牛云配置进行整理。\n\n如果你之前深度依赖旧 OSS 配置，升级前请先确认迁移方式。\n\n## 数据库变化\n\n这次升级涉及数据库结构调整，升级前一定建议先备份数据库。\n\n主要变化包括：\n\n- 新增说说评论表，用于保存说说评论数据。\n- 邮箱配置结构有调整。\n- Hcaptcha 配置键名有调整。\n- 高德地图配置键名有调整。\n- 移除了旧 OSS 相关表结构。\n- 分类、轮播图、友链等内容增加或调整了排序字段。\n- 分类增加隐藏状态和页面类型相关字段。\n- 留言内容长度上限提高到 1000 字。\n- 数据库版本信息更新到 4.0。\n','https://bu.dusays.com/2026/06/16/6a30b75a0dad5.jpg',0,0,0,0,1782572549093),(16,'了解 ThriveX 作者？','02 年，全栈工程师，ThriveX 博客系统创始人。从 2019 年部署第一个网站起，他便踏上全栈探索之路。历经技术沉淀，他于 2023 年推出首版 ThriveX，并在2024 年底重构为 NextJS + SpringBoot 架构，打造出一款具备 SEO 能力的开源博客系统。项目已在 GitHub 开源，永久免费，持续迭代。','# 了解 ThriveX 作者 👋\n\n**🌐 Hello**，我是刘宇阳，`02` 年，全栈工程师 💻，代码狂热爱好者 🔥，目前从事 **前端开发** 工作 💻。\n\n✨ 我喜欢任何能够给我带来任何有成就感的事情，比如 *编程*、*设计*、*剪辑* 当然不止这些...\n\n下面我来做个正式的自我介绍👇：\n\n💡 我从小就对计算机非常感兴趣，尤其是 **软件领域**。起初我经常会在互联网中寻找别人开发好的源码，然后将它部署到服务器，再通过域名能够被大家访问到，我觉得这是件非常有成就感的事情⚡。<br/>\n\n⏳ 记得在 `19` 年的某一天我通过搜索引擎了解到了网站是怎么制作的 🌐，从此命运的齿轮开始转动 ⚙️，为多年以后的恍惚埋下了伏笔。也是这一年我部署了你现在所看到的这个网站 🚀，在最开始用的是 `WordPress` 程序，而如今已经使用上了我自己开发的博客系统（后面会有提到）\n\n**📖 相关文章：** [2019-2022 个人网站四周年](https://liuyuyang.net/article/1839) <br/><br/>\n\n🚀 再往后我决定自学编程，我了解到网站开发是由前后端组成的 🌐，我认为如果只学前端，那么做出来的是一个没有灵魂的项目，但如果只会后端，那么连界面都看不到又有什么意义呢。我想了想索性要学就学全栈💡，所谓：**\"不谋全局者，不足谋一域\"**，自此开启了我的全栈之路。\n\n🏔️ **\"半山腰的风景很美，然而我还是更想到山顶去看看\"**。当时我就有一个梦想，那就是做一名技术顶尖的程序员，也就是传说中的**架构师**，正所谓：**“不想当将军的士兵不是一个好的士兵”**。\n\n🎓 再后来一心追求技术的我报名了 **传智专修学院** 🏫，一所高精尖 `IT` 培训学校。大家可能没听说过，但一定听说过 **黑马程序员**🐎。这两所培训机构都是传智播客的子公司，课程体系也是一样的，老师也是从黑马调过来的，但传智学院培训周期更长 ⏳，是面向全栈开发培养的 🌐，学费自然是贵的离谱 💸，培训周期为 `3` 年，纯学费 `18w` （现在挺后悔的，在学校花着钱自学）📚\n\n**📖 相关文章：** [决定了，就全栈开发了](https://liuyuyang.net/article/1446)\n\n💡 在这里我补充一句：**\"想要成为一名合格的程序员，总依靠老师是行不通的，一定要有自己的编程思想\"** <br/>\n\n🎉 经过多年的技术沉淀 ⏳，**我终于成为了一名独当一面的全栈工程师** 👑！\n这时候我想做出点东西，刚好当时我在用别人的博客系统（Typecho） 📚，因为这个系统是 `PHP` 写的，不懂这门语言的话没办法扩展功能，且技术栈已经不是当代主流，没必要再花精力去学习了。其实最关键的是这个博客系统已经断更很多年了。于是我打算开发一款属于自己的博客系统 💡。我是一个执行力非常强的人 💪，只要我下定决心做一件事，那么我会不惜一切代价的去完成它 🔥。\n\n🛠️ 终于在 `23` 年成功发布了第一版，技术栈为：`Vue3 + Python Flask`，但当时考虑的不周到，前端没有采用服务端渲染导致不具备 `SEO` 🔍，索性在 `24` 年底我又陆续发布了第二版 🚀，技术栈为：`NextJS + SpringBoot` 🍃，弥补了旧版很多缺陷，这个是我目前持续维护的版本⚡，目前已经将 **项目已在 GitHub 开源且保证持续更新、永不收费** 💰（格局拉满）<br/>\n\n🌟 **项目介绍**：\n- 🖥️ 项目预览：[https://liuyuyang.net/](https://liuyuyang.net/)\n- 🌐 项目官网：[https://thrivex.liuyuyang.net/](https://thrivex.liuyuyang.net/)\n- 📚 项目文档：[https://docs.liuyuyang.net/](https://docs.liuyuyang.net/)\n- 📦 项目地址：[https://github.com/LiuYuYang01/ThriveX-Blog](https://github.com/LiuYuYang01/ThriveX-Blog)\n\n✨ 欢迎大家体验，别忘了点个免费的 `Star` ⭐ 哦~ <br/><br/>\n\n**📖 相关文章：** [Thrive旧版介绍](https://liuyuyang.net/article/2091) (已不再维护) 🔚','https://bu.dusays.com/2026/06/27/6a3fe936b83ed.png',0,0,0,0,1782573119265);
/*!40000 ALTER TABLE `article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `article_cate`
--

DROP TABLE IF EXISTS `article_cate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article_cate` (
  `id` int NOT NULL AUTO_INCREMENT,
  `article_id` int NOT NULL COMMENT '文章ID',
  `cate_id` int NOT NULL COMMENT '分类ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `article_cate_pk_2` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1515 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='文章和分类的中间表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article_cate`
--

LOCK TABLES `article_cate` WRITE;
/*!40000 ALTER TABLE `article_cate` DISABLE KEYS */;
INSERT INTO `article_cate` VALUES (1440,1,1),(1507,14,1),(1510,5,1),(1512,2,1),(1513,15,1),(1514,16,1);
/*!40000 ALTER TABLE `article_cate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `article_config`
--

DROP TABLE IF EXISTS `article_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article_config` (
  `id` int NOT NULL AUTO_INCREMENT,
  `status` tinyint DEFAULT '1' COMMENT '文章状态',
  `password` varchar(100) DEFAULT '' COMMENT '是否文章加密',
  `is_encrypt` tinyint DEFAULT '0' COMMENT '是否加密',
  `is_draft` tinyint DEFAULT '0' COMMENT '是否为草稿',
  `is_del` tinyint DEFAULT '0' COMMENT '是否删除',
  `article_id` int NOT NULL COMMENT '对应的文章id',
  PRIMARY KEY (`id`),
  UNIQUE KEY `article_config_pk_2` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='文章配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article_config`
--

LOCK TABLES `article_config` WRITE;
/*!40000 ALTER TABLE `article_config` DISABLE KEYS */;
INSERT INTO `article_config` VALUES (1,1,'',0,0,0,1),(26,3,'',0,0,1,14),(29,1,'',0,0,1,5),(31,1,'',0,0,0,2),(32,1,'',0,0,0,15),(33,1,'',0,0,0,16);
/*!40000 ALTER TABLE `article_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `article_tag`
--

DROP TABLE IF EXISTS `article_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article_tag` (
  `id` int NOT NULL AUTO_INCREMENT,
  `article_id` int NOT NULL COMMENT '文章 ID',
  `tag_id` int NOT NULL COMMENT '标签 ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `article_tag_pk_2` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article_tag`
--

LOCK TABLES `article_tag` WRITE;
/*!40000 ALTER TABLE `article_tag` DISABLE KEYS */;
INSERT INTO `article_tag` VALUES (1,1,3),(22,14,3),(23,14,97),(26,5,3),(28,2,3),(29,15,3),(30,16,3);
/*!40000 ALTER TABLE `article_tag` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `article_view_log`
--

DROP TABLE IF EXISTS `article_view_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article_view_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `article_id` int NOT NULL COMMENT '文章ID',
  `ip` varchar(50) DEFAULT NULL COMMENT '访客IP',
  `create_time` bigint DEFAULT NULL COMMENT '浏览时间（毫秒时间戳）',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_article_time` (`article_id`,`create_time`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `assistant`
--

DROP TABLE IF EXISTS `assistant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assistant` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL COMMENT '助手名称',
  `key` varchar(500) NOT NULL COMMENT '密钥',
  `url` varchar(500) NOT NULL COMMENT 'API 地址',
  `model` varchar(255) NOT NULL COMMENT '模型',
  `is_default` tinyint NOT NULL DEFAULT '0' COMMENT '是否被启用',
  PRIMARY KEY (`id`),
  UNIQUE KEY `assistant_pk` (`name`),
  UNIQUE KEY `assistant_pk_2` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='助手管理';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assistant`
--

LOCK TABLES `assistant` WRITE;
/*!40000 ALTER TABLE `assistant` DISABLE KEYS */;
INSERT INTO `assistant` VALUES (2,'测试助手','xxxxxxxxxxxxxxxxxx','https://api.deepseek.com','deepseek-chat',1);
/*!40000 ALTER TABLE `assistant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cate`
--

DROP TABLE IF EXISTS `cate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cate` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL COMMENT '分类名称',
  `url` varchar(255) DEFAULT '/' COMMENT '分类链接',
  `mark` varchar(100) NOT NULL COMMENT '分类标识',
  `level` int DEFAULT NULL COMMENT '分类级别',
  `type` varchar(10) DEFAULT 'cate' COMMENT '导航还是分类',
  `is_hide` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否隐藏',
  `order` int NOT NULL DEFAULT '0' COMMENT '分类顺序',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE,
  UNIQUE KEY `cate_pk` (`mark`)
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cate`
--

LOCK TABLES `cate` WRITE;
/*!40000 ALTER TABLE `cate` DISABLE KEYS */;
INSERT INTO `cate` VALUES (1,'💎 默认分类','/','kfbj',0,'cate',0,1),(68,'⛳️ 足迹','/footprint','zj',83,'page',0,1),(69,'👋 关于我','/my','my',83,'page',0,8),(70,'😇 朋友圈','/friend','pyq',83,'page',0,4),(71,'💌 留言墙','/wall/all','wall',83,'page',0,5),(72,'🔥 GitHub','https://github.com/LiuYuYang01/ThriveX-Blog','github',83,'page',0,10),(73,'📊 统计','/data','data',83,'page',0,11),(74,'🏕️ 闪念','/record','record',83,'page',0,2),(77,'🔭 我的设备','/equipment','wdsb',83,'page',0,7),(78,'🏷️ 标签墙','/tags','bqy',83,'page',0,6),(79,'💪 我的履历','/resume','wdll',83,'page',0,9),(81,'🐟 鱼塘','/fishpond','yt',83,'page',0,3),(83,'🧩 探索','/','ts',0,'page',0,3),(90,'🏆 里程碑','/milestone','lcb',0,'page',0,2),(91,'👀 一些互动','/echoes','echoes',83,'page',0,12),(92,'📔 日记本','/diary','diary',83,'page',0,13);
/*!40000 ALTER TABLE `cate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comment`
--

DROP TABLE IF EXISTS `comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL COMMENT '评论者名称',
  `avatar` varchar(255) DEFAULT NULL COMMENT '评论者头像',
  `content` text NOT NULL COMMENT '评论内容',
  `email` varchar(100) DEFAULT NULL COMMENT '评论者邮箱',
  `url` varchar(500) DEFAULT NULL COMMENT '评论者网站',
  `article_id` int NOT NULL COMMENT '所属文章ID',
  `comment_id` int DEFAULT '0' COMMENT '二级评论',
  `status` int DEFAULT '0' COMMENT '是否审核',
  `create_time` varchar(255) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=518 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comment`
--

LOCK TABLES `comment` WRITE;
/*!40000 ALTER TABLE `comment` DISABLE KEYS */;
INSERT INTO `comment` VALUES (515,'ThriveX','https://q1.qlogo.cn/g?b=qq&nk=3311118881&s=640','记得点个star','3311118881@qq.com','https://liuyuyang.net',2,0,1,'1744980488518'),(517,'神秘人','https://q1.qlogo.cn/g?b=qq&nk=3311118881&s=640','Hello','3311118881@qq.com','',1,0,0,'1778672355584');
/*!40000 ALTER TABLE `comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diary`
--

DROP TABLE IF EXISTS `diary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diary` (
  `id` int NOT NULL AUTO_INCREMENT,
  `diary_date` date NOT NULL COMMENT '日记日期',
  `diary_year` smallint NOT NULL COMMENT '归档年份',
  `diary_month` tinyint NOT NULL COMMENT '归档月份（1-12）',
  `diary_day` tinyint NOT NULL COMMENT '归档日（1-31）',
  `title` varchar(120) DEFAULT NULL COMMENT '标题',
  `content` text NOT NULL COMMENT '正文',
  `mood` varchar(16) DEFAULT NULL COMMENT '心情',
  `weather` varchar(16) DEFAULT NULL COMMENT '天气',
  `location` varchar(255) DEFAULT NULL COMMENT '位置',
  `create_time` bigint NOT NULL COMMENT '创建时间',
  `update_time` bigint DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_diary_date` (`diary_date`),
  KEY `idx_diary_archive` (`diary_year`,`diary_month`,`diary_day`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='私密日记，按年 / 月 / 日归档';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diary`
--

LOCK TABLES `diary` WRITE;
/*!40000 ALTER TABLE `diary` DISABLE KEYS */;
/*!40000 ALTER TABLE `diary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diary_question`
--

DROP TABLE IF EXISTS `diary_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diary_question` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question` varchar(120) NOT NULL COMMENT '密语问题',
  `answer_hash` varchar(100) NOT NULL COMMENT '答案BCrypt哈希，禁止明文',
  `create_time` bigint NOT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='日记访问密语';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diary_question`
--

LOCK TABLES `diary_question` WRITE;
/*!40000 ALTER TABLE `diary_question` DISABLE KEYS */;
/*!40000 ALTER TABLE `diary_question` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `env_config`
--

DROP TABLE IF EXISTS `env_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `env_config` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `value` json NOT NULL COMMENT '配置项',
  `notes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '配置备注',
  PRIMARY KEY (`id`),
  UNIQUE KEY `env_config_pk_2` (`id`),
  UNIQUE KEY `env_config_pk` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `env_config`
--

LOCK TABLES `env_config` WRITE;
/*!40000 ALTER TABLE `env_config` DISABLE KEYS */;
INSERT INTO `env_config` VALUES (1,'baidu_statis','{\"site_id\": 17256142, \"access_token\": \"\", \"refresh_token\": \"\", \"client_id\": \"\", \"client_secret\": \"\"}','B 百度统计：在控制端首页显示网站数据，配置 refresh_token 后 token 自动续期'),(2,'email','{\"host\": \"smtp.qq.com\", \"port\": 465, \"password\": \"123\", \"username\": \"xxx@qq.com\"}','邮件发送配置'),(3,'gaode_map_key','{\"key_code\": \"\", \"security_code\": \"\"}','高德地图配置'),(4,'gaode_coordinate','{\"key\": \"xxx\"}','高德地图坐标配置'),(5,'qiniu_storage','{\"domain\": \"\", \"zlevel\": 1, \"root_dir\": \"static\", \"end_point\": \"\", \"access_key\": \"\", \"secret_key\": \"\", \"bucket_name\": \"\"}','七牛云存储'),(6,'baidu_statis_key','{\"key\": \"\"}','A 百度统计：在前端获取该配置来激活统计功能'),(7,'hcaptcha_key','{\"key\": \"\", \"secret\": \"\", \"enabled\": false}','人机验证配置：enabled 为功能开关，key 为站点密钥（公钥），secret 为服务端校验密钥（私钥），开启后登录/评论等接口强制人机验证'),(8,'is_system_init','{\"value\": false}','系统是否初始化'),(9,'local_storage','{\"type\": \"local\", \"domain\": \"\"}','文件存储方式：type 为 local/qiniu，domain 为本地存储的访问域名'),(10,'backup_storage','{\"type\": \"local\", \"bucket_name\": \"\", \"domain\": \"\", \"enabled\": false, \"cron\": \"0 0 3 * * ?\", \"retain_count\": 10}','数据库备份存储：type 为 local/qiniu，qiniu 需私有桶并复用「七牛云存储」的密钥；enabled/cron 控制定时备份，retain_count 为定时备份保留份数（0 不清理）');
/*!40000 ALTER TABLE `env_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipment`
--

DROP TABLE IF EXISTS `equipment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipment` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '设备ID',
  `cate_id` int NOT NULL COMMENT '所属分组ID',
  `name` varchar(100) NOT NULL COMMENT '设备名称',
  `description` varchar(500) DEFAULT NULL COMMENT '设备描述',
  `image` varchar(500) DEFAULT NULL COMMENT '设备图片',
  `price` varchar(50) DEFAULT NULL COMMENT '价格',
  `color` varchar(32) DEFAULT '#f4f4f5' COMMENT '卡片背景色',
  `order` int NOT NULL DEFAULT '0' COMMENT '排序，越小越靠前',
  PRIMARY KEY (`id`),
  KEY `idx_cate_order` (`cate_id`,`order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='我的设备';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `equipment_cate`
--

DROP TABLE IF EXISTS `equipment_cate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipment_cate` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '分组ID',
  `name` varchar(100) NOT NULL COMMENT '分组名称',
  `description` varchar(500) DEFAULT NULL COMMENT '分组描述',
  `order` int NOT NULL DEFAULT '0' COMMENT '排序，越小越靠前',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='我的设备分组';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `footprint`
--

DROP TABLE IF EXISTS `footprint`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `footprint` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL COMMENT '标题',
  `content` varchar(1500) DEFAULT NULL COMMENT '内容',
  `address` varchar(255) NOT NULL COMMENT '地址',
  `position` varchar(255) NOT NULL COMMENT '坐标纬度',
  `images` json DEFAULT NULL COMMENT '图片',
  `create_time` bigint NOT NULL COMMENT '时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `footprint_pk_2` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `footprint`
--

LOCK TABLES `footprint` WRITE;
/*!40000 ALTER TABLE `footprint` DISABLE KEYS */;
INSERT INTO `footprint` VALUES (33,'东方明珠','','上海市浦东新区世纪大道','121.499718,31.239703','[]',1599667200000);
/*!40000 ALTER TABLE `footprint` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `link`
--

DROP TABLE IF EXISTS `link`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `link` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL COMMENT '网站标题',
  `description` varchar(255) NOT NULL COMMENT '网站描述',
  `email` varchar(100) DEFAULT NULL COMMENT '网站邮箱',
  `image` varchar(255) NOT NULL COMMENT '网站logo',
  `url` varchar(500) DEFAULT NULL COMMENT '网站链接',
  `rss` varchar(500) DEFAULT NULL,
  `order` int NOT NULL DEFAULT '0' COMMENT '友联顺序',
  `type_id` int NOT NULL COMMENT '网站所绑定的类型',
  `status` int NOT NULL DEFAULT '0' COMMENT '是否审核',
  `create_time` bigint NOT NULL COMMENT '网站创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `link`
--

LOCK TABLES `link` WRITE;
/*!40000 ALTER TABLE `link` DISABLE KEYS */;
INSERT INTO `link` VALUES (50,'宇阳','ThriveX 博客管理系统作者','liuyuyang1024@yeah.net','https://q1.qlogo.cn/g?b=qq&nk=3311118881&s=640','https://liuyuyang.net/','https://liuyuyang.net/api/rss',1,3,1,1723533206613),(53,'心之所向','旅行让我爱上摄影，摄影让我爱上旅行','3311118881@qq.com','https://q1.qlogo.cn/g?b=qq&nk=3311118881&s=640','https://frame.liuyuyang.net/','',5,3,1,1723533206613),(55,'平凡的人','关于我的个人介绍','3311118881@qq.com','https://q1.qlogo.cn/g?b=qq&nk=3311118881&s=640','https://my.liuyuyang.net/','',4,3,1,1781577262957),(56,'ThriveX 官网','现代化博客管理系统','3311118881@qq.com','https://bu.dusays.com/2024/11/17/6739adf188f64.png','https://thrivex.liuyuyang.net',NULL,2,3,1,1781577319966),(57,'ThriveX 官方文档','年轻、开源、免费、好用、高颜值','3311118881@qq.com','https://bu.dusays.com/2024/11/17/6739adf188f64.png','https://docs.liuyuyang.net',NULL,3,3,1,1781577395234);
/*!40000 ALTER TABLE `link` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `link_type`
--

DROP TABLE IF EXISTS `link_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `link_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL COMMENT '类型名称',
  `is_admin` int NOT NULL DEFAULT '0' COMMENT '用户是否可选择',
  `order` int NOT NULL DEFAULT '0' COMMENT '显示顺序',
  PRIMARY KEY (`id`),
  UNIQUE KEY `type_pk_2` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='网站类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `link_type`
--

LOCK TABLES `link_type` WRITE;
/*!40000 ALTER TABLE `link_type` DISABLE KEYS */;
INSERT INTO `link_type` VALUES (1,'生活类',0,4),(2,'技术类',0,5),(3,'全站置顶',1,1),(4,'推荐',1,2),(5,'大佬',1,3),(6,'聚合类',0,6);
/*!40000 ALTER TABLE `link_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `milestone`
--

DROP TABLE IF EXISTS `milestone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `milestone` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL COMMENT '标题',
  `description` varchar(2000) DEFAULT NULL COMMENT '描述',
  `image` varchar(500) DEFAULT NULL COMMENT '封面图',
  `tags` json DEFAULT NULL COMMENT '标签',
  `event_date` bigint NOT NULL COMMENT '事件时间戳',
  PRIMARY KEY (`id`),
  UNIQUE KEY `milestone_pk_2` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='人生里程碑';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `milestone`
--

LOCK TABLES `milestone` WRITE;
/*!40000 ALTER TABLE `milestone` DISABLE KEYS */;
INSERT INTO `milestone` VALUES (7,'开启自学编程之路',NULL,'https://res.liuyuyang.net/thrive/milestone/d1130c87c70e493389f49d94e98aa790.jpg','[\"学习\", \"HTML\"]',1548864000000),(8,'个人博客网站诞生','使用的 WordPress 系统，忘记哪个主题了','https://res.liuyuyang.net/thrive/article/c96bce5748cd4e97b088f68cb380b4f8.png','[\"博客\", \"网站\"]',1547568000000),(9,'江苏和兴汽车科技有限公司','17 岁背井离乡来到了离家 500 公里的江苏淮安打工','https://res.liuyuyang.net/thrive/milestone/71479770311a441fb6139633a60fd326.jpg','[\"打工\", \"电子厂\"]',1599926400000),(11,'凌晨 3 点的街道','为了买台属于自己的电脑，趁着疫情延缓开学找了份临时工，在郑州方团结胡辣汤，每天工作内容是熬汤、包包子、刷锅刷碗，凌晨 3 点工作到中午 12 点，当时每个月才 2200 块钱','https://res.liuyuyang.net/thrive/milestone/cd6d9792f17d4aaf98169560e1f022ca.jpg','[\"郑州\", \"胡辣汤\", \"方团结\", \"临时工\"]',1595347200000),(12,'jQuery 搞定!','跟着 Pink 老师学的','https://res.liuyuyang.net/thrive/milestone/77ca014da38a4833b7b23dbc690ee147.jpg','[\"Pink 老师\", \"jQuery\"]',1591977600000),(13,'域名 liuyuyang.net 备案成功','终于有了属于自己的顶级域名','https://res.liuyuyang.net/thrive/milestone/4657016a5e79469194d8111b29139ac6.jpg','[]',1603814400000),(14,'你好 Python','	虽然我是前端，但我现在越来越喜欢后端这个领域了','https://res.liuyuyang.net/thrive/usr/uploads/2023/04/681224643.png','[]',1682611200000),(15,'报名上海计算机大赛','希望可以拿个不错的每次','https://res.liuyuyang.net/thrive/usr/uploads/2023/06/8b42e5b40b711c06e0cedf775994fe8.jpg','[]',1671724800000),(16,'报名 IT 培训机构','报名传智专修学院是我人生中最后悔的决定','https://res.liuyuyang.net/thrive/milestone/6fcb709769ed44dcba6a7d85a0200e17.jpg','[]',1633190400000),(17,'离职复学',NULL,'https://res.liuyuyang.net/thrive/milestone/d55392bdd1e14e4da63d061cac52594e.jpg','[]',1628611200000),(18,'一战成名','月考满分，经此一战，名声大震，成为了班级的焦点','https://res.liuyuyang.net/thrive/milestone/5e7878beb2c8407fbccec8791600dc25.jpeg','[]',1638979200000),(19,'Thrive 1.0 正式发布','技术栈 Vue3 + Python Flask','https://res.liuyuyang.net/thrive/milestone/0202ee14025241289219ce367a91867e.png','[]',1670601600000),(20,'上海市计算机大赛三等奖','上海市第十五届计算机应用能力大赛三等奖，拿捏','https://res.liuyuyang.net/thrive/milestone/619c0451b772438f82053db94eae264c.png','[]',1684771200000),(21,'ThriveX 2.0 发布','这是一次规模较大的升级，前端技术栈从 Vue3 转变为了 NextJS，后端从 Flask 转变为了 Spring Boot','https://res.liuyuyang.net/thrive/milestone/c5453b9e219f461b9e1e684abbe583e7.png','[]',1728489600000),(22,'ThriveX 3.0 发布','这个版本发布后被知名大佬阮一峰老师推荐了，吸引了大量粉丝 😁','https://res.liuyuyang.net/thrive/milestone/ffdd6b1ee1c34b70b772b9303a42ecb3.jpg','[]',1749916800000),(23,'小有所成','我的参赛项目，主题为：云上校园','https://res.liuyuyang.net/thrive/milestone/ecd51226ea3f41979987ea13625f63d6.png','[]',1672761600000),(24,'ThriveX 4.0 发布','又是一波大规模更新','https://res.liuyuyang.net/thrive/milestone/d8d42d8db1614c86a61c8dc822f6fb30.jpg','[]',1782489600000),(25,'正式换上了自己的博客系统',NULL,'https://res.liuyuyang.net/thrive/article/074038120e3246bc9f15c8082ce79de9.png','[]',1728489600000),(26,'还是轻薄本好用','兜兜转转还是换回了轻薄本','https://res.liuyuyang.net/thrive/milestone/e0723c46a0b84ae4ab454d3176c407f8.jpg','[]',1703174400000),(27,'第一台电脑','人生中第一台电脑：联想小新 14','https://res.liuyuyang.net/thrive/milestone/5b637b8974be4d9cbcee8fbc3039a412.jpeg','[]',1597420800000),(28,'第一次坐飞机','从上海飞往成都的航班','https://res.liuyuyang.net/thrive/record/f1b9fd69b04ed28d0803cc9b40c79e86.jpg','[]',1715875200000),(29,'传智毕业',NULL,'https://res.liuyuyang.net/thrive/record/6860dffa60b234e60ba1b487.jpg','[]',1718812800000),(30,'ThriveX 官网发布',NULL,'https://res.liuyuyang.net/thrive/record/539f02be2bbf6ac47b5663c7a649b34b.jpg','[]',1734019200000),(31,'软件著作权拿下','终于办下来了，也是有版权的人了 🎉','https://res.liuyuyang.net/thrive/record/680620ba60b25e33e3232263.jpg','[]',1745164800000),(32,'	 第一次喝星巴克','	第一次喝星巴克，同事送的，针不戳','https://res.liuyuyang.net/thrive/record/684e8f8560b21d998925898f.jpg','[]',1749744000000),(33,'3333 次 Commit','记录此刻，GitHub 3333 次 Commit 记录\n\n','https://res.liuyuyang.net/thrive/record/6871029860b24174ce20ff00.png','[]',1752163200000),(34,'又收获一堆粉丝',NULL,'https://res.liuyuyang.net/thrive/record/1ab4837af2d94b13978ffb66bd304d69.jpg?imageslim/zlevel/1','[]',1781280000000);
/*!40000 ALTER TABLE `milestone` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operation_log`
--

DROP TABLE IF EXISTS `operation_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operation_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `module` varchar(50) DEFAULT NULL COMMENT '操作模块',
  `type` varchar(20) DEFAULT NULL COMMENT '操作类型',
  `description` varchar(255) DEFAULT NULL COMMENT '操作描述',
  `username` varchar(50) DEFAULT NULL COMMENT '操作人',
  `method` varchar(10) DEFAULT NULL COMMENT '请求方式',
  `url` varchar(255) DEFAULT NULL COMMENT '请求地址',
  `ip` varchar(50) DEFAULT NULL COMMENT '操作IP',
  `params` text COMMENT '请求参数（敏感字段已脱敏）',
  `status` int DEFAULT '1' COMMENT '操作状态：1 成功，0 失败',
  `error_msg` text COMMENT '失败时的错误信息',
  `elapsed` int DEFAULT '0' COMMENT '耗时（毫秒）',
  `create_time` bigint DEFAULT NULL COMMENT '操作时间（毫秒时间戳）',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `page_config`
--

DROP TABLE IF EXISTS `page_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `page_config` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL COMMENT '配置项名称',
  `value` json NOT NULL COMMENT '配置项值',
  `notes` varchar(255) DEFAULT NULL COMMENT '配置备注',
  PRIMARY KEY (`id`),
  UNIQUE KEY `page_config_pk_2` (`id`),
  UNIQUE KEY `page_config_pk_3` (`id`),
  UNIQUE KEY `page_config_pk` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `page_config`
--

LOCK TABLES `page_config` WRITE;
/*!40000 ALTER TABLE `page_config` DISABLE KEYS */;
INSERT INTO `page_config` VALUES (1,'my','{\"goals\": [{\"value\": \"1、提高前端技术栈深度\", \"status\": 1}, {\"value\": \"2、提高后端技术栈深度\", \"status\": 1}, {\"value\": \"3、ThriveX 博客管理系统 ⭐️ 破千\", \"status\": 1}, {\"value\": \"4、ThriveX 最低要求保持周更\", \"status\": 1}], \"project\": [{\"name\": \"ThriveX\", \"front\": {\"url\": \"https://github.com/LiuYuYang01/ThriveX-Blog\", \"name\": \"前端：\", \"technology\": \"NextJS、TypeScript、Zustand、TailwindCSS、Scss、Echarts\"}, \"images\": [\"https://bu.dusays.com/2024/09/17/66e9704b2b809.png\", \"https://bu.dusays.com/2024/09/17/66e97036dddcb.png\", \"https://bu.dusays.com/2024/09/17/66e97035726ae.png\", \"https://bu.dusays.com/2024/09/17/66e97031cd456.png\"], \"backend\": {\"url\": \"https://github.com/LiuYuYang01/ThriveX-Server\", \"name\": \"后端：\", \"technology\": \"Spring Boot、Mybatis Plus、MySQL、Redis、Qiniu、Socket.io、Swagger\"}, \"control\": {\"url\": \"https://github.com/LiuYuYang01/ThriveX-Admin\", \"name\": \"控制端：\", \"technology\": \"React、Antd、TypeScript、Zustand、TailwindCSS、Echarts\"}, \"description\": \"🎉 ThriveX 相比旧版 Thrive 的核心改变是从 Vue 全面迁移到了 React 技术栈并采用了 Nextjs 服务端渲染技术进行全方面重构，对SEO方面有了显著的提高。并且还新增了很多额外的功能...\"}, {\"name\": \"Thrive\", \"front\": {\"url\": \"https://github.com/LiuYuYang01/Thrive_Blog\", \"technology\": \"前端：Vue3、TypeScript、Pinia、Element-plus、Scss、Echarts 、highlight.js\"}, \"images\": [\"https://bu.dusays.com/2024/09/17/66e96cb4e8417.png\", \"https://bu.dusays.com/2024/09/17/66e96ca366600.png\", \"https://bu.dusays.com/2024/09/17/66e96ca781d49.png\", \"https://bu.dusays.com/2024/09/17/66e96c9e76c81.png\"], \"backend\": {\"url\": \"https://github.com/LiuYuYang01/Thrive_Server\", \"name\": \"后端：\", \"technology\": \"Python、Flask、SQLAlchemy、MySQL、Flask-JWT、Socket.io、Swagger\"}, \"control\": {\"url\": \"https://github.com/LiuYuYang01/Thrive_Admin\", \"name\": \"控制端：\", \"technology\": \"Vue3、TypeScript、Pinia、Element-plus、Scss\"}, \"description\": \"🎉 Thrive 是一个简而不简单的现代化博客管理系统，专注于分享技术文章和知识，为技术爱好者和从业者提供一个分享、交流和学习的平台。用户可以在平台上发表自己的技术文章，或浏览其他用户分享的文章，并与他们进行讨论和互动。\"}, {\"name\": \"云上校园\", \"front\": {\"url\": \"\", \"name\": \"前端：\", \"technology\": \"微信小程序、Vant、Echarts、Autojs\"}, \"images\": [\"https://bu.dusays.com/2024/09/18/66ea606eb5aa1.png\", \"https://bu.dusays.com/2024/09/18/66ea605d89df7.png\", \"https://bu.dusays.com/2024/09/18/66ea605ca9f0d.jpg\"], \"backend\": {\"url\": \"\", \"name\": \"后端：\", \"technology\": \"Nodejs、Eggjs、Socket.io、MySQL\"}, \"control\": {\"url\": \"\", \"name\": \"控制端：\", \"technology\": \"Vue2、Element UI、vue-element-admin\"}, \"description\": \"🎉 云上校园是一个现代化大学生社交平台，该项目的立意是为了打造一个完整的校园生态圈，使校园触手可及!\"}], \"hometown\": [113.625351, 34.746303], \"info_one\": {\"name\": \"Liu YuYang\", \"notes\": \"不是修改这个哦，这段代码暂时先保留，勿删！！！\", \"avatar\": \"https://q.qlogo.cn/g?b=qq&nk=3311118881&s=640\", \"profession\": \"一名Web全栈开发工程师\", \"introduction\": \"我从小就对计算机技术有着无穷的兴趣，因此我的梦想是做一名技术顶尖的 架构师。所以我一直在朝着这个方向去努力、去坚持 直到梦想成真！\"}, \"info_two\": {\"author\": \"宇阳\", \"know_me\": \"https://liuyuyang.net/article/2227\", \"left_tags\": [\"🤖️ 数码科技爱好者\", \"🔍 分享与热心帮助\", \"💻 全栈开发工程师\"], \"avatar_url\": \"https://q.qlogo.cn/g?b=qq&nk=3311118881&s=640\", \"right_tags\": [\"源于热爱而发电 ✨\", \"开源项目作者 🥳\", \"热爱漫无边际 🎉\"]}, \"character\": [{\"color\": \"#4298b4\", \"text1\": \"内向\", \"text2\": \"外向\", \"value\": 54, \"content\": \"内向型的人往往更喜欢较少但深入和有意义的社交互动，通常更喜欢安静的环境。\"}, {\"color\": \"#e4ae3a\", \"text1\": \"现实\", \"text2\": \"有远见\", \"value\": 41, \"content\": \"有远见型的人非常富有想象力、思想开放并充满好奇心。他们重视原创性，专注于隐含的意义和遥远的可能性。\"}, {\"color\": \"#33a474\", \"text1\": \"感受\", \"text2\": \"理性分析\", \"value\": 41, \"content\": \"感受型的人重视情感表达和敏感性。他们非常重视同理心、社会和谐及合作。\"}, {\"color\": \"#88619a\", \"text1\": \"展望\", \"text2\": \"评判\", \"value\": 79, \"content\": \"评判型的人果断、周到，很有条理。他们重视清晰度、可预测性和封闭性，更喜欢结构和计划，而不是自发性。\"}, {\"color\": \"#f25e62\", \"text1\": \"起伏不定\", \"text2\": \"坚决\", \"value\": 78, \"content\": \"起伏不定型的人自我意识强，对压力敏感。他们在情绪上有一种紧迫感，往往以成功为导向，追求完美，渴望进步。\"}], \"work_open\": false, \"info_style\": \"info_one\", \"technology_stack\": [\"scss\", \"css\", \"html\", \"tailwindcss\", \"axios\", \"fetch\", \"vue\", \"vuex\", \"redux\", \"zustand\", \"element-plus\", \"typescript\", \"javascript\", \"antdesign\", \"motion\", \"pinia\", \"framer-motion\", \"echarts\", \"java\", \"spring\", \"springboot\", \"mybatis\", \"mybatis-plus\", \"redis\", \"rabbitmq\", \"mysql\", \"mongodb\", \"react\", \"nextjs\", \"nestjs\", \"webpack\", \"vite\", \"nodedotjs\", \"nextdotjs\", \"prisma\", \"koa\", \"express\", \"python\", \"flask\", \"nginx\", \"vercel\", \"docker\", \"git\", \"github\", \"visualstudiocode\", \"intellijidea\", \"datagrip\", \"apifox\", \"postman\", \"trae\", \"cursor\", \"webstorm\", \"navicat\", \"hbuilder\", \"hbuilderx\", \"googledrive\", \"apple\", \"windows\", \"linux\", \"pycharm\", \"wechat\"]}','关于我'),(2,'resume','{\"links\": {\"blog\": \"https://liuyuyang.net/\", \"csdn\": \"https://thrive.blog.csdn.net\", \"github\": \"https://github.com/LiuYuYang01\"}, \"skills\": [\"熟练 HTML5、CSS3、Flex、Scss、TailwindCSS 能够精准还原 UI 设计师的产品原型图，实现产品级的复现\", \"熟练 TypeScript、JavaScript、jQuery、面向对象、闭包、原型链、WebApi、原生DOM\", \"熟练 Vue2 / 3 相关生态：Axios、Vuex、Pinia\", \"熟练 React18 相关生态：NextJS、Redux、Zustand、Ahooks、Motion\", \"熟练 Uniapp 完成多端适配 以及 原生微信小程序开发\", \"熟练 Echarts 数据可视化开发 且 能够根据业务需求进行自定义扩展\", \"熟练 Ant Design、NextUI、Element UI、Vant、Naive UI、Bootstrap 等多种组件库的使用\", \"熟悉 NodeJS 相关生态：Express、NextJS、NestJS、Prisma\", \"熟悉 Python Flask 及 SQLAlchemy 对象映射（ORM）框架\", \"熟悉 Electron 跨平台桌面应用开发框架\", \"了解 Remix 全栈开发框架\", \"了解 WebPack、Vite 等打包构建工具\", \"熟悉 Spring Boot、Spring MVC、Mybatis Plus 等主流框架\", \"熟练 MySQL 关系型数据库，具备手写 SQL 及复杂查询的能力\", \"了解 Spring Cloud 微服务框架及常用的组件 Nacos、OpenFeign、Gateway\", \"熟悉 Linux 常用命令以及 Nginx 基本配置\", \"熟悉 Docker 基本命令、容器编排、镜像构建，并熟练使用可视化工具如：宝塔、1Panel 等，并有项目部署上线的经验\"], \"projects\": [{\"name\": \"ThriveX CMS 建站管理系统\", \"role\": \"全栈开发（NextJS + Spring Boot）\", \"links\": {\"api\": \"https://api.liuyuyang.net/doc.html\", \"docs\": \"https://docs.liuyuyang.net/\", \"preview\": \"https://liuyuyang.net/\", \"website\": \"https://thrivex.liuyuyang.net/\"}, \"period\": \"2023.03-至今\", \"techStack\": {\"backend\": \"Spring Boot、Mybatis Plus、MySQL、Qiniu、Swagger、Python、Flask、SQLalchemy\", \"frontend\": \"React、NextJS、TypeScript、Zustand、TailwindCSS、Scss、Next UI、Antd UI、Echarts、React Hook Form、Ahooks、百度统计API、高德地图API、Vue3、Pinia、Element UI\", \"deployment\": \"采用 Docker Compose 一键部署、采用 Nginx 实现反向代理、SSL 证书等\"}, \"highlights\": [\"【AI】采用科大讯飞AI大模型实现文章续写、优化、总结、智能问答\", \"【权限】RBAC 权限管理，动态路由、按钮权限、多用户登录\", \"【地图】采用 高德地图实现旅游足迹可视化等功能\", \"【安全】限制异地登录 及 以及多设备登录同一账号\", \"【交互】采用 TailwindCSS 实现白天、昼夜主题切换效果\", \"【适配】采用 TailwindCSS 媒体查询实现手机、平板、电脑三端适配\", \"【可视化】采用 百度统计API + Echarts 实现数据可视化\", \"【SEO】采用 NextJS 服务端渲染技术进行 SEO 优化，在 Lighthouse 中评分 100%\", \"【文件系统】同时兼容阿里云、腾讯云、华为云、七牛云、百度云等对象存储\", \"【一键部署】采用 Docker Compose 脚本实现前端、控制端、后端、数据库一键部署\", \"【自动化部署】利用 Vercel 实现高效的持续集成与自动化部署\"], \"description\": [\"ThriveX 是一个年轻、高颜值、全开源、永不收费的现代化 CMS 管理系统，项目组成是前端、控制端、后端，采用前后端分离开发式，是一个 NextJS + Spring Boot 的产物。\"], \"achievements\": [\"一个人完成产品、UI、前端、控制端、后端、数据库、测试 以及 项目部署上线\", \"项目代码全开源，截止目前在 GitHub 已经有 1867 条 Commit 记录，收获 700+ Star，156+ Fork\", \"目前已有多数用户在使用该系统，粉丝群已超千名用户\"], \"repositories\": [{\"url\": \"https://github.com/LiuYuYang01/ThriveX-Blog\", \"name\": \"前端\"}, {\"url\": \"https://github.com/LiuYuYang01/ThriveX-Admin\", \"name\": \"控制端\"}, {\"url\": \"https://github.com/LiuYuYang01/ThriveX-Server\", \"name\": \"后端\"}]}, {\"name\": \"云上校园\", \"role\": \"全栈开发（小程序 + Eggjs）\", \"period\": \"2022.12-2023.05\", \"techStack\": \"微信小程序、Vant、Vue2、Element UI、Echarts、Nodejs（Eggjs）、MySQL、Socket.io\", \"challenges\": [], \"highlights\": [\"一、通过 Echarts 搭配百度统计API实现数据可视化\", \"二、微信登录、登录状态检测\", \"三、实时通讯聊天室：支持私聊、群聊、表情、图片聊天记录存储\"], \"description\": [\"云上校园是一个专注提升大学校园生活质量与便利性的平台，打造一个集信息传播、学习辅助、就业赚取、维权举报、科技体验于一体的综合服务平台。\"], \"achievements\": \"上海市第十五届计算机应用能力大赛三等奖\", \"repositories\": []}], \"education\": {\"major\": \"软件工程\", \"degree\": \"本科\", \"period\": \"2021-2026\", \"school\": \"上海开放大学\", \"achievements\": [\"上海市计算机应用能力大赛三等奖\", \"上海开放大学创新项目奖\", \"二等奖学金\", \"计算机软件著作权\"]}, \"advantages\": [\"上海市第十五届计算机应用能力大赛 三等奖、创新项目奖\", \"GitHub 开源项目作者（ThriveX CMS 建站系统）Star 900+\", \"ThriveX CMS 建站系统 计算机软件著作权（申请中）\", \"具备项目从 0 到 1 部署上线的经验：https://liuyuyang.net/\", \"利用业余时间持续输出技术文章，目前在 CSDN 累计拥有 1700+ 粉丝\", \"熟练 Spring Boot 以及 Express、Flask 等多种后端开发语言 对前后端接口联调过程中的问题能够进行清晰定位\", \"能够独当一面，从 0 到 1 构建前端项目 且 具备完整项目设计、研发、部署、全链路问题排查能力\"], \"personalInfo\": {\"age\": \"22岁\", \"name\": \"刘宇阳\", \"title\": \"前端开发工程师\", \"avatar\": \"https://q1.qlogo.cn/g?b=qq&nk=3311118881&s=640\", \"contact\": {\"email\": \"liuyuyang1024@yeah.net\", \"phone\": \"1778811xxxx\", \"github\": \"https://github.com/LiuYuYang01\"}, \"location\": \"郑州\"}, \"workExperience\": [{\"period\": \"2024.07-至今\", \"company\": \"宁波 XXXX 数字科技有限公司\", \"position\": \"前端开发工程师\", \"responsibilities\": [\"完成日常项目的开发与迭代，高质量完成项目交付与上线\"]}, {\"period\": \"2024.05-2024.06\", \"company\": \"成都 XX 科技有限公司\", \"position\": \"前端开发工程师\", \"responsibilities\": [\"负责公司内部 Todo 系统开发与改进，采用 Electron 桌面软件开发框架\"]}]}','我的简历'),(3,'equipment','{\"list\": [{\"items\": [{\"name\": \"MacBook Air M4\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/MacBook%20Air%20M4.jpg\", \"price\": 8757, \"description\": \"发布当天就买了，目前在为我创造价值\"}, {\"name\": \"iPhone 16 Pro Max\", \"color\": \"#F6F6F8\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/iPhone16ProMax.jpg\", \"price\": 8299, \"description\": \"第一次用苹果，感觉除了流畅些，其他的都不如安卓 [:狗头]\"}, {\"name\": \"Xiaomi 7s Pro\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/Xiaomi7sPro.png\", \"price\": 2300, \"description\": \"用来学习是个不错的选择\"}, {\"name\": \"Redmi A27U 4K 显示器\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/Redmi%20A27U%204K%20%E6%98%BE%E7%A4%BA%E5%99%A8.png\", \"price\": 1399, \"description\": \"4K 显示屏性价比天花板\"}, {\"name\": \"Magic Keyboard\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/Magic%20Keyboard.jpg\", \"price\": 599, \"description\": \"习惯了用触控板，自然少不了这个\"}, {\"name\": \"洛斐小顺青春版\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E6%B4%9B%E6%96%90%E5%B0%8F%E9%A1%BA%E9%9D%92%E6%98%A5%E7%89%88.jpeg\", \"price\": 399, \"description\": \"目前我的主力键盘\"}, {\"name\": \"Keychron K3 Max\", \"color\": \"#E9E9E9\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/Keychron%20K3%20Max.jpeg\", \"price\": 379, \"description\": \"比小顺手感略差些\"}, {\"name\": \"ROG月刃无线AimPoint36k\", \"color\": \"#E9E9E9\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/ROGAimPoint36k.png\", \"price\": 319, \"description\": \"颜值、手感和续航都很 Nice，可惜没有无极滚轮功能\"}], \"category\": \"正在使用的装备\", \"description\": \"这些是我的核心生产力设备\"}, {\"items\": [{\"name\": \"MacBook Air M2\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/MacBook%20Air%20M2.png\", \"price\": 10017, \"description\": \"第四台电脑， 用了半年以 6k 价位卖给了同学， 几乎每个月亏损 1k 🥺\"}, {\"name\": \"华硕灵耀 14\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E5%8D%8E%E7%A1%95%E7%81%B5%E8%80%80%2014.png\", \"price\": 6596, \"description\": \"我的第三台电脑，我比较看重这台电脑的屏幕显示效果。可不知道为什么电脑各方面配置还不错，但经常死机，不夸张的说一天能死机最起码 5 次，只能强制重启。最终用了半年多以 4k 出掉了 😤\"}, {\"name\": \"联想拯救者 R900k\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E8%81%94%E6%83%B3%E6%8B%AF%E6%95%91%E8%80%85%20R900k.jpg\", \"price\": 9298, \"description\": \"我的第二台电脑，买来之后几乎没打过游戏，每天在教室搬来搬去 用了一年左右干脆 5k 卖掉了\"}, {\"name\": \"联想小新 14\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E8%81%94%E6%83%B3%E5%B0%8F%E6%96%B0%2014.jpg\", \"price\": 4279, \"description\": \"我的第一台电脑，用了 2 年以 2700 卖掉，还挺保值的 😌\"}, {\"name\": \"小米 14 Pro\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E5%B0%8F%E7%B1%B3%2014%20Pro.jpg\", \"price\": 4999, \"description\": \"我的第三款小米手机\"}, {\"name\": \"小米 13\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E5%B0%8F%E7%B1%B3%2013.jpg\", \"price\": 3920, \"description\": \"我的第二款小米手机\"}, {\"name\": \"小米 10 至尊纪念版\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E5%B0%8F%E7%B1%B3%2010%20%E8%87%B3%E5%B0%8A%E7%BA%AA%E5%BF%B5%E7%89%88.webp\", \"price\": 5599, \"description\": \"我的第一款小米手机，用了 2 年以 1500 元卖掉了\"}, {\"name\": \"Vivo X23\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/Vivo%20X23.jpg\", \"price\": 2100, \"description\": \"我的第一款安卓手机\"}, {\"name\": \"iPhone SE\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/iPhone%20SE.jpg\", \"price\": 0, \"description\": \"第一次用苹果 🤩\"}, {\"name\": \"HUAWEI FreeBuds SE 2\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/HUAWEI%20FreeBuds%20SE%202.png\", \"price\": 175, \"description\": \"还可以，只可惜不支持降噪和多设备连接\"}, {\"name\": \"漫步者 LOLLI3 ANC\", \"color\": \"#829887\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E6%BC%AB%E6%AD%A5%E8%80%85%20LOLLI3%20ANC.jpg\", \"price\": 469, \"description\": \"最终还是丢了 😭，以后不会再买这么贵的耳机了\"}, {\"name\": \"小度降噪耳机 Pro\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E5%B0%8F%E5%BA%A6%E9%99%8D%E5%99%AA%E8%80%B3%E6%9C%BA%20Pro.webp\", \"price\": 438, \"description\": \"丢了 😭\"}, {\"name\": \"漫步者 LolliPods plus\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E6%BC%AB%E6%AD%A5%E8%80%85%20LolliPods%20plus.jpg\", \"price\": 279, \"description\": \"丢了 😭\"}, {\"name\": \"腹灵 MK800\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E8%85%B9%E7%81%B5%20MK800.webp\", \"price\": 449, \"description\": \"做工和外观都不错，只是按压偏重适合打游戏，最终以 200 元卖给了同学\"}, {\"name\": \"RK987\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/RK987.webp\", \"price\": 273, \"description\": \"键盘进水导致部分按键失灵，但不影响打游戏，后来以 20 元送给了同学\"}, {\"name\": \"联想拯救者 M600\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E8%81%94%E6%83%B3%E6%8B%AF%E6%95%91%E8%80%85%20M600.jpg\", \"price\": 205, \"description\": \"手感还不错，只是过保就坏😠，修的话也不划算就扔掉了\"}, {\"name\": \"联想拯救者无线鼠标 M7\", \"image\": \"https://res.liuyuyang.net/thrive/equipment/%E8%81%94%E6%83%B3%E6%8B%AF%E6%95%91%E8%80%85%E6%97%A0%E7%BA%BF%E9%BC%A0%E6%A0%87%20M7.jpg\", \"price\": 199, \"description\": \"外观和手感都不错，尤其是滚轮支持无极滚动\"}], \"category\": \"以往的设备\", \"description\": \"这些设备已经退役，但它们曾经陪伴我度过了一段美好的时光\"}]}','我的设备');
/*!40000 ALTER TABLE `page_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `record`
--

DROP TABLE IF EXISTS `record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `record` (
  `id` int NOT NULL AUTO_INCREMENT,
  `content` text NOT NULL COMMENT '内容',
  `images` json DEFAULT NULL COMMENT '图片',
  `video` varchar(1000) DEFAULT NULL COMMENT '视频',
  `like_count` int NOT NULL DEFAULT '0' COMMENT '点赞数',
  `mood` varchar(16) DEFAULT NULL COMMENT '心情',
  `location` varchar(255) DEFAULT NULL COMMENT '位置',
  `top` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否置顶',
  `create_time` bigint NOT NULL COMMENT '时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `record_pk_2` (`id`),
  FULLTEXT KEY `ft_record_content` (`content`) WITH PARSER ngram
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `record`
--

LOCK TABLES `record` WRITE;
/*!40000 ALTER TABLE `record` DISABLE KEYS */;
INSERT INTO `record` VALUES (3,'心中无女人，代码自然神','[]',NULL,27,'🥰','浙江省宁波市北仑区',0,1783153776358),(4,'今天的雨好大','[]',NULL,5,'😢','浙江省宁波市北仑区',0,1783157296910);
/*!40000 ALTER TABLE `record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `record_comment`
--

DROP TABLE IF EXISTS `record_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `record_comment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `content` text NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `url` varchar(500) DEFAULT NULL,
  `record_id` int NOT NULL,
  `comment_id` int DEFAULT '0',
  `status` int DEFAULT '0',
  `create_time` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_record_id` (`record_id`),
  KEY `idx_comment_id` (`comment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `record_comment`
--

LOCK TABLES `record_comment` WRITE;
/*!40000 ALTER TABLE `record_comment` DISABLE KEYS */;
INSERT INTO `record_comment` VALUES (1,'神秘人','','测试回复','','',1,0,1,1782177871518),(4,'海绵宝宝','','测试','','',1,1,1,1782178416942),(5,'章鱼哥','','测试中','','',1,4,1,1782178436652),(6,'蟹老板','','测试','','',1,0,1,1782178848952),(7,'痞老板','','测试','','',1,0,1,1782178935780),(8,'痞老板','','是的','','',3,0,1,1783154078038);
/*!40000 ALTER TABLE `record_comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `search_log`
--

DROP TABLE IF EXISTS `search_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `search_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `keyword` varchar(100) NOT NULL COMMENT '搜索关键词',
  `create_time` bigint DEFAULT NULL COMMENT '搜索时间（毫秒时间戳）',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_keyword` (`keyword`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `swiper`
--

DROP TABLE IF EXISTS `swiper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `swiper` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `url` varchar(500) DEFAULT NULL,
  `order` int NOT NULL DEFAULT '0' COMMENT '排序，越小越靠前',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `swiper`
--

LOCK TABLES `swiper` WRITE;
/*!40000 ALTER TABLE `swiper` DISABLE KEYS */;
INSERT INTO `swiper` VALUES (1,'ThriveX 3.0 来袭，不忘初心，保持热爱','','https://bu.dusays.com/2025/08/29/68b16f22981d4.jpg','https://github.com/LiuYuYang01/ThriveX-Admin',2),(17,'ThriveX 官网全新发布 🎉',NULL,'https://bu.dusays.com/2025/01/21/678f4a609f91f.png','https://thrivex.liuyuyang.net/',1),(18,'Notidc - 本站服务器赞助商，鼎力推荐',NULL,'https://bu.dusays.com/2026/01/06/695cfb272caae.jpg','https://www.notidc.com/',3);
/*!40000 ALTER TABLE `swiper` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tag`
--

DROP TABLE IF EXISTS `tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tag` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=98 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tag`
--

LOCK TABLES `tag` WRITE;
/*!40000 ALTER TABLE `tag` DISABLE KEYS */;
INSERT INTO `tag` VALUES (3,'测试标签');
/*!40000 ALTER TABLE `tag` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `name` varchar(50) NOT NULL COMMENT '用户名称',
  `email` varchar(100) DEFAULT NULL COMMENT '用户邮箱',
  `avatar` varchar(255) DEFAULT NULL COMMENT '用户头像',
  `info` varchar(255) DEFAULT NULL COMMENT '用户介绍',
  `create_time` varchar(255) NOT NULL COMMENT '用户创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `user_pk` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'admin','e10adc3949ba59abbe56e057f20f883e','宇阳','3311118881@qq.com','https://bu.dusays.com/2024/11/17/6739adf188f64.png','ThriveX 博客管理系统作者','1723533206613');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_token`
--

DROP TABLE IF EXISTS `user_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_token` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL COMMENT '用户 ID',
  `token` text NOT NULL COMMENT '用户token',
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_token_pk_2` (`id`),
  UNIQUE KEY `user_token_pk_3` (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=164 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户 token';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_token`
--

LOCK TABLES `user_token` WRITE;
/*!40000 ALTER TABLE `user_token` DISABLE KEYS */;
INSERT INTO `user_token` VALUES (163,1,'eyJhbGciOiJIUzI1NiJ9.eyJleHAiOjE3ODQ3ODQ4OTF9.Gj0F8g3vXicSmNtOB4DBxU7tSEl9oclIC1GhJwEo-L8');
/*!40000 ALTER TABLE `user_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wall`
--

DROP TABLE IF EXISTS `wall`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wall` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT '神秘人' COMMENT '留言人名称',
  `content` varchar(255) NOT NULL COMMENT '留言内容',
  `color` varchar(100) DEFAULT '#ffe3944d' COMMENT '留言墙颜色',
  `email` varchar(100) DEFAULT NULL COMMENT '留言者邮箱',
  `cate_id` int NOT NULL,
  `status` int DEFAULT '0' COMMENT '是否审核',
  `is_choice` int NOT NULL DEFAULT '0' COMMENT '是否为精选留言',
  `create_time` bigint NOT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `wall_pk_2` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='留言墙';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wall`
--

LOCK TABLES `wall` WRITE;
/*!40000 ALTER TABLE `wall` DISABLE KEYS */;
INSERT INTO `wall` VALUES (104,'ThriveX','Hello','#fcafa24d','3311118881@qq.com',6,1,0,1729231268305),(108,'ThriveX','这是你的第一条留言','#fcafa24d','3311118881@qq.com',6,0,0,1729231268305);
/*!40000 ALTER TABLE `wall` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wall_cate`
--

DROP TABLE IF EXISTS `wall_cate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wall_cate` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL COMMENT '分类名称',
  `mark` varchar(100) NOT NULL COMMENT '分类标识',
  `order` int NOT NULL COMMENT '分类顺序',
  PRIMARY KEY (`id`),
  UNIQUE KEY `wall_cate_pk_2` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='留言分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wall_cate`
--

LOCK TABLES `wall_cate` WRITE;
/*!40000 ALTER TABLE `wall_cate` DISABLE KEYS */;
INSERT INTO `wall_cate` VALUES (1,'全部','all',1),(2,'想对我说的话','info',2),(3,'对我的建议','suggest',3),(6,'其他','other',6),(7,'精选','choice',0);
/*!40000 ALTER TABLE `wall_cate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_config`
--

DROP TABLE IF EXISTS `web_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_config` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL COMMENT '配置项名称',
  `value` json NOT NULL COMMENT '配置项值',
  `notes` varchar(255) DEFAULT NULL COMMENT '配置备注',
  PRIMARY KEY (`id`),
  UNIQUE KEY `web_page1_pk_2` (`id`),
  UNIQUE KEY `web_page1_pk_3` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='网站配置';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_config`
--

LOCK TABLES `web_config` WRITE;
/*!40000 ALTER TABLE `web_config` DISABLE KEYS */;
INSERT INTO `web_config` VALUES (1,'web','{\"icp\": \"豫ICP备2020031040号-1\", \"url\": \"https://liuyuyang.net/\", \"title\": \"ThriveX\", \"footer\": \"真诚邀请大家成为 ThriveX 博客管理系统的贡献者，一起参与项目开发，构建一个强大的博客管理系统！\", \"favicon\": \"https://bu.dusays.com/2025/12/04/6930fdfbda057.png\", \"keyword\": \"宇阳,刘宇阳,Thrive,前端,Python,Java,Thrive,ThriveX,ThriveX现代化博客管理系统\", \"subhead\": \"现代化博客管理系统\", \"create_time\": 1547568000000, \"description\": \"也许会是最好用的博客管理系统\"}','网站配置'),(2,'theme','{\"covers\": [\"https://bu.dusays.com/2026/06/23/6a3a4b33494fd.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b3969d22.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b3353158.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b57ace56.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b5bcc8ca.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b6271b47.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b65054fa.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b65199ed.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b7167564.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b79718b0.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b7e1ff2a.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b8abcd02.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4b79718b0.webp\", \"https://bu.dusays.com/2026/06/23/6a3a4ba313457.webp\"], \"social\": [{\"url\": \"https://github.com/LiuYuYang01\", \"name\": \"GitHub\"}, {\"url\": \"https://gitee.com/liu_yu_yang666\", \"name\": \"Gitee\"}, {\"url\": \"https://juejin.cn/user/3083456627092078/posts\", \"name\": \"Juejin\"}, {\"url\": \"https://blog.csdn.net/haodian666?type=blog\", \"name\": \"CSDN\"}, {\"url\": \"http://wpa.qq.com/msgrd?v=3&uin=3311118881&site=qq&menu=yes\", \"name\": \"QQ\"}], \"dark_logo\": \"https://bu.dusays.com/2024/05/03/663481106dcfd.png\", \"light_logo\": \"https://bu.dusays.com/2024/05/03/663481106e2a4.png\", \"record_info\": \"🎯 梦想做一名技术顶尖的架构师，奈何学历太低！\", \"record_name\": \"👋 Liu 宇阳\", \"swiper_text\": [\"System.out.print(\\\"欢迎使用 ThriveX 博客管理系统！\\\");\", \"print(\\\"这是一个 Nextjs + Spring Boot 的产物\\\")\"], \"reco_article\": [1, 2], \"swiper_image\": \"https://bu.dusays.com/2024/04/24/6628990012b51.jpg\", \"right_sidebar\": [\"author\", \"hotArticle\", \"newComments\", \"randomArticle\", \"runTime\", \"study\"], \"is_article_layout\": \"classics\"}','主题配置'),(3,'other','{}','其他配置'),(5,'file','{\"upload_compress_mode\": \"auto\"}','文件上传压缩策略');
/*!40000 ALTER TABLE `web_config` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-20 13:41:35

--
-- 数据库备份记录表（增量：数据库备份功能）
-- 已有部署请单独执行下面这条建表语句
--

CREATE TABLE `backup_record` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` varchar(20) NOT NULL DEFAULT 'manual' COMMENT '备份类型：manual手动/scheduled定时（预留）',
  `format` varchar(10) NOT NULL DEFAULT 'sql' COMMENT '导出格式：sql',
  `file_name` varchar(255) NOT NULL COMMENT '备份文件名',
  `size` bigint DEFAULT NULL COMMENT '文件大小（字节）',
  `checksum` varchar(64) DEFAULT NULL COMMENT '文件SHA-256校验值',
  `storage` varchar(20) NOT NULL DEFAULT 'local' COMMENT '存储位置：local本盘/第三方对象存储（预留）',
  `storage_key` varchar(500) NOT NULL COMMENT '存储key（本地为文件名）',
  `status` varchar(20) NOT NULL COMMENT '状态：running进行中/success成功/failed失败',
  `table_count` int DEFAULT NULL COMMENT '导出表数量',
  `row_total` bigint DEFAULT NULL COMMENT '导出总行数',
  `table_stats` json DEFAULT NULL COMMENT '各表行数统计',
  `duration_ms` bigint DEFAULT NULL COMMENT '耗时（毫秒）',
  `error` varchar(1000) DEFAULT NULL COMMENT '失败原因',
  `create_time` bigint NOT NULL COMMENT '创建时间（毫秒时间戳）',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='数据库备份记录';
