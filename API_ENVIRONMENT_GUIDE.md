# 🌐 API环境配置说明

## 📋 配置概述

项目现在支持开发环境和生产环境的自动切换，根据`NODE_ENV`环境变量自动选择对应的API地址。

## 🔧 环境配置

### 开发环境 (Development)
- **API地址**: `http://127.0.0.1:5000/api`
- **触发条件**: `process.env.NODE_ENV === 'development'`
- **超时时间**: 15秒
- **重试次数**: 1次
- **域名白名单**: 
  - `127.0.0.1`
  - `localhost`
  - `192.168.*` (局域网)
  - `test.3fenban.com` (也允许访问线上)

### 生产环境 (Production) 
- **API地址**: `https://test.3fenban.com/api`
- **触发条件**: `process.env.NODE_ENV !== 'development'`
- **超时时间**: 10秒
- **重试次数**: 3次
- **域名白名单**:
  - `test.3fenban.com`
  - `api.3fenban.com`
  - `www.3fenban.com`

## 📁 配置文件

### 前端配置 (`ticketsale/config/index.ts`)
```typescript
apiBaseUrl: process.env.NODE_ENV === 'development' 
  ? 'http://127.0.0.1:5000/api'  // 开发环境：本地后端
  : 'https://test.3fenban.com/api', // 生产环境：线上后端
```

### API工具类 (`src/utils/apiConfig.ts`)
```typescript
export const getApiConfig = (): ApiConfig => {
  const env = getCurrentEnvironment()
  const config = getConfig()
  
  return {
    baseUrl: config.apiBaseUrl || ENV_CONFIG[env].baseUrl,
    timeout: ENV_CONFIG[env].timeout,
    retryCount: ENV_CONFIG[env].retryCount,
    environment: env
  }
}
```

## 🚀 使用方式

### 1. 自动环境检测
无需手动配置，系统会根据`NODE_ENV`自动选择环境：

```javascript
import { getApiConfig } from './utils/apiConfig'

const apiConfig = getApiConfig()
console.log('当前API地址:', apiConfig.baseUrl)
```

### 2. 微信登录工具类
已自动集成环境配置，会在开发环境输出调试信息：

```javascript
import wxAuthService from './utils/wxAuth'

// 自动使用对应环境的API地址
const result = await wxAuthService.wxLogin()
```

### 3. 用户页面显示
开发环境下会在用户页面显示当前环境信息：
- 绿色标签显示 "开发环境"
- 显示当前API地址
- 生产环境下隐藏这些信息

## 🧪 测试功能

### API环境测试页面
访问 `http://localhost:5000/api/test` 可以：
- 测试两种环境的API连接
- 查看API端点状态
- 查看响应时间
- 实时日志输出

### 微信功能测试
访问 `http://localhost:5000/wechat/test` 可以：
- 测试微信登录API
- 测试手机号获取API
- 验证缓存机制

## 🔄 切换环境

### 开发时切换到本地后端
```bash
# 确保NODE_ENV为development（默认）
npm run dev:weapp
```

### 部署时使用线上后端
```bash
# 设置NODE_ENV为production
npm run build:weapp
```

### VS Code调试
使用VS Code启动配置时会自动设置为开发环境。

## 📊 环境对比

| 特性 | 开发环境 | 生产环境 |
|------|----------|----------|
| API地址 | http://127.0.0.1:5000/api | https://test.3fenban.com/api |
| 超时时间 | 15秒 | 10秒 |
| 重试次数 | 1次 | 3次 |
| 域名限制 | 宽松（支持本地） | 严格（仅线上域名） |
| 调试信息 | 详细输出 | 简化输出 |
| 环境标识 | 显示在用户页面 | 隐藏 |

## 🛠️ 故障排查

### 1. API连接失败
- 检查后端服务是否启动 (`http://127.0.0.1:5000`)
- 确认防火墙没有阻止端口5000
- 查看浏览器控制台错误信息

### 2. 环境配置错误
- 检查`NODE_ENV`环境变量
- 确认`config/index.ts`配置正确
- 使用API测试页面验证配置

### 3. 域名白名单问题
- 开发环境允许本地域名
- 生产环境检查域名是否在白名单

## 📝 注意事项

1. **开发环境**: 确保本地Flask服务在5000端口运行
2. **生产环境**: 确保线上API服务正常
3. **跨域问题**: 开发环境可能需要配置CORS
4. **HTTPS**: 生产环境使用HTTPS，确保证书有效
5. **缓存**: 环境切换后可能需要清除浏览器缓存

---

*配置完成时间: 2025-10-22*  
*适用版本: v1.0.0*