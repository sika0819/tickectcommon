#!/bin/bash
# 票务系统启动脚本

echo "🎫 启动票务系统全栈开发环境"
echo "=================================="

# 检查依赖
echo "📋 检查系统依赖..."

# 检查Python虚拟环境
if [ ! -d "ticketsaleAdmin/.venv" ]; then
    echo "❌ Python虚拟环境不存在，请先创建虚拟环境"
    echo "   执行: cd ticketsaleAdmin && python -m venv .venv"
    exit 1
fi

# 检查Node.js依赖
if [ ! -d "ticketsale/node_modules" ]; then
    echo "❌ 前端依赖未安装，请先安装依赖"
    echo "   执行: cd ticketsale && npm install"
    exit 1
fi

echo "✅ 依赖检查完成"

# 启动数据库初始化
echo "🔧 初始化数据库..."
cd ticketsaleAdmin
.venv/Scripts/python.exe create_tables.py
if [ $? -ne 0 ]; then
    echo "❌ 数据库初始化失败"
    exit 1
fi
cd ..

echo "✅ 数据库初始化完成"

# 启动后端服务
echo "🚀 启动后端服务..."
cd ticketsaleAdmin
start cmd /c ".venv/Scripts/python.exe app.py"
cd ..

# 等待后端启动
echo "⏳ 等待后端服务启动..."
sleep 3

# 启动前端服务
echo "🌐 启动前端开发服务器..."
cd ticketsale
start cmd /c "npm run dev:weapp"
cd ..

echo "✅ 全栈服务启动完成!"
echo ""
echo "📍 服务地址:"
echo "   后端API: http://localhost:5000"
echo "   后端管理: http://localhost:5000/login (admin/Huijian003)"
echo "   微信登录测试: http://localhost:5000/wechat/test"
echo "   支付测试: http://localhost:5000/payment/test"
echo ""
echo "🔧 开发工具:"
echo "   数据库管理: pgAdmin (localhost:5432)"
echo "   API测试: 浏览器或Postman"
echo ""
echo "📚 快捷操作:"
echo "   停止所有服务: Ctrl+C"
echo "   查看日志: 检查对应的终端窗口"
echo "   重启服务: 关闭窗口后重新运行此脚本"

read -p "按回车键退出..."