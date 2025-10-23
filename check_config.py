#!/usr/bin/env python3
"""
VS Code 配置验证脚本
检查开发环境是否正确配置
"""

import os
import json
import sys
from pathlib import Path

def check_file_exists(file_path, description):
    """检查文件是否存在"""
    if os.path.exists(file_path):
        print(f"✅ {description}: {file_path}")
        return True
    else:
        print(f"❌ {description}: {file_path}")
        return False

def check_json_file(file_path, description):
    """检查JSON文件是否有效"""
    if not os.path.exists(file_path):
        print(f"❌ {description}: 文件不存在 - {file_path}")
        return False
    
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            json.load(f)
        print(f"✅ {description}: 配置有效 - {file_path}")
        return True
    except json.JSONDecodeError as e:
        print(f"❌ {description}: JSON格式错误 - {file_path}")
        print(f"   错误信息: {e}")
        return False

def main():
    print("🔍 VS Code 开发环境配置检查")
    print("=" * 50)
    
    base_dir = Path(__file__).parent
    issues = []
    
    # 1. 检查VS Code配置文件
    print("\n📁 VS Code配置文件检查:")
    vscode_dir = base_dir / ".vscode"
    
    config_files = [
        (vscode_dir / "launch.json", "启动配置文件"),
        (vscode_dir / "tasks.json", "任务配置文件"),
        (vscode_dir / "settings.json", "工作区设置文件")
    ]
    
    for file_path, desc in config_files:
        if not check_json_file(str(file_path), desc):
            issues.append(f"缺失或损坏: {desc}")
    
    # 2. 检查Python环境
    print("\n🐍 Python环境检查:")
    python_files = [
        (base_dir / "ticketsaleAdmin" / ".venv", "Python虚拟环境"),
        (base_dir / "ticketsaleAdmin" / "app.py", "Flask应用主文件"),
        (base_dir / "ticketsaleAdmin" / "config.py", "配置文件"),
        (base_dir / "ticketsaleAdmin" / "requirements.txt", "Python依赖文件")
    ]
    
    for file_path, desc in python_files:
        if not check_file_exists(str(file_path), desc):
            issues.append(f"缺失: {desc}")
    
    # 3. 检查前端环境
    print("\n🌐 前端环境检查:")
    frontend_files = [
        (base_dir / "ticketsale" / "package.json", "前端包配置文件"),
        (base_dir / "ticketsale" / "node_modules", "前端依赖目录"),
        (base_dir / "ticketsale" / "src", "前端源码目录"),
        (base_dir / "ticketsale" / "config" / "index.ts", "前端配置文件")
    ]
    
    for file_path, desc in frontend_files:
        if not check_file_exists(str(file_path), desc):
            issues.append(f"缺失: {desc}")
    
    # 4. 检查启动脚本
    print("\n📜 启动脚本检查:")
    script_files = [
        (base_dir / "start_dev.bat", "Windows启动脚本"),
        (base_dir / "start_dev.sh", "Linux/Mac启动脚本")
    ]
    
    for file_path, desc in script_files:
        check_file_exists(str(file_path), desc)
    
    # 5. 检查文档文件
    print("\n📚 文档文件检查:")
    doc_files = [
        (base_dir / "VSCODE_SETUP.md", "VS Code设置说明文档"),
        (base_dir / "ticketsaleAdmin" / "WECHAT_LOGIN_GUIDE.md", "微信登录功能文档")
    ]
    
    for file_path, desc in doc_files:
        check_file_exists(str(file_path), desc)
    
    # 6. 检查核心功能文件
    print("\n🔧 核心功能文件检查:")
    core_files = [
        (base_dir / "ticketsaleAdmin" / "test_wechat_login.py", "微信登录测试文件"),
        (base_dir / "ticketsale" / "src" / "utils" / "wxAuth.ts", "微信认证工具类"),
        (base_dir / "ticketsale" / "src" / "pages" / "mine" / "index.vue", "用户页面")
    ]
    
    for file_path, desc in core_files:
        check_file_exists(str(file_path), desc)
    
    # 总结
    print("\n" + "=" * 50)
    if issues:
        print("❌ 发现以下问题:")
        for issue in issues:
            print(f"   • {issue}")
        print(f"\n请解决上述 {len(issues)} 个问题后重新运行检查")
        return False
    else:
        print("✅ 所有检查通过！开发环境配置正确")
        print("\n🚀 可以使用以下方式启动开发环境:")
        print("   • VS Code: 按F5选择 '🚀🌐 同时启动前后端服务'")
        print("   • 命令行: 运行 start_dev.bat (Windows) 或 ./start_dev.sh (Linux/Mac)")
        return True

if __name__ == "__main__":
    success = main()
    sys.exit(0 if success else 1)