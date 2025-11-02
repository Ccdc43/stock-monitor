# A股监控信号可视化 - 公网访问版

> 任何人在任何设备上都能访问的股票监控网站

---

## 🌐 在线访问

部署后，任何人都可以通过以下地址访问：

```
https://your-username.github.io/stock-monitor/
```

**无需安装任何软件，直接在浏览器打开即可！**

---

## 🚀 三种部署方式

### 方式1：GitHub Pages（推荐 - 免费）

#### 优点：
- ✅ 完全免费
- ✅ 自动 HTTPS 
- ✅ 全球 CDN 加速
- ✅ 无需服务器
- ✅ 自动更新

#### 部署步骤：

**第1步：创建 GitHub 仓库**

1. 登录 [GitHub](https://github.com)
2. 点击右上角 `+` → `New repository`
3. 仓库名：`stock-monitor`
4. 设置为 `Public`（公开）
5. 点击 `Create repository`

**第2步：上传文件**

```bash
cd github-pages

# 初始化 git
git init
git add .
git commit -m "Initial commit"

# 关联远程仓库（替换 YOUR_USERNAME）
git remote add origin https://github.com/YOUR_USERNAME/stock-monitor.git

# 推送到 GitHub
git branch -M main
git push -u origin main
```

**第3步：启用 GitHub Pages**

1. 进入仓库页面
2. 点击 `Settings` → `Pages`
3. Source 选择 `main` 分支
4. 点击 `Save`
5. 等待 1-2 分钟，访问：`https://YOUR_USERNAME.github.io/stock-monitor/`

**第4步：自动更新数据（可选）**

1. 修改 `.github/workflows/update-data.yml` 中的 API 地址
2. 进入 `Settings` → `Actions` → `General`
3. 启用 `Read and write permissions`
4. GitHub Actions 会每30分钟自动更新数据

---

### 方式2：Vercel（更快速）

#### 优点：
- ✅ 完全免费
- ✅ 部署更快
- ✅ 自动 HTTPS
- ✅ 全球 CDN

#### 部署步骤：

1. 访问 [Vercel](https://vercel.com)
2. 用 GitHub 账号登录
3. 点击 `New Project`
4. 导入您的 GitHub 仓库
5. 点击 `Deploy`
6. 完成！访问 Vercel 提供的域名

---

### 方式3：云服务器（完全控制）

#### 优点：
- ✅ 完全控制
- ✅ 实时更新
- ✅ 自定义域名

#### 部署步骤：

**在您的云服务器上：**

```bash
# 1. 安装 Nginx
sudo apt update
sudo apt install nginx

# 2. 复制网页文件
sudo mkdir -p /var/www/stock-monitor
sudo cp index.html /var/www/stock-monitor/
sudo cp signals.json /var/www/stock-monitor/

# 3. 配置 Nginx
sudo nano /etc/nginx/sites-available/stock-monitor

# 粘贴以下内容：
server {
    listen 80;
    server_name your-domain.com;  # 替换为您的域名
    
    root /var/www/stock-monitor;
    index index.html;
    
    location / {
        try_files $uri $uri/ =404;
    }
    
    # 允许跨域访问（如果需要）
    location /signals.json {
        add_header Access-Control-Allow-Origin *;
    }
}

# 4. 启用配置
sudo ln -s /etc/nginx/sites-available/stock-monitor /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx

# 5. 配置防火墙
sudo ufw allow 80

# 6. 访问
# http://your-server-ip
```

---

## 📊 数据更新方式

### 方式1：手动更新

```bash
# 在云服务器上定期复制数据
scp root@your-server:/opt/stock_monitor/web/signals.json ./
git add signals.json
git commit -m "Update data"
git push
```

### 方式2：定时任务自动更新

**在本地电脑或服务器上设置定时任务：**

```bash
# 创建更新脚本
cat > ~/update-stock-data.sh << 'EOF'
#!/bin/bash
cd ~/stock-monitor
scp root@your-server:/opt/stock_monitor/web/signals.json ./
git add signals.json
git commit -m "Update data $(date '+%Y-%m-%d %H:%M:%S')"
git push
EOF

chmod +x ~/update-stock-data.sh

# 添加到 crontab（每30分钟执行一次）
crontab -e
# 添加：
*/30 * * * * ~/update-stock-data.sh
```

### 方式3：GitHub Actions 自动更新（推荐）

已包含在 `.github/workflows/update-data.yml` 中：
- 每30分钟自动从服务器拉取数据
- 自动提交到 GitHub
- 自动触发网页更新

---

## 🔗 连接实时数据

### 选项1：直接连接云服务器

修改 `index.html` 第 415 行：

```javascript
const CONFIG = {
    // 直接连接您的服务器
    apiUrl: 'http://your-server-ip:8080/web/signals.json',
    useMockData: false
};
```

**注意：** 需要服务器支持 CORS

### 选项2：使用 GitHub Pages + 定时更新

```javascript
const CONFIG = {
    // 使用 GitHub Pages 上的数据
    apiUrl: 'signals.json',
    useMockData: true  // 加载失败时显示示例数据
};
```

---

## 🔧 CORS 跨域问题解决

如果直接连接云服务器遇到跨域问题：

### 方法1：配置服务器 CORS

在您的 Nginx 配置中添加：

```nginx
location /web/signals.json {
    add_header Access-Control-Allow-Origin *;
    add_header Access-Control-Allow-Methods 'GET, OPTIONS';
}
```

### 方法2：使用 CORS 代理

```javascript
const CONFIG = {
    apiUrl: 'https://api.allorigins.win/raw?url=' + 
            encodeURIComponent('http://your-server:8080/web/signals.json')
};
```

---

## 📱 访问示例

部署完成后，任何人都可以访问：

| 设备 | 浏览器 | 支持 |
|-----|--------|------|
| 💻 电脑 | Chrome, Firefox, Safari, Edge | ✅ |
| 📱 手机 | 微信内置浏览器 | ✅ |
| 📱 手机 | Safari, Chrome | ✅ |
| 📱 平板 | Safari, Chrome | ✅ |

**分享链接：** 直接发送网址给任何人，他们打开即可查看！

---

## 🎨 自定义配置

### 修改刷新间隔

编辑 `index.html` 第 408 行：

```javascript
refreshInterval: 60000, // 60秒（改为您需要的值）
```

### 修改显示数量

```javascript
maxSignals: 100, // 显示100个信号（默认50）
```

### 自定义主题颜色

修改 CSS 中的颜色值：

```css
/* 背景渐变 */
background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);

/* 利多标签 */
background: #10b981; /* 改为您喜欢的颜色 */
```

---

## 🔐 隐私和安全

### GitHub Pages 公开仓库

- ✅ 网页代码是公开的
- ✅ `signals.json` 数据是公开的
- ⚠️ 不要在代码中包含密码、API 密钥等敏感信息

### 如果需要限制访问

使用云服务器 + 密码保护：

```nginx
location / {
    auth_basic "Stock Monitor";
    auth_basic_user_file /etc/nginx/.htpasswd;
}

# 创建密码文件
htpasswd -c /etc/nginx/.htpasswd admin
```

---

## 📈 性能优化

### 1. 启用 CDN

GitHub Pages 和 Vercel 自动提供 CDN

### 2. 压缩数据

定期清理旧数据，只保留最近 100 条信号

### 3. 缓存优化

```html
<meta http-equiv="Cache-Control" content="max-age=600">
```

---

## 🐛 故障排查

### 问题1: 网页显示"数据加载失败"

**解决：**
1. 检查 `signals.json` 文件是否存在
2. 检查 API URL 配置是否正确
3. 打开浏览器控制台查看错误信息

### 问题2: 数据不更新

**解决：**
1. 检查 GitHub Actions 是否正常运行
2. 检查云服务器监控程序是否运行
3. 手动刷新页面（Ctrl+F5）

### 问题3: CORS 跨域错误

**解决：**
1. 使用 GitHub Pages 方式（避免跨域）
2. 配置服务器 CORS 头
3. 使用 CORS 代理服务

---

## 📞 快速开始总结

```bash
# 1. 上传到 GitHub
cd github-pages
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/YOUR_USERNAME/stock-monitor.git
git push -u origin main

# 2. 启用 GitHub Pages
# 访问: Settings → Pages → 选择 main 分支

# 3. 访问网站
# https://YOUR_USERNAME.github.io/stock-monitor/

# 4. 分享给任何人！
```

---

## 🎉 完成！

现在您的股票监控网站已经：

✅ 可以在任何设备上访问  
✅ 任何人都能打开（无需登录）  
✅ 自动 HTTPS 安全连接  
✅ 全球 CDN 加速访问  
✅ 完全免费  

**直接把网址发给朋友，他们打开浏览器就能看到实时股票信号！** 📊📈🌐

