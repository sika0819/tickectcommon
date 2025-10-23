@echo off
chcp 65001 >nul
title 票务系统全栈开发环境

echo 🎫 启动票务系统全栈开发环境
echo ==================================

REM 检查依赖
echo 📋 检查系统依赖...

REM 检查Python虚拟环境
if not exist "ticketsaleAdmin\.venv" (
    echo ❌ Python虚拟环境不存在，请先创建虚拟环境
    echo    执行: cd ticketsaleAdmin ^&^& python -m venv .venv
    pause
    exit /b 1
)

REM 检查Node.js依赖
if not exist "ticketsale\node_modules" (
    echo ❌ 前端依赖未安装，请先安装依赖
    echo    执行: cd ticketsale ^&^& npm install
    pause
    exit /b 1
)

echo ✅ 依赖检查完成

REM 启动数据库初始化
echo 🔧 初始化数据库...
cd ticketsaleAdmin
call .venv\Scripts\python.exe create_tables.py
if errorlevel 1 (
    echo ❌ 数据库初始化失败
    pause
    exit /b 1
)
cd ..

echo ✅ 数据库初始化完成

REM 启动后端服务
echo 🚀 启动后端服务...
cd ticketsaleAdmin
start "后端服务 - Flask API" cmd /k ".venv\Scripts\python.exe app.py"
cd ..

REM 等待后端启动
echo ⏳ 等待后端服务启动...
timeout /t 3 /nobreak >nul

REM 启动前端服务
echo 🌐 启动前端开发服务器...
cd ticketsale
start "前端服务 - Taro Dev" cmd /k "npm run dev:weapp"
cd ..

echo.
echo ✅ 全栈服务启动完成!
echo.
echo 📍 服务地址:
echo    后端API: http://localhost:5000
echo    后端管理: http://localhost:5000/login (admin/Huijian003)
echo    微信登录测试: http://localhost:5000/wechat/test
echo    支付测试: http://localhost:5000/payment/test
echo.
echo 🔧 开发工具:
echo    数据库管理: pgAdmin (localhost:5432)
echo    API测试: 浏览器或Postman
echo.
echo 📚 快捷操作:
echo    停止服务: 关闭对应的命令行窗口
echo    查看日志: 检查对应的终端窗口
echo    重启服务: 关闭窗口后重新运行此脚本
echo.
echo 🎯 VS Code调试:
echo    使用 Ctrl+Shift+P 搜索 "Debug: Select and Start Debugging"
echo    选择 "🚀🌐 同时启动前后端服务" 进行调试启动
echo.

pause