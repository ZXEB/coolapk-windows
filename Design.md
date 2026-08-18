# 酷安官方风格 (Coolapk Official Design)

## Overview
桌面客户端视觉遵循酷安官方 App 风格：以品牌蓝为主色，白/浅灰分级背景，简洁无衬线文字体系，强调信息密度与浏览效率。整体气质清爽、克制、贴近官方原生体验。

## Colors
- **Primary** (#5099FF)：酷安蓝 —— 激活态、按钮、链接、Tab 下划线
- **Primary Light** (#EBF3FF)：浅蓝背景、选中项背景、标签底色
- **Accent** (#FF9D00)：橙色 —— 评分、热门、高亮内容
- **Background** (#F6F7F9)：页面浅灰背景
- **Surface** (#FFFFFF)：卡片、面板、顶栏
- **Surface Raised** (#F2F3F5)：悬停、按压、输入框底
- **Border** (#E8E9EB)：hairline 分隔与卡片描边
- **Text Primary** (#1A1A1A)：主文本
- **Text Secondary** (#666666)：说明与次要信息
- **Text Muted** (#999999)：时间戳、元数据
- **Success/Error/Warning**：#00AA4A / #F44336 / #FF9500

## Typography
- 统一使用系统无衬线字体（Windows: Microsoft YaHei / Segoe UI）保证中文渲染与离线可用
- 标题：700/600 字重，正文：400 字重
- 动态卡片：用户名 600、正文 400、时间/设备 12px 灰

## Components
- **导航栏**：左侧 210px 白色栏，蓝色激活高亮与圆角选中底，品牌标识「酷」蓝色圆角方块
- **动态卡片**：白色圆角卡片 + hairline 描边，悬停轻微浮起阴影；头像 38px，用户名黑、时间与设备灰色；正文最多 6 行；图片九宫格 4px 间隙；底部点赞/评论/转发/收藏计数
- **Tab 栏**：蓝色下划线，未选中灰色，等分铺满
- **按钮**：填充蓝底白字、圆角 6px；次要按钮描边透明底
- **应用列表**：56px 图标、"评分/大小/分类/下载量"信息行、右侧蓝色「安装」胶囊按钮
- **搜索**：类型胶囊（动态/应用/用户/话题/看看号），蓝色选中态

## API
所有页面数据来自 `api.coolapk.com` / `api2.coolapk.com` 的 v6 接口，见 `lib/logic/network/`。