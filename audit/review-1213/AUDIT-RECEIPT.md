# name_marked 审计回执 — 2026-12-13

> 回执ID：`RCPT-NM-20261213-01`｜对应报告ID：`none`（本轮为自审，无 L2 报告；自审不替代 L2）
> 审计轮次：`review-1213`｜整改执行：DSH 编码会话（lead，自审/自修/自验）｜回执提交：`2026-12-13`｜复验状态：待复验
> 整改基线：`audit/r01/AUDIT-RECEIPT.md`（上一轮）｜整改起点 HEAD：`4f4516f5f1e38b51b25d8aaf9a97668101c4cf59`
> 当前 HEAD：`9e80eb1`（整改提交 `9e80eb1f285449ffcc2fe11d34523f75071e91c1`；回执交付 HEAD 见 §6 末行）
> 自检：`cd /Users/wainshine/newAI/yiAgent && python3 scripts/project_selfcheck.py --project name_marked --run-tests --json` → `result: PASS`（摘要见 §6）

## 1. 整改总览

| 项 | 数量 | 说明 |
|---|---|---|
| 报告问题总数 | 5 | 自审发现，编号 SELF-NM-01..05（无治理报告，ID 由本会话按发现顺序编号） |
| 已闭环 | 4 | SELF-NM-01..04 |
| 部分完成 | 1 | SELF-NM-05（GIT-06 禁止改史，只能后续合规） |
| 未整改 | 0 | — |
| 申请豁免 | 0 | — |

一句话结论：自审 P0/P1=0；P2×3 全部闭环，P3×2 中 1 项闭环、1 项部分完成（历史提交身份不可改史，已登记并从本轮起按 GIT-14 执行）；自审不替代 L2，待 L2 复验。

自审范围与方法：按 yiAgent `docs/14-项目注册与接入.md` §14.3.1 自服务闭环，读本仓 `AGENTS.md`/`docs/HANDOVER.md`、治理仓 `AGENTS.md`/`docs/QUICKSTART.md`/`docs/14-项目注册与接入.md` §14.3.1/§14.4 与回执模板；核对 B 档文档包、SEC-03 数据定级、DAT-11 台账、API-10 工单、DOC-03 README 九段、GIT-14 提交身份；跑 `project_selfcheck`（默认 + `--run-tests`）、`audit_projects`、`check_handover`、`check_drift`、`check_links`、`check_secrets`（含 `--history`）与 `bash scripts/check.sh --full`。治理仓只读，未改 registry，未 push/tag/建分支。

## 2. 问题闭环明细

| 问题ID | 等级 | 整改动作（改了什么） | 修改文件 | commit | 复现/验证命令 | 实际结果 | 自检结论 |
|---|---|---|---|---|---|---|---|
| SELF-NM-01 | P2 | 新增数据资产登记：来源/隐私级 P2/行数/bytes/sha256/版本/缺口，补齐 SEC-03 点名样本的来源与脱敏声明 | `data/README.md`; `data/MANIFEST.json` | `9e80eb1` | `python3 ../yiAgent/scripts/check_drift.py --root . --projects .`；`python3 -c "import json,hashlib,pathlib; m=json.load(open('data/MANIFEST.json',encoding='utf-8')); print([(f['path'], hashlib.sha256(pathlib.Path(f['path']).read_bytes()).hexdigest()==f['sha256'] and pathlib.Path(f['path']).stat().st_size==f['bytes']) for f in m['files']])"` | 漂移 0 项；5/5 文件 sha256/bytes 一致 | 已闭环 |
| SELF-NM-02 | P2 | 补跨仓工单目录与索引（现行/历史工单、命名与闭环规则）并登记文档地图 | `docs/requests/README.md`; `docs/README.md` | `9e80eb1` | `ls docs/requests/`；`python3 ../yiAgent/scripts/check_links.py --root .` | 索引存在；11 文件 / 57 链接 / 0 断链 | 已闭环 |
| SELF-NM-03 | P2 | 建立运行台账（形态② `runs/{run_id}/manifest.json`）并登记首条真实批量运行 | `runs/README.md`; `runs/20261213-review1213-batch1/manifest.json` | `9e80eb1` | `cat runs/20261213-review1213-batch1/manifest.json`；复跑 command + `shasum -a 256` | status=success；1,000 行；输出 sha256 与台账一致 | 已闭环 |
| SELF-NM-04 | P3 | README 补"为什么做/文档地图/已知限制"三段，目录树补 data/README、runs/、audit/、docs/requests/ | `README.md` | `9e80eb1` | `grep '^## ' README.md` | 12 个二级标题，九段语义齐 | 已闭环 |
| SELF-NM-05 | P3 | 历史提交身份登记为 known_gap；本轮提交改用 `yiAgent` 作者 + `AI-Harness/AI-Model` trailer；按 GIT-06 不改历史 | `docs/HANDOVER.md`; `audit/review-1213/AUDIT-RECEIPT.md` | 本回执提交（交付 HEAD） | `git log --all --format='%an <%ae>'`；`git log -1 --format='%an <%ae>%n%B'` | 历史 16 提交为业主身份、无 trailer；本轮提交 hook 校验通过 | 部分完成（历史不可改） |

