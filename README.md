# 🎫 Ticket Sale System - 演出票务系统

这是一个完整的演出票务系统，包含微信小程序前端和Flask后端。

## 📁 项目结构

```
tickectcommon/                 # 主仓库
├── ticketsale/               # 前端子模块 (Taro + Vue3 微信小程序)
├── ticketsaleAdmin/          # 后端子模块 (Flask + PostgreSQL)
├── docs/                     # 项目文档
├── scripts/                  # 部署和工具脚本
└── README.md                 # 项目说明
```

## 🚀 快速开始

### 1. 克隆项目和子模块

```bash
git clone <main-repo-url>
cd tickectcommon
git submodule init
git submodule update --recursive
```

### 2. 环境要求

#### 前端 (ticketsale/)
- Node.js 16+
- npm 或 yarn
- 微信开发者工具

#### 后端 (ticketsaleAdmin/)
- Python 3.9+
- PostgreSQL 12+
- pip

### 3. 快速启动

#### 安装依赖
```bash
# 安装前端依赖
cd ticketsale
npm install

# 安装后端依赖
cd ../ticketsaleAdmin
pip install -r requirements.txt
```

#### 启动服务
```bash
# 启动后端
cd ticketsaleAdmin
python app.py

# 启动前端 (新终端)
cd ticketsale
npm run dev:weapp
```

## 📋 功能特性

### 🎪 演出管理
- 演出信息展示
- 票务管理
- 座位选择

### 👤 用户系统
- 微信小程序登录
- 用户信息管理
- 订单历史

### 💳 支付系统
- 微信支付集成
- 订单管理
- 退款处理

### 🔧 管理后台
- 演出管理
- 用户管理
- 订单管理
- 数据统计

## 🛠️ 技术栈

### 前端
- **框架**: Taro 3.x + Vue 3
- **UI库**: Taro UI
- **状态管理**: Pinia
- **构建工具**: Webpack 5
- **语言**: TypeScript

### 后端
- **框架**: Flask 2.x
- **数据库**: PostgreSQL
- **ORM**: SQLAlchemy
- **认证**: 微信小程序登录
- **支付**: 微信支付 API v3

## 📱 微信小程序配置

### 域名配置
在微信小程序管理后台配置以下域名：

**request合法域名:**
```
https://test.3fenban.com
https://api.weixin.qq.com
```

**downloadFile合法域名:**
```
https://test.3fenban.com
```

## 🔧 开发指南

### Git 工作流

由于使用了子模块结构，请注意：

1. **主仓库更新**：
   ```bash
   git pull origin main
   git submodule update --recursive
   ```

2. **子模块开发**：
   ```bash
   cd ticketsale  # 或 ticketsaleAdmin
   git checkout main
   # 进行开发...
   git add .
   git commit -m "feat: 新功能"
   git push origin main
   ```

3. **更新主仓库的子模块引用**：
   ```bash
   cd ..  # 回到主仓库根目录
   git add ticketsale ticketsaleAdmin
   git commit -m "update: 更新子模块版本"
   git push origin main
   ```

### 环境变量配置

#### 前端配置 (ticketsale/config/index.ts)
```typescript
const config = {
  apiBaseUrl: process.env.NODE_ENV === 'development'
    ? 'http://127.0.0.1:5000/api'
    : 'https://test.3fenban.com/api'
}
```

#### 后端配置 (ticketsaleAdmin/config.py)
```python
# 数据库配置
DATABASE_URL = 'postgresql://user:password@localhost:5432/ticketsale'

# 微信配置
WECHAT_MINIPROGRAM_APPID = 'your_app_id'
WECHAT_MINIPROGRAM_SECRET = 'your_app_secret'
```

## 📚 文档链接

- [API环境配置指南](./API_ENVIRONMENT_GUIDE.md)
- [微信6000100错误修复指南](./WECHAT_6000100_FIX_GUIDE.md)
- [微信域名配置指南](./WECHAT_DOMAIN_CONFIG.md)
- [VS Code设置指南](./VSCODE_SETUP.md)

## 🐛 问题排查

### 常见问题

1. **6000100网络错误**
   - 检查域名配置
   - 确认网络连接
   - 参考 [修复指南](./WECHAT_6000100_FIX_GUIDE.md)

2. **数据库连接失败**
   - 检查PostgreSQL服务状态
   - 确认数据库配置
   - 运行 `python create_tables.py` 初始化数据库

3. **微信登录失败**
   - 检查AppID和AppSecret配置
   - 确认域名白名单设置
   - 查看控制台错误日志

## 🤝 贡献指南

1. Fork 项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开 Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 👥 团队

- **开发者**: [您的名字]
- **项目地址**: [GitHub仓库地址]

---

📞 **技术支持**: 如有问题，请创建 Issue 或联系开发团队。