# docs/requests —— 跨仓工单索引

> 文档ID：NM-REQ-001｜状态：生效 v1.0｜归属：主会话｜生效：2026-12-13
> 机制：跨仓需求/契约变更**只走工单**，会话口头约定无效（yiAgent [11-上下游接口](../../../yiAgent/docs/11-上下游接口.md) API-10；[02-需求与变更](../../../yiAgent/docs/02-需求与变更.md) §2.3）。
> 命名：主文档放**发起方**仓 `docs/requests/<YYYYMMDD>-<topic>.md`；接收方在同一文件内写回执（指针 + 状态 + 对端版本），不复制正文。索引即本文件。

## 1. 现行工单

| 工单 | 对方仓 | 方向 | 状态 | 说明 |
|---|---|---|---|---|
| （无） | — | — | — | 本轮无新增/未闭环工单 |

## 2. 历史工单（已闭环；主文档原文留在发起方仓）

| 工单（对端仓路径） | 方向 | 本仓留痕 | 状态 |
|---|---|---|---|
| name_nlp `docs/requests/name_marked-unihan-year.md` | 接收（name_nlp → 本仓） | `docs/CHANGELOG.md` v2.1.0 + `docs/HANDOVER.md` §1 | ✅ 已闭环（2026-08-28，验收全过） |
| name_nlp `docs/requests/cross-repo-doc-sync-20261009.md` §三 | 接收 | `docs/CHANGELOG.md` v2.2.4 + `CONTRACTS.md` §9 | ✅ 已闭环（2026-10-12 对账 0 差异） |

> 历史两条按当时口径在 CHANGELOG/HANDOVER 回应，未在本目录留独立回执文件（登记为历史口径）。自 2026-12-13（review-1213）起，新工单与回执按本文件规则落地，并在 [docs/README.md](../README.md) 地图登记。

## 3. 怎么写

1. 文件名 `YYYYMMDD-<topic>.md`；头部状态行 `待对端 / 进行中 / 已闭环（版本/日期）`。
2. 正文给**列级契约 + 可执行验收 + 什么操作会破坏它**；不写会过期的行数/计数（指向 manifest/metrics）。
3. 闭环后：回刷状态行并注明对端版本 → 同步 `CONTRACTS.md`/`CHANGELOG`/`HANDOVER` → 更新本索引。