## 3. 逐条证据

### SELF-NM-01（data/ 入库数据无来源/隐私级/哈希登记 — SEC-03/DAT-11）

- **原问题与证据**（自审）：

```text
命令：ls data/README.md data/MANIFEST.json
输出：ls: data/README.md: No such file or directory
      ls: data/MANIFEST.json: No such file or directory
依据：yiAgent docs/04-Git与隐私.md 的 SEC-03 明确点名——"name_marked 的 data/samples/待标记NameC-1k.csv、
      明代进士人名1.2w.txt（纯名清单、无手机号/身份映射）按 P2 处置但须补来源与脱敏声明"。
```

- **整改后证据**：

```text
命令：python3 -c "import json,hashlib,pathlib; m=json.load(open('data/MANIFEST.json',encoding='utf-8')); print([(f['path'], hashlib.sha256(pathlib.Path(f['path']).read_bytes()).hexdigest()==f['sha256'] and pathlib.Path(f['path']).stat().st_size==f['bytes']) for f in m['files']])"
输出：[('data/ref/nameb.txt', True), ('data/ref/《通用规范汉字表》（2013年）.txt', True),
      ('data/samples/待标记NameC-1k.csv', True), ('data/samples/明代进士人名1.2w.txt', True),
      ('data/train_stats.json', True)]
      补充逐文件行数核对：rows=1074/8105/1000/12954/1，bytes=5543/32882/8010/89542/719，全部一致（ALL_OK）
时间：2026-12-13 21:12

命令：python3 ../yiAgent/scripts/check_drift.py --root . --projects .
输出：check_drift 1.1.0｜项目 1 个｜漂移 0 项；✅ 未发现文档漂移（含 DAT-11 manifest 字段、DAT-25 数据版本）
时间：2026-12-13 21:12
```

- **回归测试**：`bash scripts/check.sh --full` 39 PASS / 0 FAIL（数据登记不改代码）；`project_selfcheck` PASS。
- **关联变更**：CHANGELOG「未发版（review-1213…）」条目；`data/README.md` §5 登记来源 URL 缺口（P3）；CONTRACTS 未变。

### SELF-NM-02（缺 docs/requests/ 工单索引 — API-10/DOC-06）

- **原问题与证据**（自审）：

```text
命令：ls -d docs/requests
输出：ls: docs/requests: No such file or directory
依据：本仓有跨仓下游（registry downstream: [name_nlp]），docs/01 §2.2 与 API-10 要求跨仓工单落 docs/requests/；
      HANDOVER §0 known_gaps 亦登记"docs/requests/ 工单目录尚未建立"。
```

- **整改后证据**：

```text
命令：ls docs/requests/ && python3 ../yiAgent/scripts/check_links.py --root .
输出：README.md
      check_links 1.0.0｜扫描 11 个 Markdown 文件，检查 57 条相对链接/锚点｜✅ 未发现断链
时间：2026-12-13 21:12
```

- **回归测试**：check_links 0 断链；docs/README.md 地图新增"跨仓工单"行与活文档索引第 4 行。
- **关联变更**：CHANGELOG；`docs/README.md` 地图。

### SELF-NM-03（缺运行台账 — DAT-11 / B 档）

- **原问题与证据**（自审）：

```text
命令：ls -d runs logs
输出：ls: logs: No such file or directory
      ls: runs: No such file or directory
依据：docs/01 §2.2 B 档要求"运行台账（有数据管线/批量产物时）"；train.py/evaluate.py/export_*.py/batch_guess.py
      属数据管线/批量产物，此前只有 data/train_stats.json 最终统计，无 per-run 记录（DAT-11/附录 10.3.6）。
```

