# runs/ —— 运行台账（run ledger）

> 文档ID：NM-RUN-001｜状态：生效 v1.0｜归属：主会话｜生效：2026-12-13
> 依据：yiAgent [10-数据与同步](../../yiAgent/docs/10-数据与同步.md) §10.3 + [附录 10.3.6](../../yiAgent/docs/appendix/10-数据与同步-附录.md)（DAT-11）。manifest 描述**数据集**（见 [data/MANIFEST.json](../data/MANIFEST.json)），运行台账描述**一次执行**。

## 1. 形态（二选一，本仓固定用 ②）

- ② `runs/<run_id>/manifest.json`：一次运行一目录、一个 JSON。
- 选择理由：本仓训练/评估/导出/批处理都是"一次执行产出多个产物"的管线，一目录一次便于携带产物清单；仓库预暂存门禁只放行 data-like 目录下的 `.md/.json`，`runs/_ledger.jsonl` 会被拦截，故不采用 ① `_ledger.jsonl`（不混用两种形态）。
- **只追加**：历史运行目录不改写；失败/部分成功也记（`status=failed|partial` + `error`）。

## 2. 必记字段（DAT-11 / 附录 10.3.6）

`run_id` · `started_at` · `finished_at`/`elapsed_s` · `command` · `git` · `git_dirty` · `inputs`（含 sha256）· `outputs`（路径 + 行数 + sha256）· `status`（`success|failed|partial`）· `error`。

可扩展：`run_type`（`train|evaluate|export|batch|verify`）、`purpose`、`notes`。

## 3. 何时写

- `scripts/train.py`（训练）、`scripts/evaluate.py`（评估）、`scripts/export_*.py`（导出）、`scripts/batch_guess.py`（批量产物）每次运行后必须写一条。
- 输入含敏感数据（`有效数据.txt`/`data/holdout.txt`）时：**只记路径与 sha256**，禁止把内容或个体姓名写进台账（SEC-01）。
- 单次运行的大产物写仓外或 `/tmp`，本目录只入台账与说明。

## 4. 历史缺口

- v2.2.0 训练批（2026-08-06，输入 `有效数据.txt`，3,327 万行）早于台账机制，且输入为敏感数据、本机副本已删：**不可重建**，不补录伪造条目；其聚合结果保留在 [data/train_stats.json](../data/train_stats.json)。
- 自 2026-12-13（review-1213）起，新运行必须追加一条。

## 5. 现有台账

| run_id | 类型 | 状态 | 说明 |
|---|---|---|---|
| `20261213-review1213-batch1` | batch（冒烟） | success | `batch_guess.py` 批量标记 1,000 行（gender）；详见 `runs/20261213-review1213-batch1/manifest.json` |
