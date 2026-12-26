# Common Admin Foundation

基于 **SaiAdmin / Art Design Pro 前端 + Node.js 后端**的通用后台模板。新项目复制一份，调整名称、菜单和业务模块即可使用。

前端与接口由同一个 Node 服务提供，打包为一个应用镜像、一个端口。默认附带独立 MySQL 容器和持久化卷，也可以连接已经准备好的独立数据库。无 PHP、Nginx、Redis 依赖。

## 首版范围

| 功能 | 已包含能力 |
| --- | --- |
| 数据统计 | 指标卡、趋势、分布、明细的页面壳子，无模拟数据或业务统计查询 |
| 管理员管理 | 新增、编辑、停用、角色分配、重置密码、删除 |
| 角色管理 | 角色维护、授权、停用、越权分配限制 |
| 菜单管理 | 目录与页面、名称、图标、排序、显示、路由路径、循环校验 |
| 权限管理 | 内置权限目录、项目权限增改删、启停、引用保护 |
| 操作日志 | 写操作审计、成功/失败、账号/IP/日期筛选、详情 |
| 登录日志 | 登录成功/失败、账号/IP/日期筛选、客户端信息 |
| 在线会话 | 查看有效会话、最近访问、到期时间、强制退出 |
| 异常告警 | 本项目五类异常收集、部署凭据鉴权、归组合并、固定收件人、邮件任务与失败重试 |
| 基础设置 | 网站名称、后台标题、Logo |
| 第三方配置 | 百度 BOS、现有邮件网关、加密凭据、启停、连接及发信测试 |

个人资料、修改密码和退出登录在右上角账号菜单。未分配角色的管理员仍可访问个人中心。首版不含 AI、工作流、字典、文件库、通知中心和具体业务页面。

第三方能力包括带归属校验的文件上传/读取、邮件网关幂等发信服务和 `packages/client/index.ts` 前台客户端。业务前台的身份、验证码规则、通知时机和统计口径，在进入具体项目时接入。管理后台不会开放匿名的任意发信或上传接口。

每个项目复制并独立部署一份底座，各自保存数据和配置。异常告警只服务本项目当前部署环境，分类为业务、逻辑、第三方服务、系统和未知异常。后台自动采集自身接口非预期失败及已登录页面错误；本项目的 PHP、Go、Python、Rust 等业务服务端按[语言无关的接入规范](docs/exception-reporting.md)上报，不附带各语言客户端，也不需要登记应用或填写项目标识。

“安全审计 → 异常告警”仅保留异常记录、通知记录和告警设置。业务端上报地址 `EXCEPTION_REPORT_URL` 与鉴权凭据 `EXCEPTION_INGEST_TOKEN` 放在部署 `.env` 或部署 Secret 中，不在后台页面维护。初始化生成项目独立凭据，旧配置仅补充缺失字段；更换凭据需同步业务服务端并重建应用容器，留空拒绝业务端上报，不影响后台自身采集。默认只收集；配置现有邮件网关、固定收件人与HTTPS后台地址后单独启用邮件告警，仅生产环境通知。异常原始文本使用安全摘要，可按错误码配置固定摘要；MySQL持久化通知任务，无Redis或额外常驻进程依赖。

## NAS 最简启动

将整个项目放到 NAS 的独立目录，在该目录执行：

```sh
sh deploy.sh
```

脚本首次运行生成 `.env` 中的随机数据库密码和管理员初始密码，再构建并启动服务。默认访问 `http://NAS地址:18080`，初始管理员用户名和密码在 `.env` 的 `ADMIN_USERNAME`、`ADMIN_PASSWORD`。已有 `.env` 不覆盖，已有数据库不重置。

需要 Docker Engine 和 Docker Compose v2。首次构建需要能拉取 Node、MySQL 镜像和 npm 依赖；NAS 上不需要安装 Node。域名、HTTPS、可信代理、已有数据库、Komodo、升级和备份见 [部署说明](docs/deployment.md)。

## 本地开发

Node.js 22.13+，独立 MySQL 8.4。

```sh
npm ci
npm run setup
```

把 `.env` 中的 `DB_HOST`、`DB_PORT`、库名和受限账号改为本项目的本地数据库配置，然后运行：

```sh
npm run dev
```

页面 `http://127.0.0.1:5173`，API `http://127.0.0.1:8080`。Vite 代理 `/api`，生产由 Node 同端口直接提供构建后的页面。不能连接其他项目的业务库。

## 验证

```sh
npm run test:db
npm run check
npm test
npm run build
npm run test:ui
```

测试数据库为 `compose.test.yaml` 创建的 `admin_foundation_test`，只映射到本机 `127.0.0.1:33316`。测试脚本校验库名、账号和连接地址，使用专用受限账号。API 和 UI 验收串行运行。Windows UI 验收使用已安装的 Edge；Linux 先执行 `npx playwright install --with-deps chromium`。

## 扩展与维护

- [项目扩展说明](docs/development.md)
- [API 合同](docs/api.md)
- [百度 BOS、邮件网关与前台接入](docs/integrations.md)
- [异常收集与邮件告警接入规范](docs/exception-reporting.md)
- [部署说明](docs/deployment.md)
- [上游与授权](docs/upstream.md)

## 复用 Skill

仓库内技能：`.agents/skills/common-admin-foundation/SKILL.md`。安装到当前 Codex 用户目录：

```sh
npm run skill:install
```

以后可以直接说：`使用 $common-admin-foundation 为这个项目搭建后台基础表，接入百度 BOS 上传和邮件网关。`

新建空项目也可直接调用生成器：

```sh
node scripts/create-project.mjs --target /path/to/new-project --name my-project --port 18081
```

生成器复制干净源码，设置独立项目名、数据库名和测试端口，拒绝覆盖非空目录。不会复制真实 `.env`、依赖、构建产物、测试数据或凭据，也不会安装依赖、执行迁移或部署。已有项目由 Skill 按其技术栈和身份体系做适配，不直接覆盖。

密码使用 scrypt 派生摘要；随机会话凭证仅放在 HttpOnly Cookie，数据库只保存摘要。角色、权限和账号状态每次请求重新校验，敏感写操作在事务中重验。禁用账号、重置密码、修改本人密码和撤销会话均会使相应登录凭证失效。

日志保留操作名称、对象摘要、结果和追踪信息，不保存请求体、密码或 Cookie。本版日志长期保留，不自动清理；有容量管理需求时再增加明确的归档策略。

前端保留 SaiAdmin / Art Design Pro 的 MIT 授权声明。新增代码同样以 MIT 许可提供，详见 [LICENSE](LICENSE)。
