# 微信小程序域名配置指南

## 需要在微信小程序管理后台配置的域名

### 1. 登录微信小程序管理后台
访问: https://mp.weixin.qq.com
使用您的小程序账号登录

### 2. 配置服务器域名
导航到: 开发 -> 开发管理 -> 开发设置 -> 服务器域名

### 3. 添加以下域名到白名单

#### request合法域名（必须）
```
https://test.3fenban.com
https://api.weixin.qq.com
```

#### downloadFile合法域名（如果有图片下载需求）
```
https://test.3fenban.com
```

#### uploadFile合法域名（如果有文件上传需求）
```
https://test.3fenban.com
```

#### udp合法域名（如果有UDP通信需求）
```
test.3fenban.com
```

### 4. 当前项目配置信息
- **小程序AppID**: `wx49feb878630b769b`
- **开发环境API**: `http://127.0.0.1:5000/api` (仅开发工具可用)
- **生产环境API**: `https://test.3fenban.com/api`

### 5. 临时解决方案（仅开发阶段）
在微信开发者工具中：
1. 右上角"详情" -> "本地设置"
2. 勾选"不校验合法域名、web-view（业务域名）、TLS 版本以及 HTTPS 证书"
3. 这样可以在开发阶段绕过域名检查

### 6. 注意事项
- 域名必须是 HTTPS 协议
- 域名必须已备案
- 配置后可能需要等待几分钟生效
- 发布版本必须使用已配置的合法域名