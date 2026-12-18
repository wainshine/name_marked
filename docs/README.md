# name_marked 文档地图

> 文档ID：NM-DOC-001｜状态：生效 v1.3｜归属：主会话｜生效：2026-12-18
> 用途：回答“某类文档放哪、谁维护、何时更新”；新文档先登记本表再创建。
> 关联：[README](../README.md)、[AGENTS](../AGENTS.md)、[CONTRACTS](../CONTRACTS.md)、[HANDOVER](HANDOVER.md)

## 1. 唯一位置约定

| 文档类型 | 唯一位置 | 维护者 | 更新时机 | 检查方式 |
|---|---|---|---|---|
| 项目说明书（是什么/怎么跑） | `README.md` | 主会话 | 能力、启动方式、目录变化 | `scripts/audit_projects.py` |
| Agent 准则（红线/停问/验证） | `AGENTS.md` | 主会话 | 红线、门禁、验证命令变化 | 审计抽查 |
| 对外契约（产物/API/不变量） | `CONTRACTS.md` | 主会话 | 接口、格式、键集、不变量变化 | `check_drift.py` + 契约审查 |
| 交接文档（现状/决策/坑） | `docs/HANDOVER.md` | 主会话 | 每次会话结束 | `check_handover.py` |
| 版本史 | `docs/CHANGELOG.md` | 主会话 | 每个可感知变化 | 审计抽查 |
| 训练数据格式与处置 | `docs/有效数据-格式契约.md` | 主会话 | 编码位定义或处置规则变化 | 审计抽查 |
| 数据资产登记（来源/隐私级/哈希） | `data/README.md` + `data/MANIFEST.json` | 主会话 | 数据增删或属性变化 | `check_drift.py`（DAT-11）+ 审计抽查 |
| 运行台账（训练/评估/导出/批处理） | `runs/<run_id>/manifest.json` | 主会话 | 每次运行后 | `check_drift.py`（DAT-11）+ 审计抽查 |
| 跨仓工单（发起/回执） | `docs/requests/<YYYYMMDD>-<topic>.md`（索引 `docs/requests/README.md`） | 主会话 | 跨仓需求/契约变更 | 审计抽查（API-10） |
| 审计回执 | `audit/<轮次>/AUDIT-RECEIPT.md`（历史 `audit/rNN/`；存量治理轮次 `audit/review-1213/`、`audit/review-1214/`、`audit/review-1218/`） | 编码会话 | 每轮整改后 | 审计方复验 |
| 审计回执勘误 | `audit/<轮次>/ERRATUM-<YYYYMMDD>.md`（不覆盖原回执；如 `audit/review-1213/ERRATUM-20261218.md`） | 编码会话 | 历史回执需更正时 | 审计方复验 |
| 历史隐私扫描例外（SEC-01） | `registry/secrets-history-allowlist.yaml`（仅历史扫描，当前树不放宽） | 编码会话 | 业主既有决定下登记历史已接受风险 | `check_secrets --history` |
| 门禁入口 | `scripts/check.sh` | 主会话 | 测试/锚点命令变化 | 自跑 |
| 一次性草稿 | `work/` 或 `/tmp`（不入 git） | 编码会话 | 随时 | `.gitignore` 是否覆盖 |
| 待分类（新类型） | 在本表临时登记，主会话裁决后再定唯一位置 | 主会话 | 出现新文档类型时 | 审计抽查 |

> 禁止：同一事实两处定义（SSOT 违规）；README 写进度；回执写计划；把设计草稿留在仓库根目录。

## 2. 活文档索引

| # | 文档 | 路径 | 状态 | 最后更新 | 负责人 | 说明 |
|---|---|---|---|---|---|---|
| 1 | 交接文档 | `docs/HANDOVER.md` | 生效 | 2026-12-18 | 主会话 | 来龙去脉、设计决策、坑、验证命令、下一步 |
| 2 | 变更记录 | `docs/CHANGELOG.md` | 生效 | 2026-12-18 | 主会话 | 版本史；未发版整改条目也在此登记 |
| 3 | 训练数据格式契约 | `docs/有效数据-格式契约.md` | 生效 | 2026-12-01 | 主会话 | 编码位定义 + 敏感数据处置规则 |
| 4 | 跨仓工单索引 | `docs/requests/README.md` | 生效 | 2026-12-13 | 主会话 | 现行/历史工单与状态（API-10） |

> 根级文档（`README.md`/`AGENTS.md`/`CONTRACTS.md`/`VERSION`）不归本表索引；本表只索引 `docs/` 下的活文档。

## 3. 新文档放哪（决策流程）

1. 先查 §1——属于已定义类型 → 放唯一位置，不新建目录。
2. 不属于任何类型 → 先在本表「待分类」临时登记并问主会话，不得自己发明目录。
3. 一次性分析/草稿 → `work/` 或 `/tmp`，不入 git；结论成熟后升级为规范、契约或审计回执。
4. 被取代的旧文档 → 原位保留正文，顶部加废弃说明与替代指针；不删除。

## 4. 文档健康度

- 断链：`python3 ../yiAgent/scripts/check_links.py --root .`
- 版本/路径漂移：`python3 ../yiAgent/scripts/check_drift.py --projects name_marked`
- 本地门禁：`bash scripts/check.sh`
