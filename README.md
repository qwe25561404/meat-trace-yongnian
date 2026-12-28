# 安心肉 · 邯郸市永年区肉品全链条溯源平台（正式版）

已上线的正式环境：**https://meat-trace-production.up.railway.app/**

- 公众端：https://meat-trace-production.up.railway.app/
- 商户端：https://meat-trace-production.up.railway.app/merchant.html
- 监管端：https://meat-trace-production.up.railway.app/admin.html
- 当前数据库只有 1 个监管管理员账号，没有演示商户、批次、证照或票据。

本仓库提供用于容器平台部署的 `Dockerfile`。彻底清理演示内容、生产初始化、安全设计与完整运维说明见本地项目的 `README.md` 与 `docs/正式部署指南.md`。

## 运行参数

- 容器端口：`3000`
- 持久卷挂载：`/app/data`（Railway Volume，0.5GB；不要在 Dockerfile 中写 `VOLUME`）
- 关键环境变量：
  - `PUBLIC_BASE_URL=https://meat-trace-production.up.railway.app`
  - `COOKIE_SECURE=1`
  - `DATA_DIR=/app/data`
  - `ADMIN_USERNAME=admin`
  - `ADMIN_PASSWORD=<至少10位强密码>`
  - `ADMIN_NAME=永年区市场监管局`
