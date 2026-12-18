# AGENTS.md — name_marked Agent 准则

> 文档ID：NM-AGT-001｜状态：生效 v1.2｜归属：主会话｜生效：2026-12-18｜适用范围：任何 Agent 在本仓工作，开工前先读完本文件。

## 0. 你所在的位置

- 本仓是**识别算法库**：5 个姓名属性 guesser + 训练/批处理/导出脚本；不产标签体系、不做展示产品。
- 下游 `name_nlp` 消费 3 张 CSV；对外契约唯一书写处是 [CONTRACTS.md](CONTRACTS.md)，改契约先走对端 `docs/requests/` 工单。
- 只在本仓写；`../yiAgent` 与其他项目仓只读。

## 1. 必读顺序（不得跳读）

1. 本文件 → [docs/HANDOVER.md](docs/HANDOVER.md) → [CONTRACTS.md](CONTRACTS.md) → 要改的模块与测试。
2. 动手前先跑 `bash scripts/check.sh`；读 HANDOVER §5、§9 再改。

## 2. 硬纪律（违反即回滚并上报）

1. **敏感个人数据永不入 git**：`有效数据.txt`（姓名+身份证式编码）不留档/不备份/不提交；已入 `.gitignore`，处置规则见 `docs/有效数据-格式契约.md`。
2. **不伪造证据**：写“已验证”必须附命令与真实输出；没跑就写“未验证”。
3. **不扩大写范围**：只改任务声明内文件；范围外问题写进回执，不顺手修。
4. **契约只增不改**：列名/列序/编码/小数位/键集关系变更 = 破坏性变更，先工单 + 下游签收。
5. **Git 边界（GIT-14/D-032）**：只禁 `pull`/`push`/`reset`/`checkout`/改历史；本地 `add`/`commit` 允许（作者 `yiAgent`，body 带 `AI-Harness:`/`AI-Model:` trailer）；不要求 GitHub CLI，GitHub Desktop 可用；pull 不是 commit 前置；除任务明确授权不得建/切分支；发版/tag 仍只由业主签字。
6. 模型表 CSV 不入库（仅 pkl 入库）；不得把 `namecore/tables/*.csv`、`data/holdout.txt` 加入暂存区。

## 3. 停问条件（只这 5 类）

需求歧义且文档无法裁决｜破坏性/不可逆操作｜对外发布或通知下游｜隐私合规裁定｜跨项目架构取舍；其余自决并留痕，必须问时给“选项 A/B + 影响 + 建议”。

## 4. 验证命令

```bash
bash scripts/check.sh                        # 门禁：单元测试 + 锚点自检
python3 tests/test_guessers.py               # 单元测试
python3 tests/anchor_check.py                # 锚点自检（训练机/CSV 齐备）
python3 tests/anchor_check.py --skip-missing # 干净克隆（无 CSV）缺失项记 SKIP
```

## 5. 交付前自检

`git status --porcelain` 为空且改动只在写范围；`bash scripts/check.sh` 退出码 0；[docs/CHANGELOG.md](docs/CHANGELOG.md) 已留痕；有审计轮次时 `audit/<轮次>/AUDIT-RECEIPT.md` 已写（本轮 `audit/review-1218/`；历史 `audit/rNN/`、`audit/review-1213/`、`audit/review-1214/` 不覆盖，确需更正另写勘误；问题ID/commit/命令/输出齐全）；引用 git 身份输出（姓名/邮箱）前必须按 SEC-01 脱敏。
