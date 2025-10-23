# 本地 Git Submodule 演示脚本
# 在本地创建裸仓库来演示submodule结构

Write-Host "🔧 本地 Git Submodule 演示" -ForegroundColor Green
Write-Host "==============================="

$baseDir = "D:\Work\tickectcommon"
$demoDir = "D:\Work\git_demo"

try {
    # 创建演示目录
    Write-Host "📁 创建演示环境..." -ForegroundColor Blue
    if (Test-Path $demoDir) {
        Remove-Item -Recurse -Force $demoDir
    }
    New-Item -ItemType Directory -Path $demoDir | Out-Null
    New-Item -ItemType Directory -Path "$demoDir\repos" | Out-Null
    
    # 创建裸仓库作为"远程"仓库
    Write-Host "🗄️ 创建本地裸仓库 (模拟远程仓库)..." -ForegroundColor Blue
    
    Set-Location "$demoDir\repos"
    
    # 前端裸仓库
    git init --bare ticketsale-frontend.git | Out-Null
    Write-Host "✅ 前端裸仓库创建完成"
    
    # 后端裸仓库  
    git init --bare ticketsale-backend.git | Out-Null
    Write-Host "✅ 后端裸仓库创建完成"
    
    # 主仓库裸仓库
    git init --bare tickectcommon-main.git | Out-Null
    Write-Host "✅ 主仓库裸仓库创建完成"
    
    Set-Location $baseDir
    
    # 推送子项目到裸仓库
    Write-Host "📤 推送前端项目..." -ForegroundColor Blue
    Set-Location ticketsale
    git remote remove origin 2>$null
    git remote add origin "$demoDir\repos\ticketsale-frontend.git"
    git push -u origin master | Out-Null
    Write-Host "✅ 前端项目推送完成"
    
    Set-Location ..\ticketsaleAdmin
    Write-Host "📤 推送后端项目..." -ForegroundColor Blue
    git remote remove origin 2>$null  
    git remote add origin "$demoDir\repos\ticketsale-backend.git"
    git push -u origin master | Out-Null
    Write-Host "✅ 后端项目推送完成"
    
    Set-Location ..
    
    # 推送主仓库
    Write-Host "📤 推送主仓库..." -ForegroundColor Blue
    git remote remove origin 2>$null
    git remote add origin "$demoDir\repos\tickectcommon-main.git" 
    git push -u origin master | Out-Null
    Write-Host "✅ 主仓库推送完成"
    
    # 创建工作目录来演示submodule
    Write-Host "🏗️ 创建 Submodule 演示..." -ForegroundColor Blue
    Set-Location $demoDir
    New-Item -ItemType Directory -Path "work" | Out-Null
    Set-Location work
    
    # 克隆主仓库
    git clone "$demoDir\repos\tickectcommon-main.git" tickectcommon-with-submodules | Out-Null
    Set-Location tickectcommon-with-submodules
    
    # 备份并移除当前子目录
    if (Test-Path "ticketsale") {
        Remove-Item -Recurse -Force ticketsale
    }
    if (Test-Path "ticketsaleAdmin") {
        Remove-Item -Recurse -Force ticketsaleAdmin  
    }
    
    # 添加submodules
    Write-Host "🔗 添加前端 Submodule..." -ForegroundColor Blue
    git submodule add "$demoDir\repos\ticketsale-frontend.git" ticketsale | Out-Null
    
    Write-Host "🔗 添加后端 Submodule..." -ForegroundColor Blue
    git submodule add "$demoDir\repos\ticketsale-backend.git" ticketsaleAdmin | Out-Null
    
    # 提交submodule配置
    git add . | Out-Null
    git commit -m "feat: 添加Git Submodules

- ticketsale: 前端微信小程序项目  
- ticketsaleAdmin: 后端Flask API项目" | Out-Null
    
    git push origin master | Out-Null
    
    Write-Host ""
    Write-Host "✅ Git Submodule 演示环境创建完成!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📍 演示目录结构:" -ForegroundColor Cyan
    Write-Host "📂 $demoDir"
    Write-Host "├── repos/                    # 模拟的远程仓库"
    Write-Host "│   ├── ticketsale-frontend.git"
    Write-Host "│   ├── ticketsale-backend.git" 
    Write-Host "│   └── tickectcommon-main.git"
    Write-Host "└── work/"
    Write-Host "    └── tickectcommon-with-submodules/  # 使用submodules的项目"
    Write-Host "        ├── ticketsale/           # Submodule"
    Write-Host "        ├── ticketsaleAdmin/      # Submodule" 
    Write-Host "        └── .gitmodules          # Submodule 配置"
    
    Write-Host ""
    Write-Host "🧪 测试 Submodule 功能:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "# 查看submodule状态"
    git submodule status
    Write-Host ""
    Write-Host "# 查看.gitmodules文件"
    Get-Content .gitmodules
    
    Write-Host ""
    Write-Host "📋 常用 Submodule 命令:" -ForegroundColor Cyan
    Write-Host "git submodule status          # 查看submodule状态"
    Write-Host "git submodule update          # 更新submodules到指定commit"
    Write-Host "git submodule update --remote # 更新submodules到最新版本"
    Write-Host "git submodule foreach 'git pull origin master'  # 更新所有submodules"
    
    Write-Host ""
    Write-Host "🔄 克隆包含submodules的项目:" -ForegroundColor Cyan
    Write-Host "git clone --recursive <repo-url>  # 一次性克隆所有内容"
    Write-Host "# 或者"
    Write-Host "git clone <repo-url>"
    Write-Host "cd project"
    Write-Host "git submodule init"
    Write-Host "git submodule update"
    
    Set-Location $baseDir
    
}
catch {
    Write-Host "❌ 演示创建失败: $($_.Exception.Message)" -ForegroundColor Red
    Set-Location $baseDir
}

Write-Host ""
Write-Host "📄 更多信息请查看: submodule_setup_guide.md" -ForegroundColor Yellow