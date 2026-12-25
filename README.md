# Minimal iOS App

一个最小的 SwiftUI iOS 应用，用 **GitHub Actions 的 macOS 构建机**编译成未签名 IPA，再用 **SideStore** 安装到 iPhone 上。不需要 Mac，也不需要苹果开发者年费。

- 仓库：<https://github.com/ShengYULAN/minimal-ios-app>
- 最低系统：iOS 16.0
- Bundle ID：`com.shengyulan.helloiso`
- 构建产物：`HelloiOS-unsigned-ipa`（GitHub Actions Artifact，里面是 `HelloiOS-unsigned.ipa`）

## 1. 等 GitHub Actions 构建

仓库每次推送到 `main` 都会自动运行 **Build unsigned IPA**。也可以在 Actions 页面手动点 **Run workflow**。

打开最新一次运行，等它变绿后，在页面底部 **Artifacts** 下载：

```text
HelloiOS-unsigned-ipa
```

下载后解压，得到：

```text
HelloiOS-unsigned.ipa
```

## 2. 在 Windows 上安装 SideStore（只需一次）

在 R9000P 上操作：

1. 安装 **iTunes**（建议从 Apple 官网下载，iLoader 需要它的 USB 驱动）。
2. 安装 **iLoader**：<https://iloader.app>
   - 用 USB 线连接 iPhone，手机上点「信任」。
   - 在 iLoader 里用你的 Apple ID 登录。
   - 选择安装 **SideStore**，让 iLoader 自动导入证书并放置配对文件。
3. iPhone 上从 App Store 安装 **LocalDevVPN**，打开并连接。
4. iPhone 设置里打开 **开发者模式**：
   - 设置 → 隐私与安全性 → 开发者模式 → 打开并重启。
   - 如果出现「不受信任的开发者」，到 设置 → 通用 → VPN 与设备管理 里信任你的 Apple ID。
5. 打开 **SideStore**，用同一个 Apple ID 登录。

SideStore 官方安装前置条件：<https://docs.sidestore.io/docs/installation/prerequisites>

## 3. 安装应用

1. 确保 iPhone 上的 **LocalDevVPN 已连接**。
2. 把 `HelloiOS-unsigned.ipa` 传到 iPhone（AirDrop、iCloud Drive、微信文件传输助手等）。
3. 在 SideStore 里点右上角「+」，选择这个 IPA。
4. 等待 SideStore 用你的免费 Apple ID 重新签名并安装。
5. 回到桌面，打开 **Hello iOS**。

## 4. 免费 Apple ID 的限制

- 签名 **7 天**过期；过期前打开 LocalDevVPN，在 SideStore 的「我的应用」里点刷新。
- 同时最多 **3 个 App**（SideStore 自己占 1 个）。
- 每周最多安装 **10 个不同的 App ID**。
- 不能上架 App Store、不能用 TestFlight；部分需要付费开发者账号的能力（如推送）不可用。

详见 SideStore 官方 FAQ：<https://docs.sidestore.io/zh/docs/faq>

## 5. 改代码后怎么重新构建

把修改推到 `main`，等 Actions 重新变绿，再下载新的 `HelloiOS-unsigned.ipa` 覆盖安装即可。

如果安装时提示 Bundle ID 冲突，把 `HelloiOS.xcodeproj/project.pbxproj` 里的

```text
PRODUCT_BUNDLE_IDENTIFIER = com.shengyulan.helloiso;
```

改成你自己的唯一 ID，再推送。

## 工程结构

```text
HelloiOS/
  HelloiOSApp.swift        SwiftUI 入口
  ContentView.swift        首页：标题 + 计数器按钮
HelloiOS.xcodeproj/        Xcode 工程
.github/workflows/
  build-ipa.yml            macOS 构建 + 打包未签名 IPA
```
