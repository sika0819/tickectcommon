#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
API环境配置测试脚本
验证前后端环境配置是否正确
"""

import json
import requests
import os
import sys
from pathlib import Path

def test_backend_api():
    """测试后端API"""
    print("🚀 测试后端API...")
    
    base_url = "http://127.0.0.1:5000"
    
    # 测试基本连接
    try:
        response = requests.get(f"{base_url}/api/concerts", timeout=5)
        if response.status_code == 200:
            print(f"✅ 后端API连接成功: {base_url}/api")
            return True
        else:
            print(f"⚠️ 后端API响应异常: {response.status_code}")
            return False
    except requests.exceptions.RequestException as e:
        print(f"❌ 后端API连接失败: {e}")
        return False

def test_frontend_config():
    """测试前端配置"""
    print("🌐 检查前端配置...")
    
    config_file = Path(__file__).parent / "ticketsale" / "config" / "index.ts"
    
    if not config_file.exists():
        print("❌ 前端配置文件不存在")
        return False
    
    # 读取配置文件
    with open(config_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # 检查配置内容
    if "process.env.NODE_ENV === 'development'" in content:
        print("✅ 前端环境切换配置正确")
        
        if "http://127.0.0.1:5000/api" in content:
            print("✅ 开发环境API地址配置正确")
        
        if "https://test.3fenban.com/api" in content:
            print("✅ 生产环境API地址配置正确")
            
        return True
    else:
        print("❌ 前端环境切换配置缺失")
        return False

def test_api_config_utility():
    """测试API配置工具类"""
    print("🔧 检查API配置工具类...")
    
    api_config_file = Path(__file__).parent / "ticketsale" / "src" / "utils" / "apiConfig.ts"
    
    if not api_config_file.exists():
        print("❌ API配置工具类不存在")
        return False
    
    with open(api_config_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    checks = [
        ("getCurrentEnvironment", "环境检测函数"),
        ("getApiConfig", "API配置获取函数"),
        ("ENV_CONFIG", "环境配置对象"),
        ("development", "开发环境配置"),
        ("production", "生产环境配置"),
        ("127.0.0.1", "本地API地址"),
        ("test.3fenban.com", "线上API地址")
    ]
    
    for check, desc in checks:
        if check in content:
            print(f"✅ {desc}配置正确")
        else:
            print(f"❌ {desc}配置缺失")
            return False
    
    return True

def test_wx_auth_integration():
    """测试微信认证集成"""
    print("📱 检查微信认证集成...")
    
    wx_auth_file = Path(__file__).parent / "ticketsale" / "src" / "utils" / "wxAuth.ts"
    
    if not wx_auth_file.exists():
        print("❌ 微信认证文件不存在")
        return False
    
    with open(wx_auth_file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    if "getApiConfig" in content and "apiConfig.baseUrl" in content:
        print("✅ 微信认证已集成API配置")
        return True
    else:
        print("❌ 微信认证未集成API配置")
        return False

def show_environment_info():
    """显示环境信息"""
    print("\n" + "=" * 50)
    print("🌐 环境信息总结")
    print("=" * 50)
    
    print("📍 当前目录:", os.getcwd())
    print("🐍 Python版本:", sys.version.split()[0])
    
    # 模拟不同NODE_ENV的配置结果
    print("\n🔄 环境配置模拟:")
    print("开发环境 (NODE_ENV=development):")
    print("  └─ API地址: http://127.0.0.1:5000/api")
    print("  └─ 超时时间: 15000ms")
    print("  └─ 重试次数: 1")
    
    print("生产环境 (NODE_ENV=production 或 未设置):")
    print("  └─ API地址: https://test.3fenban.com/api")
    print("  └─ 超时时间: 10000ms")
    print("  └─ 重试次数: 3")

def main():
    """主测试函数"""
    print("🔍 API环境配置验证")
    print("=" * 50)
    
    results = []
    
    # 测试后端
    results.append(test_backend_api())
    
    # 测试前端配置
    results.append(test_frontend_config())
    
    # 测试工具类
    results.append(test_api_config_utility())
    
    # 测试微信集成
    results.append(test_wx_auth_integration())
    
    # 显示环境信息
    show_environment_info()
    
    # 总结
    print("\n" + "=" * 50)
    passed = sum(results)
    total = len(results)
    
    if passed == total:
        print("✅ 所有检查通过！API环境配置正确")
        print("\n🚀 可以使用的测试页面:")
        print("  • API环境测试: http://localhost:5000/api/test")
        print("  • 微信登录测试: http://localhost:5000/wechat/test")
        print("\n📚 配置说明文档: API_ENVIRONMENT_GUIDE.md")
        return True
    else:
        print(f"❌ 检查失败: {passed}/{total} 项通过")
        print("请查看上述错误信息并修复配置")
        return False

if __name__ == "__main__":
    success = main()
    sys.exit(0 if success else 1)