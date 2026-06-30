import subprocess
import time
import sys

VERSION = "v1.2 (Reverted to edge-hide mode)"

APPLESCRIPT = """
tell application "System Events"
    set out to ""
    set doubaoProcs to every process whose name contains "Doubao" or name contains "豆包"
    repeat with p in doubaoProcs
        tell p
            set allWindows to every window
            repeat with w in allWindows
                try
                    set wSize to size of w
                    set wPos to position of w
                    set wName to name of w
                    if wName is missing value then set wName to "无标题"
                    
                    if (item 2 of wSize < 250) then
                        -- 恢复到上一版本：移出屏幕左侧边缘（-5000, -5000）
                        if (item 1 of wPos > -1000) then
                            set position of w to {-5000, -5000}
                            set out to out & " -> Moved to -5000, -5000\\n"
                        end if
                    end if
                end try
            end repeat
        end tell
    end repeat
    return out
end tell
"""

import os

def hide_floating_window():
    try:
        result = subprocess.run(["osascript", "-e", APPLESCRIPT], check=True, capture_output=True, text=True)
        out = result.stdout.strip()
        if out:
            print(f"[{time.strftime('%H:%M:%S')}] {out}")
            log_path = os.path.expanduser("~/.doubao_hider/out.log")
            with open(log_path, "a", encoding="utf-8") as f:
                f.write(f"[{time.strftime('%H:%M:%S')}] {out}\\n")
    except subprocess.CalledProcessError as e:
        if "System Events" in str(e.stderr):
            print("❌ 错误：需要授予终端（或 Python）在『系统设置 -> 隐私与安全性 -> 辅助功能』中的权限。")
            sys.exit(1)

def main():
    print(f"🚀 豆包悬浮窗隐藏脚本已启动... (版本: {VERSION})")
    print("👀 正在后台监测豆包悬浮窗，如果出现将会自动将其移出屏幕外...")
    print("提示：请保持此窗口打开。按 Ctrl+C 可以退出监测。")
    
    try:
        while True:
            hide_floating_window()
            time.sleep(1) # 每秒检测一次
    except KeyboardInterrupt:
        print("\\n👋 脚本已停止。")

if __name__ == "__main__":
    main()
