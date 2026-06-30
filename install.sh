#!/bin/bash

# 豆包悬浮窗隐藏工具 - 自动化安装脚本

echo "🚀 开始安装豆包悬浮窗隐藏服务..."

# 1. 创建隐藏目录并拷贝脚本
TARGET_DIR="$HOME/.doubao_hider"
mkdir -p "$TARGET_DIR"
cp ./hide_doubao.py "$TARGET_DIR/hide_doubao.py"
echo "✅ 核心脚本已复制到 $TARGET_DIR"

# 2. 找到本机的 python3 路径
PYTHON_PATH=$(which python3)
if [ -z "$PYTHON_PATH" ]; then
    echo "❌ 错误: 未在系统中找到 python3 环境，请先安装 Python3。"
    exit 1
fi

# 3. 动态生成 plist 配置文件
PLIST_PATH="$HOME/Library/LaunchAgents/com.stealth.doubao.hider.plist"

cat > "$PLIST_PATH" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.stealth.doubao.hider</string>
    <key>ProgramArguments</key>
    <array>
        <string>$PYTHON_PATH</string>
        <string>$TARGET_DIR/hide_doubao.py</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardErrorPath</key>
    <string>$TARGET_DIR/error.log</string>
    <key>StandardOutPath</key>
    <string>$TARGET_DIR/out.log</string>
</dict>
</plist>
EOF

echo "✅ 系统启动项配置文件已生成: $PLIST_PATH"

# 4. 重新加载服务
launchctl unload "$PLIST_PATH" 2>/dev/null || true
launchctl load "$PLIST_PATH"
echo "✅ 后台服务已成功启动！"

echo "----------------------------------------"
echo "🎉 安装完成！"
echo "⚠️  注意: 当您第一次开启豆包录音时，macOS 可能会弹出【辅助功能】权限申请。"
echo "⚠️  请务必前往系统设置 -> 隐私与安全性 -> 辅助功能，为弹出的程序（Python 或 osascript）打勾！"
echo "----------------------------------------"
