# Git Submodule 设置脚本 (PowerShell 版本)
# 用于将现有的子目录转换为 Git Submodules

param(
    [string]$FrontendRepo = "git@github.com:sika0819/ticketsale.git",
    [string]$BackendRepo = "git@github.com:sika0819/ticketsaleServer.git", 
    [string]$MainRepo = "git@github.com:sika0819/tickectcommon.git"
)

Write-Host "🔧 Git Submodule 设置向导" -ForegroundColor Green
Write-Host "==============================="

Write-Host ""
Write-Host "📋 当前项目结构:" -ForegroundColor Cyan
Write-Host "tickectcommon/           # 主仓库"
Write-Host "├── ticketsale/         # 前端项目 (需要转为submodule)"
Write-Host "├── ticketsaleAdmin/    # 后端项目 (需要转为submodule)"
Write-Host "└── ..."

Write-Host ""
Write-Host "⚠️ 重要提醒:" -ForegroundColor Yellow
Write-Host "1. 请先在 GitHub/GitLab 创建独立的远程仓库"
Write-Host "2. 建议备份重要数据"
Write-Host "3. 确保网络连接正常"

Write-Host ""
$continue = Read-Host "是否继续? (y/N)"
if ($continue -ne "y" -and $continue -ne "Y") {
    Write-Host "操作已取消" -ForegroundColor Red
    exit
}

try {
    Write-Host ""
    Write-Host "🚀 开始设置 Git Submodules..." -ForegroundColor Green

    # 检查子项目是否存在
    if (-not (Test-Path "ticketsale") -or -not (Test-Path "ticketsaleAdmin")) {
        Write-Host "❌ 未找到子项目目录，请确认当前在正确的目录中" -ForegroundColor Red
        exit 1
    }

    # 1. 为子项目添加远程仓库并推送 (如果提供了仓库地址)
    if ($FrontendRepo -ne "https://github.com/your-username/ticketsale-frontend.git") {
        Write-Host "📤 设置前端项目远程仓库..." -ForegroundColor Blue
        Set-Location ticketsale
        
        # 检查是否已有远程仓库
        $remotes = git remote
        if ($remotes -notcontains "origin") {
            git remote add origin $FrontendRepo
            Write-Host "✅ 前端远程仓库已添加" -ForegroundColor Green
        }
        else {
            Write-Host "ℹ️ 前端项目已有远程仓库" -ForegroundColor Yellow
        }
        
        Set-Location ..
    }

    if ($BackendRepo -ne "https://github.com/your-username/ticketsale-backend.git") {
        Write-Host "📤 设置后端项目远程仓库..." -ForegroundColor Blue
        Set-Location ticketsaleAdmin
        
        # 检查是否已有远程仓库
        $remotes = git remote
        if ($remotes -notcontains "origin") {
            git remote add origin $BackendRepo
            Write-Host "✅ 后端远程仓库已添加" -ForegroundColor Green
        }
        else {
            Write-Host "ℹ️ 后端项目已有远程仓库" -ForegroundColor Yellow
        }
        
        Set-Location ..
    }

    # 2. 创建备份
    Write-Host "💾 创建备份..." -ForegroundColor Blue
    if (-not (Test-Path "backup")) {
        New-Item -ItemType Directory -Path "backup" | Out-Null
    }
    
    # 备份子目录（如果还不存在备份）
    if (-not (Test-Path "backup\ticketsale")) {
        Copy-Item -Recurse -Path "ticketsale" -Destination "backup\ticketsale"
        Write-Host "✅ 前端项目已备份" -ForegroundColor Green
    }
    
    if (-not (Test-Path "backup\ticketsaleAdmin")) {
        Copy-Item -Recurse -Path "ticketsaleAdmin" -Destination "backup\ticketsaleAdmin"  
        Write-Host "✅ 后端项目已备份" -ForegroundColor Green
    }

    # 3. 添加主仓库文件并提交当前状态
    Write-Host "💾 提交主仓库当前状态..." -ForegroundColor Blue
    git add README.md .gitignore submodule_setup_guide.md setup_submodules.ps1
    git commit -m "docs: 添加项目文档和submodule设置脚本

- 添加主仓库README说明
- 添加Git submodule设置指南
- 准备转换子项目为submodules"

    Write-Host ""
    Write-Host "✅ 基础设置完成!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📋 下一步操作:" -ForegroundColor Cyan
    Write-Host "1. 在 GitHub/GitLab 创建两个新仓库:"
    Write-Host "   - ticketsale-frontend"  
    Write-Host "   - ticketsale-backend"
    Write-Host ""
    Write-Host "2. 推送子项目到远程仓库:"
    Write-Host "   cd ticketsale"
    Write-Host "   git remote add origin <前端仓库地址>"
    Write-Host "   git push -u origin master"
    Write-Host "   cd .."
    Write-Host ""
    Write-Host "   cd ticketsaleAdmin"
    Write-Host "   git remote add origin <后端仓库地址>"  
    Write-Host "   git push -u origin master"
    Write-Host "   cd .."
    Write-Host ""
    Write-Host "3. 运行完整转换:"
    Write-Host "   .\setup_submodules.ps1 -FrontendRepo <前端仓库地址> -BackendRepo <后端仓库地址> -MainRepo <主仓库地址>"
    Write-Host ""
    Write-Host "📄 详细说明请参考: submodule_setup_guide.md" -ForegroundColor Yellow

}
catch {
    Write-Host "❌ 设置过程中出现错误: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "💾 数据已备份在 backup/ 目录中" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "🔧 当前 Git 状态:" -ForegroundColor Cyan
git status --short