# choreo-xray

在 Choreo 上运行 Xray（VLESS + WebSocket）。

## 部署
1. 把本仓库推到你的 GitHub。
2. Choreo 新建组件：Service，构建方式选 Dockerfile，指向本仓库根目录。
3. 环境变量：
   - UUID：必填，可用 `cat /proc/sys/kernel/random/uuid` 或在线工具生成
   - WS_PATH：可选，默认 /ws
4. 部署后在 Endpoint 设置里关闭 API Key / OAuth 安全认证，并设为 Public。
5. 记下 Choreo 给出的完整调用 URL（含路径前缀）。

## 客户端（v2rayN / Shadowrocket 等）
- 协议：VLESS
- 地址：Choreo 给的域名
- 端口：443，TLS 开启，SNI 填同一域名
- UUID：同上
- 传输：ws，path = Choreo 给的路径前缀 + WS_PATH

注意：Choreo 网关会给每个端点加路径前缀，若连不上，先核对 path。
