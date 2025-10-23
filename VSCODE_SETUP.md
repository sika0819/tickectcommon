# VS Code 开发环境配置

## 🚀 快速启动

### 方法一：使用VS Code调试功能（推荐）

1. 在VS Code中按 `F5` 或 `Ctrl+Shift+D` 打开调试面板
2. 选择 **"🚀🌐 同时启动前后端服务"** 配置
3. 点击启动按钮，同时启动前端和后端服务

### 方法二：使用命令脚本

**Windows:**
```bash
# 双击运行
start_dev.bat

# 或者在终端中执行
.\start_dev.bat
```

**Linux/Mac:**
```bash
chmod +x start_dev.sh
./start_dev.sh
```

## 📋 可用的启动配置

### 单独服务启动

- **🚀 启动后端服务 (Flask)**: 仅启动Flask后端API服务
- **🌐 启动前端开发服务器 (Taro)**: 仅启动Taro前端开发服务器
- **🔧 运行数据库初始化**: 初始化PostgreSQL数据库表结构
- **🧪 运行微信登录测试**: 测试微信登录相关API
- **💳 运行微信支付测试**: 测试微信支付相关功能

### 组合启动配置

- **🚀🌐 同时启动前后端服务**: 同时启动前端和后端服务
- **🔧🚀 初始化数据库并启动后端**: 先初始化数据库，然后启动后端

## 🛠️ 可用的任务 (Tasks)

按 `Ctrl+Shift+P` 搜索 "Tasks: Run Task" 可以执行以下任务：

### 构建任务
- **🔧 安装后端依赖**: 安装Python依赖包
- **🌐 安装前端依赖**: 安装Node.js依赖包
- **🔧 初始化数据库**: 创建数据库表结构
- **🌐 构建前端生产版本**: 构建小程序生产版本

### 服务任务
- **🚀 启动后端服务**: 启动Flask开发服务器
- **🌐 启动前端开发服务器**: 启动Taro开发服务器
- **🔄 重启所有服务**: 按顺序重启所有服务

### 测试任务
- **🧪 运行所有测试**: 运行pytest测试套件
- **🧪 微信登录测试**: 测试微信登录功能
- **💳 微信支付测试**: 测试微信支付功能

## 🎯 调试功能

### Python调试
- 自动使用虚拟环境 `.venv`
- 支持断点调试
- 集成终端输出
- Flask开发模式，支持热重载

### Node.js调试
- 支持Taro框架调试
- 自动跳过node_internals
- 集成终端输出

## 📁 工作区设置

### Python配置
- 默认解释器：`ticketsaleAdmin/.venv/Scripts/python.exe`
- 代码格式化：Black
- 代码检查：Flake8
- 测试框架：pytest

### 前端配置
- Vue文件支持
- TypeScript配置
- 自动格式化保存
- Emmet支持

### 文件过滤
- 自动隐藏 `node_modules`、`__pycache__`、`dist` 等目录
- 搜索时排除构建产物

## 🌐 服务地址

启动成功后可以访问以下地址：

### 后端服务 (http://localhost:5000)
- **API根地址**: `http://localhost:5000/api`
- **管理后台**: `http://localhost:5000/login`
  - 用户名: `admin`
  - 密码: `Huijian003`
- **微信登录测试页**: `http://localhost:5000/wechat/test`
- **支付功能测试页**: `http://localhost:5000/payment/test`

### 前端服务
- **开发服务器**: Taro CLI 提供的开发工具
- **小程序预览**: 通过微信开发者工具查看

## 🔧 常见问题

### 1. Python虚拟环境问题
如果VS Code找不到Python解释器：
1. 按 `Ctrl+Shift+P`
2. 搜索 "Python: Select Interpreter"
3. 选择 `ticketsaleAdmin/.venv/Scripts/python.exe`

### 2. 数据库连接问题
确保PostgreSQL服务已启动：
- Windows: 服务管理器中启动PostgreSQL
- Linux/Mac: `sudo systemctl start postgresql`

### 3. 端口占用问题
如果5000端口被占用：
1. 查找占用进程：`netstat -ano | findstr :5000`
2. 结束进程：`taskkill /PID <进程ID> /F`
3. 或修改Flask配置使用其他端口

### 4. 前端依赖安装问题
如果npm install失败：
```bash
cd ticketsale
npm cache clean --force
npm install
```

## 📚 开发工作流

### 1. 新功能开发
1. 使用 "🚀🌐 同时启动前后端服务" 启动开发环境
2. 在VS Code中设置断点进行调试
3. 实时查看前后端日志输出
4. 使用测试页面验证功能

### 2. 调试问题
1. 在相应代码处设置断点
2. 使用对应的调试配置启动
3. 查看变量值和调用堆栈
4. 使用集成终端查看详细日志

### 3. 代码测试
1. 运行单个测试：选择对应的测试配置
2. 运行所有测试：使用 "🧪 运行所有测试" 任务
3. 查看测试覆盖率报告

## 🎨 自定义配置

可以根据需要修改 `.vscode/` 目录下的配置文件：
- `launch.json`: 调试启动配置
- `tasks.json`: 任务配置
- `settings.json`: 工作区设置

## 📝 注意事项

1. 首次使用前确保已安装所有依赖
2. 数据库连接信息需要在 `config.py` 中正确配置
3. 微信相关功能需要配置真实的AppID和AppSecret
4. 生产环境部署时需要修改相关配置