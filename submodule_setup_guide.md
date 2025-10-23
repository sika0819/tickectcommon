#!/bin/bash
# Git Submodule 设置脚本
# 用于将现有的子目录转换为 Git Submodules

echo "🔧 Git Submodule 设置向导"
echo "==============================="

echo ""
echo "📋 当前项目结构:"
echo "tickectcommon/           # 主仓库"
echo "├── ticketsale/         # 前端项目 (需要转为submodule)"
echo "├── ticketsaleAdmin/    # 后端项目 (需要转为submodule)"
echo "└── ..."

echo ""
echo "🚀 设置步骤:"
echo ""

echo "1️⃣ 为子项目创建独立的远程仓库"
echo "   在 GitHub/GitLab 等平台创建两个新仓库:"
echo "   - ticketsale-frontend"
echo "   - ticketsale-backend"
echo ""

echo "2️⃣ 推送子项目到独立仓库"
echo "   执行以下命令 (替换为实际的仓库地址):"
echo ""
echo "   # 推送前端项目"
echo "   cd ticketsale"
echo "   git remote add origin <前端仓库地址>"
echo "   git push -u origin master"
echo "   cd .."
echo ""
echo "   # 推送后端项目"
echo "   cd ticketsaleAdmin"
echo "   git remote add origin <后端仓库地址>"
echo "   git push -u origin master"
echo "   cd .."
echo ""

echo "3️⃣ 备份当前子目录"
echo "   mkdir backup"
echo "   cp -r ticketsale backup/"
echo "   cp -r ticketsaleAdmin backup/"
echo ""

echo "4️⃣ 移除子目录并添加为submodules"
echo "   rm -rf ticketsale ticketsaleAdmin"
echo "   git submodule add <前端仓库地址> ticketsale"
echo "   git submodule add <后端仓库地址> ticketsaleAdmin"
echo ""

echo "5️⃣ 提交submodule配置"
echo "   git add ."
echo "   git commit -m \"feat: 将子项目转换为Git Submodules\""
echo ""

echo "✅ 完成后的使用方法:"
echo ""
echo "   # 克隆主仓库和所有submodules"
echo "   git clone --recursive <主仓库地址>"
echo ""
echo "   # 或者分步克隆"
echo "   git clone <主仓库地址>"
echo "   cd tickectcommon"
echo "   git submodule init"
echo "   git submodule update"
echo ""
echo "   # 更新submodules到最新版本"
echo "   git submodule update --remote"
echo ""

echo "📝 注意事项:"
echo "- 确保子项目的远程仓库已创建并可访问"
echo "- 备份重要数据以防意外丢失"
echo "- 团队成员需要了解submodule的工作方式"
echo ""

read -p "按 Enter 键继续查看自动化脚本..."

echo ""
echo "🤖 自动化设置脚本 (setup_submodules.sh):"
echo "==============================="

cat << 'EOF'
#!/bin/bash
# 自动化 Git Submodule 设置脚本

# 配置区域 - 请修改为实际的仓库地址
FRONTEND_REPO="https://github.com/your-username/ticketsale-frontend.git"
BACKEND_REPO="https://github.com/your-username/ticketsale-backend.git"
MAIN_REPO="https://github.com/your-username/tickectcommon.git"

echo "🚀 开始设置 Git Submodules..."

# 1. 为子项目添加远程仓库并推送
echo "📤 推送前端项目到远程仓库..."
cd ticketsale
git remote add origin $FRONTEND_REPO
git push -u origin master
cd ..

echo "📤 推送后端项目到远程仓库..."
cd ticketsaleAdmin  
git remote add origin $BACKEND_REPO
git push -u origin master
cd ..

# 2. 备份子目录
echo "💾 备份当前子目录..."
mkdir -p backup
cp -r ticketsale backup/ 2>/dev/null || true
cp -r ticketsaleAdmin backup/ 2>/dev/null || true

# 3. 移除子目录
echo "🗑️ 移除本地子目录..."
rm -rf ticketsale ticketsaleAdmin

# 4. 添加submodules
echo "🔗 添加 Git Submodules..."
git submodule add $FRONTEND_REPO ticketsale
git submodule add $BACKEND_REPO ticketsaleAdmin

# 5. 提交更改
echo "💾 提交 Submodule 配置..."
git add .
git commit -m "feat: 将子项目转换为Git Submodules

- ticketsale: 前端微信小程序项目
- ticketsaleAdmin: 后端Flask API项目
- 使用Git Submodules管理多仓库结构"

# 6. 推送主仓库
echo "📤 推送主仓库..."
git remote add origin $MAIN_REPO 2>/dev/null || true
git push -u origin master

echo "✅ Git Submodules 设置完成!"
echo ""
echo "📋 使用说明:"
echo "git clone --recursive $MAIN_REPO"
echo "或者:"
echo "git clone $MAIN_REPO && cd tickectcommon && git submodule init && git submodule update"

EOF

echo ""
echo "📄 将以上脚本保存为 setup_submodules.sh 并执行:"
echo "chmod +x setup_submodules.sh"
echo "./setup_submodules.sh"