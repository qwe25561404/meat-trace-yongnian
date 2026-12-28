# 安心肉 · 邯郸市永年区肉品全链条溯源平台（正式版）

本仓库用于在 **ClawCloud Run** 上通过 GitHub 源码构建正式版 Docker 镜像。

- 运行端口：`3000`
- 持久卷挂载路径：`/app/data`
- 环境变量：
  - `PUBLIC_BASE_URL=https://<ClawCloud分配域名>`
  - `COOKIE_SECURE=1`
  - `ADMIN_USERNAME=admin`
  - `ADMIN_PASSWORD=<至少10位强密码>`
  - `ADMIN_NAME=永年区市场监管局`
- 首次启动只创建监管管理员账号，不导入任何演示商户、批次或证照。
- 构建时从发布归档导入应用源码，并排除测试、演示 seed 脚本与文档模板。
