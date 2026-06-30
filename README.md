# Doubao Stealth Hider (豆包悬浮窗隐身守护神)

> 🤫 一个专为 macOS 打造的极简后台服务，让你在会议投屏、屏幕共享时，彻底隐藏豆包的录音悬浮窗，优雅地保护个人隐私。

## 📖 简介

在使用豆包 APP（Mac 版）进行会议记录时，系统会强制在屏幕上显示一个“记录中”的悬浮球。如果在腾讯会议、Zoom 等软件中共享全屏，这个悬浮球暴露在同事和客户面前会非常尴尬。

**Doubao Stealth Hider** 完美解决了这个痛点。它作为一个底层的 macOS `LaunchAgent`（开机自启守护进程）静默运行，一旦侦测到豆包悬浮窗出现，会瞬间（毫秒级）将其移出屏幕可视范围。

* 零感体验：开机自启，平时不占任何 CPU 和内存。
* 安全可靠：不注入、不修改豆包 APP 源码，仅利用 macOS 原生 Accessibility API 调整窗口坐标。

## ✨ 特性

- [x] **自动化部署**：提供一键安装脚本 `install.sh`。
- [x] **底层守护**：注册为 macOS 原生 `LaunchAgent` 服务。
- [x] **非侵入式**：通过 AppleScript 动态干预窗口位置，不怕 APP 升级。
- [x] **版本管理**：目前处于 v1.2 (Edge-hide mode) 稳定版。

## 🛠️ 安装指南

只需两步，即可部署完毕：

### 1. 执行一键安装脚本

将本项目克隆或下载到本地，打开终端（Terminal），进入项目目录并执行安装脚本：

```bash
cd Doubao_Hider_Tool
chmod +x install.sh
./install.sh
```
*(脚本会自动检测 Python 环境，并将核心代码移动至隐藏的安全目录 `~/.doubao_hider/`)*

### 2. 授予辅助功能权限（⚠️ 核心步骤）

安装完成后，由于脚本需要接管窗口位置：
1. 请随意开启一次豆包的“会议录制”功能。
2. 此时 macOS 会弹出权限请求提示（例如要求 Python 或 osascript 控制系统）。
3. 请前往 **系统设置 -> 隐私与安全性 -> 辅助功能**，为弹出的程序打勾。

> 注：权限只需授权一次，此后重启电脑也无需再次授权。

## ⚙️ 后期维护

**查看后台日志：**
```bash
cat ~/.doubao_hider/out.log
```

**卸载服务：**
如果您不需要该功能了，请在终端执行：
```bash
launchctl unload ~/Library/LaunchAgents/com.stealth.doubao.hider.plist
rm ~/Library/LaunchAgents/com.stealth.doubao.hider.plist
rm -rf ~/.doubao_hider
```

## 📝 TODO (后续开源计划)
- [ ] 增加顶部菜单栏 (Menu Bar) 图标控制开关。
- [ ] 增加对其他 AI 录音软件（如飞书妙记、钉钉闪记）的支持。
- [ ] 适配 Windows 系统。