- **整改后证据**：

```text
命令：cat runs/20261213-review1213-batch1/manifest.json
输出：run_id=20261213-review1213-batch1；status=success；git=4f4516f；git_dirty=false；
      inputs[0].rows=1000；outputs[0].rows=1000；含 inputs/outputs sha256 与 command（字段见 §2 表）
命令：python3 scripts/batch_guess.py data/samples/待标记NameC-1k.csv --models gender --mode namec --output /tmp/name_marked-review1213-batch.csv
输出：完成: 1,000 行, 耗时 0.0s (26201 行/s)
命令：shasum -a 256 /tmp/name_marked-review1213-batch.csv
输出：703ad6152d34d9516d4f5a06476ddba8922864820e7545b1ef8be891253ada91（与台账 outputs[0].sha256 一致）
时间：2026-12-13 21:09（运行）/ 21:12（对账）
```

- **回归测试**：`bash scripts/check.sh --full` 不受影响；台账形态与暂存门禁/DAT-11 兼容（check_drift 0）。
- **关联变更**：CHANGELOG；`runs/README.md` 登记历史 v2.2.0 训练批不可重建、不补录。

### SELF-NM-04（README 九段语义不全 — DOC-03）

- **原问题与证据**（自审）：

```text
命令：git show 4f4516f:README.md | grep '^## '
输出：## 快速开始 / ## 功能模块 / ## 目录结构 / ## 对外契约 / ## 环境与依赖 / ## 训练与评估 /
      ## 如何跑测试 / ## License / ## 致谢
说明：共 9 个二级标题，但缺 docs/01 §5 要求的"为什么做""文档地图""已知限制"语义段；
      audit_projects 的 DOC-03 只数标题数（≥7 视为合格），脚本未报，属人工判读发现。
```

- **整改后证据**：

```text
命令：grep '^## ' README.md
输出：## 为什么做 / ## 文档地图 / ## 快速开始 / ## 功能模块 / ## 目录结构 / ## 对外契约 /
      ## 环境与依赖 / ## 训练与评估 / ## 如何跑测试 / ## 已知限制 / ## License / ## 致谢
时间：2026-12-13 21:12（12 个二级标题，九段语义齐）
```

- **回归测试**：`audit_projects` 0 问题（DOC-03 通过）；check_links 0 断链。
- **关联变更**：CHANGELOG；README 目录树同步 data/README、runs/、audit/、docs/requests/。

### SELF-NM-05（历史提交身份不符 GIT-14 — 部分完成）

- **原问题与证据**（自审）：

```text
命令：git log --all --format='%an <%ae>' | sort | uniq -c
输出：16 【已脱敏】 <【已脱敏邮箱】>（本轮前全部提交；2026-12-18 按 SEC-01/D-035 脱敏，见 ERRATUM-20261218.md）
命令：git log --all --format='%B' | grep -c 'AI-Harness'
输出：0（本轮前）
依据：docs/CHANGELOG.md W1 条目记载"本轮 W1 整改经业主显式授权由编码会话按批提交"，
      但提交 author/committer 为业主身份、无 AI trailer → 与 GIT-14（Agent 作者统一 yiAgent）不符。
      历史执行主体无法从 git 元数据追溯；按 GIT-06/AUD-25 不得重写历史。
```

- **整改后证据**：

```text
命令：git log -1 --format='%an <%ae>%n%B' 9e80eb1
输出：yiAgent <yiagent@local>
      docs(governance): review-1213 自审整改补登记
      …（body）…
      AI-Harness: DSH
      AI-Model: deepseek-flash
说明：commit-msg hook（GIT-12/GIT-14）校验通过；本轮提交 author=yiAgent。
时间：2026-12-13 21:11
```

- **回归测试**：`python3 ../yiAgent/scripts/check_commit_msg.py --stdin --author yiAgent` 通过；无历史改写。
- **关联变更**：HANDOVER §0 known_gaps；本回执 §5。

## 4. 未闭环与豁免

| 问题ID | 状态 | 卡点 | 计划完成 | 申请豁免？ |
|---|---|---|---|---|
| SELF-NM-05 | 部分完成 | GIT-06 禁止重写历史；当时执行主体无法从 git 元数据追溯，只能后续合规 | 自本轮提交起持续执行（后续 Agent 提交 author=yiAgent + trailer） | 否（不申请豁免） |

说明：P2 已全部闭环；SELF-NM-05 属历史留痕问题，只能"自本轮起合规"、不可回溯修复，故按部分完成登记，不申请豁免。

