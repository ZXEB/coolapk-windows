# 酷安 · Coolapk for Windows

一个基于 Flutter 的酷安桌面客户端（Windows / Linux / macOS），遵循酷安官方视觉风格。

## 功能

- **首页**：推荐 / 热榜 / 精选 / 问答 四个信息流（分页加载）
- **应用**：酷安应用市场热榜，点击查看应用详情
- **酷图**：高清图片流
- **搜索**：支持动态 / 应用 / 用户 / 话题 / 看看号 多类型搜索
- **动态详情**：正文、图片墙与楼层回复展开
- **设置**：设备指纹与登录 Cookie 配置

## 运行

```bash
flutter pub get
flutter run -d windows
```

## CI 构建

`.github/workflows/build-windows.yml` 在推送 `main` 分支或打 `v*` tag 时自动构建并上传 Windows Release 产物。

## 技术说明

- 通过酷安公开接口（`api.coolapk.com` / `api2.coolapk.com`）匿名访问数据
- 头部签名采用 `X-App-Token`（TokenV2 算法），由 `lib/logic/utils/token_util.dart` 生成
- 数据仅用于学习交流，版权归酷安（Coolapk）所有