## 5. 残留风险与说明

- **历史提交身份（GIT-14）**：本轮前 16 个提交 author/committer 均为业主身份、无 AI trailer；按 GIT-06/AUD-25 不改历史；自本轮起 Agent 提交统一 `yiAgent` + `AI-Harness`/`AI-Model`。
- **数据来源缺口（P3）**：`data/ref/nameb.txt`、`data/samples/明代进士人名1.2w.txt` 由初版提交 `628fe43` 带入，上游 URL 未登记；内容已核为公开姓氏/历史人名清单、无手机号/身份证/姓名-身份映射（SEC-03 P2），未升级为 P0/P1。已登记 `data/README.md` §5 与 HANDOVER known_gaps，待追溯补登记。
- **运行台账历史缺口**：v2.2.0 训练批（2026-08-06，输入 `有效数据.txt`，3,327 万行）早于台账机制且输入已删，不可重建；不补录伪造条目，仅保留 `data/train_stats.json` 聚合结果；自本轮回执起新运行必记。
- **check_secrets 大文件盲区**：7 个 >1MB 文本文件未扫描（脚本单文件上限 1024KB，已在治理仓 security 复盘登记）；本轮改动均为文档/JSON，未触及该盲区。
- **环境差异**：本机产物齐备，`bash scripts/check.sh --full` 为 39 PASS/0 SKIP；`git archive` 干净副本为 18 PASS/12 SKIP/0 FAIL（SKIP 为契约 CSV 不在场，属预期，见 HANDOVER §5）。
- **未提交改动**：无（§6 所列验证均在 HEAD `9e80eb1`、工作区干净时执行；回执与 HANDOVER 收尾改动随本回执提交）。
- **范围外**：本仓非 fork 且 registry `upstream: []`，`UPSTREAM.yaml` 不适用（API-12）；治理仓只读，未改/未提交/未 push/tag/未改 registry。

## 6. 验收记录（以治理侧 `reports/CURRENT.md` 与审计台账为准）

| 复验项 | 做法 | 结果 |
|---|---|---|
| 工程门禁 | `bash scripts/check.sh --full` @ HEAD `9e80eb1` | 通过（39 PASS / 0 SKIP / 0 FAIL，退出码 0） |
| 治理自检 | `python3 scripts/project_selfcheck.py --project name_marked --run-tests --json` | PASS（audit_projects 0 问题；check_handover ✅；check_drift 0；check_secrets 0；check_test_gate 实跑 exit 0：Ran 57 tests, OK） |
| 抽查 SELF-NM-01 | 逐文件 sha256/bytes 对账 `data/MANIFEST.json` | 通过（5/5 一致，ALL_OK） |
| 抽查 SELF-NM-02 | `ls docs/requests/` + `check_links.py --root .` | 通过（索引存在；11 文件 / 57 链接 / 0 断链） |
| 抽查 SELF-NM-03 | 复跑 manifest 的 `command` + 输出 sha256 对账 | 通过（1,000 行；sha256 一致） |
| 抽查 SELF-NM-04 | `grep '^## ' README.md` | 通过（12 个二级标题，九段语义齐） |
| 复现证据有效性 | 上述命令在干净 HEAD 重跑 | 可独立运行，输出与回执一致 |
| 干净克隆 | `git archive HEAD` → 新目录 `bash scripts/check.sh` | 通过（18 PASS / 12 SKIP / 0 FAIL，退出码 0） |
| 是否引入新问题 | `python3 scripts/audit_projects.py --root /Users/wainshine/newAI --projects name_marked --no-write` | 无新增（问题 0 项，P0/P1/P2/P3=0） |
| 历史密钥 | `python3 scripts/check_secrets.py --path . --history` | 0 风险（大文件盲区见 §5） |
| 回执交付 HEAD | `git log -1 --format=%H -- audit/review-1213/AUDIT-RECEIPT.md`（提交后复核），应等于 `git rev-parse HEAD` | 提交后复核 |

- 复验人：待 L2（自审不替代 L2）｜复验日期：`—`｜结论：待 L2 复验（自审：P0/P1=0，P2 3/3 闭环，P3 1 闭环 + 1 部分完成）
- 签字：不需要人工 md 签字；验收结论以 `reports/CURRENT.md` 当前记录与审计台账（`reports/audits/INDEX.md`）为准（AUD-27）；本回执为业务仓自服务回执。
