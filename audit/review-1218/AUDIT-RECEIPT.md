# name_marked 审计回执 — 2026-12-18

> 回执ID：`RCPT-NM-20261218-01`｜对应报告ID：`none`（本轮为自审，无 L2 报告；自审不替代 L2）
> 审计轮次：`review-1218`｜整改执行：DSH 编码会话（lead，自审/自修/自验）｜回执提交：`2026-12-18`｜复验状态：待复验
> 整改基线：`audit/review-1214/AUDIT-RECEIPT.md`（上一轮）｜整改起点 HEAD：`77a39661ceb0b9419883d9bae09ef4ae6b5e4175`
> 整改提交：`088f86b4b8846982abd32c08449faba8a59e355e`（`088f86b`）｜回执提交：`dd1a0a4`｜交付 HEAD：见 §6 末行（提交后以 `git rev-parse HEAD` 为准）
> 自检：在 `/Users/wainshine/newAI/name_marked` 执行 `python3 ../yiAgent/scripts/project_selfcheck.py --project name_marked --repo "$PWD" --json` → `result: PASS`（摘要见 §6）

## 1. 整改总览

**基线快照（2026-12-18 19:26 +08，开工时 `git rev-parse HEAD` / `git branch --show-current` / `git status --short`）**

| 仓 | HEAD | 分支 | `git status --short` | 基线清单 |
|---|---|---|---|---|
| 本仓 `/Users/wainshine/newAI/name_marked` | `77a39661ceb0b9419883d9bae09ef4ae6b5e4175` | `main` | 空 | 空（基线清单为空，本轮结束时须为空） |
| 治理仓 `/Users/wainshine/newAI/yiAgent`（只读） | `db200e5a3f1a4b0c738a2a85bb9a83bc39889111` | `main` | 空 | —（未改） |

| 项 | 数量 | 说明 |
|---|---|---|
| 报告问题总数 | 6 | 自审发现，编号 SELF-NM-1218-01..06（无治理报告，ID 由本会话按发现顺序编号） |
| 已闭环 | 6 | 全部闭环 |
| 部分完成 | 0 | — |
| 未整改 | 0 | — |
| 申请豁免 | 0 | — |

一句话结论：review-1218 自审 P0=1（当前树 SEC-01 PII）、P1=0、P2=3、P3=2，全部闭环（整改提交 `088f86b`）；`project_selfcheck` 基线 FAIL → PASS，工程门禁 39 PASS / 0 SKIP / 0 FAIL；历史 PII 命中按业主 2026-12-18 D-035 风险接受并登记，不重写历史；自审不替代 L2，待 L2 复验。

自审范围与方法：按治理仓 `docs/14-项目注册与接入.md` §14.3.1 自服务闭环、`docs/05-审计规范.md`（AUD-01/02/12/14/23/24/25）与十维 D1–D10，在 `77a3966` 干净树上先跑 `project_selfcheck --json`、`--run-tests --history --json`、`bash scripts/check.sh --full`、`audit_projects`、`check_handover`、`check_drift`、`check_links`、`check_boundary`、`check_secrets`（当前树+历史）；核对 `data/MANIFEST.json` 5 个文件 sha256/bytes、版本源一致性、`git archive` 干净副本。治理仓只读，未改 registry、未 push/tag/建分支。

**十维覆盖（AUD-11，自审）**

| 维度 | 结论 | 证据（命令/摘要） |
|---|---|---|
| D1 文档一致性与完整 | 发现问题 SELF-NM-1218-02/05（已修）；最终 0 断链、交接不合格 0 | `grep -n "review-1218"`；`check_links --root .` → 未发现断链；`check_handover` → 不合格 0 |
| D2 需求覆盖 | 无新增跨仓 REQ；`docs/requests/README.md` 现行 0；历史 2 条已闭环；本轮 CHANGELOG 五要素已记 | `docs/requests/README.md`；`docs/CHANGELOG.md` review-1218 |
| D3 代码质量 | 本轮未改业务代码；`python3 -m compileall -q namecore scripts tests` exit 0；无 `breakpoint(`/`pdb`/`except: pass` 命中 | compileall；`grep -rnE ... namecore scripts tests` → 无命中 |
| D4 测试有效性与覆盖 | `bash scripts/check.sh --full` 39 PASS / 0 SKIP / 0 FAIL；57 单元测试 OK；clean archive 18 PASS / 12 SKIP / 0 FAIL | 见 §3 / §6 |
| D5 数据/产物可复现 | `data/MANIFEST.json` 5/5 文件 sha256+bytes 一致（ALL_OK）；本轮未产生运行台账 | MANIFEST 校验脚本；`runs/` 未改 |
| D6 契约合规 | `CONTRACTS.md` 未改；3 张契约 CSV 与 5 个 guesser 锚点全过 | `bash scripts/check.sh --full`（锚点 39 PASS） |
| D7 隐私与安全 | P0 当前树 PII 已脱敏；`check_secrets` 当前树 0 风险；`--history` 0 风险 + 2 项按 D-035 登记例外；敏感文件仍被忽略 | `check_secrets --path . [--history]`；见 §3 SELF-NM-1218-01/04 |
| D8 版本与变更记录 | `VERSION`=2.2.4 与 `namecore.__version__`、README 标题一致；新增 review-1218 CHANGELOG 条目；无发版/tag | `check.sh` "版本源一致: 2.2.4" |
| D9 资源与性能 | 本轮无运行/性能改动；仓库改动均为 ≤15KB 文本；最大入库文件为既有 `solar_name.csv.pkl` 10,754,901 B（<50MB 禁入阈值） | `ls -l namecore/tables/*.pkl`；`git diff --stat 77a3966..088f86b` |
| D10 可维护性与交接 | HANDOVER `audit_round=review-1218`、`audit_baseline=77a3966…`、待办/§1/§11 已更新；`check_handover` 不合格 0；HANDOVER 五段可复制复跑 | `grep -n "audit_round" docs/HANDOVER.md`；`check_handover` |

## 2. 问题闭环明细

> 一条问题一行，问题ID 由本轮自审按发现顺序编号；本轮无 L2 报告，故未改任何既有报告编号。

| 问题ID | 等级 | 整改动作（改了什么） | 修改文件 | commit | 复现/验证命令 | 实际结果 | 自检结论 |
|---|---|---|---|---|---|---|---|
| SELF-NM-1218-01 | P0 | review-1213 回执第 146 行含业主真实姓名/邮箱（SEC-01 HIGH×2，`--history` 另 2 条）；当前树最小脱敏，新增勘误，并按 D-035 登记历史命中 | `audit/review-1213/AUDIT-RECEIPT.md`; `audit/review-1213/ERRATUM-20261218.md`; `registry/secrets-history-allowlist.yaml`; `.gitignore`; `docs/CHANGELOG.md`; `docs/HANDOVER.md` | `088f86b` | `python3 ../yiAgent/scripts/check_secrets.py --path . --history --fail-on high --quiet` | `check_secrets: 0 项风险；2 项已登记例外`（修复前当前 2 HIGH / history 4 HIGH） | 已闭环 |
| SELF-NM-1218-02 | P2 | 轮次指针/元数据从 review-1214 同步到 review-1218：AGENTS §5、README 回执入口/目录树、docs/README 审计行、HANDOVER audit_round/audit_baseline/状态/待办/§1/§11 | `AGENTS.md`; `README.md`; `docs/README.md`; `docs/HANDOVER.md` | `088f86b` | `grep -n "review-1218" AGENTS.md README.md docs/README.md docs/HANDOVER.md`；`python3 ../yiAgent/scripts/check_handover.py --root /Users/wainshine/newAI --projects name_marked` | 4 文件均命中 review-1218；`audit_round：review-1218`、`audit_baseline：77a3966…`；check_handover 不合格 0（✅） | 已闭环 |
| SELF-NM-1218-03 | P2 | 新增 review-1218 CHANGELOG 条目（为什么改/改了什么/新契约/破坏条件/对端引用） | `docs/CHANGELOG.md` | `088f86b` | `grep -n "review-1218" docs/CHANGELOG.md` | 第 10 行起新增本轮条目，五要素齐全（`### 为什么改` 等 5 节） | 已闭环 |
| SELF-NM-1218-04 | P2 | `.gitignore` 的 `secret*.yaml` 误伤 `registry/secrets-history-allowlist.yaml`；加负向例外 `!registry/secrets-history-allowlist.yaml`，凭据忽略层保留 | `.gitignore` | `088f86b` | `git check-ignore -v .env .env.local`；`git ls-files registry/secrets-history-allowlist.yaml`；`git show --stat --oneline 088f86b` | `.env`/`.env.local` 仍命中 `.gitignore:14/15`；allowlist 已入库（`088f86b` 9 文件之一） | 已闭环 |
| SELF-NM-1218-05 | P3 | `docs/README.md` 唯一位置约定补“审计回执勘误”“历史隐私扫描例外（SEC-01）”，活文档索引日期更新到 2026-12-18 | `docs/README.md` | `088f86b` | `grep -n "ERRATUM\|secrets-history-allowlist" docs/README.md` | 第 21–22 行新增两类位置约定；文档元数据 v1.3 / 2026-12-18 | 已闭环 |
| SELF-NM-1218-06 | P3 | HANDOVER §4 坑清单补第 12 条“git 身份输出必须脱敏”，AGENTS §5 同步该纪律；并将 `git log --format` 占位符写法改写，避免 check_handover 误报 | `docs/HANDOVER.md`; `AGENTS.md` | `088f86b` | `grep -n "git 身份输出必须脱敏" docs/HANDOVER.md`；`python3 ../yiAgent/scripts/check_handover.py --root /Users/wainshine/newAI --projects name_marked` | 第 140 行命中；不再有 `<…>` 模板占位符警告；check_handover 不合格 0 | 已闭环 |

**填写规则**：`修改文件`写相对路径，多个用 `;` 分隔；`commit` 为包含该修改的整改提交 `088f86b`；`复现/验证命令`在仓库根或治理仓根可独立运行；`自检结论`仅取 `已闭环`/`部分完成`/`未整改`。回执在 `dd1a0a4` 新增、随交付提交刷新，不改变上述整改内容。

## 3. 逐条证据

### SELF-NM-1218-01（review-1213 回执当前树含业主真实姓名/邮箱 — SEC-01）

- **原问题与证据**（本轮自审）：

```text
命令：python3 ../yiAgent/scripts/project_selfcheck.py --project name_marked --repo "$PWD" --json
输出：result=FAIL｜head=77a3966｜dirty=false｜check_secrets exit=1｜"check_secrets: 2 项风险（high=2）"
命令：python3 ../yiAgent/scripts/check_secrets.py --path . --fail-on high
输出：[HIGH] 2 项
  - SEC-01 audit/review-1213/AUDIT-RECEIPT.md:146 — 邮箱地址（个人隐私）
  - SEC-01 audit/review-1213/AUDIT-RECEIPT.md:146 — 姓名-邮箱身份映射（显示名+邮箱）
命令：python3 ../yiAgent/scripts/check_secrets.py --path . --history --fail-on high
输出：[HIGH] 4 项（当前树 2 + 历史提交 9f4d9f9 同文件 2）
依据：治理仓 2026-12-18 版 check_secrets 新增邮箱/姓名-邮箱身份检测；docs/04 SEC-01（个人邮箱/姓名-身份映射为 P0）；
      D-035：业主接受本人姓名/邮箱的历史公开风险，当前树已脱敏、历史不重写。
```

- **整改后证据**：

```text
命令：python3 ../yiAgent/scripts/check_secrets.py --path . --fail-on high --quiet
输出：check_secrets: 0 项风险（exit 0）
命令：python3 ../yiAgent/scripts/check_secrets.py --path . --history --fail-on high --quiet
输出：check_secrets: 0 项风险；2 项已登记例外（exit 0）
命令：grep -n "已脱敏" audit/review-1213/AUDIT-RECEIPT.md
输出：146:输出：16 【已脱敏】 <【已脱敏邮箱】>（本轮前全部提交；2026-12-18 按 SEC-01/D-035 脱敏，见 ERRATUM-20261218.md）
命令：python3 ../yiAgent/scripts/project_selfcheck.py --project name_marked --repo "$PWD" --run-tests --history --json
输出：result=PASS｜head=088f86b｜dirty=false｜check_secrets 0（2 项已登记例外）｜check_test_gate exit 0（Ran 57 tests, OK）
时间：2026-12-18 19:33
```

- **回归测试**：`bash scripts/check.sh --full` → 39 PASS / 0 SKIP / 0 FAIL；`project_selfcheck --run-tests --history` PASS。
- **关联变更**：CHANGELOG review-1218；CONTRACTS 未变（无契约变更）。

### SELF-NM-1218-02（轮次指针与 HANDOVER 元数据仍停 review-1214 — DOC-03/DOC-07/AUD-14/§14.3.1-6）

- **原问题与证据**（本轮自审）：

```text
命令：grep -rn "review-1214\|review-1213\|本轮" --include='*.md' . | grep -v '^./audit/'
输出（整改前）：AGENTS.md:40 本轮 audit/review-1214；README.md:29/106 本轮 review-1214；
      docs/README.md:20 存量治理轮次 … review-1214；docs/HANDOVER.md:8-9 audit_round review-1214 /
      audit_baseline 9f4d9f91…；docs/HANDOVER.md:22、277 review-1214 待复验/下一步。
依据：docs/14 §14.3.1 步骤 6 要求每轮同步 docs/README、HANDOVER（日期/轮次/基线/待办/下一步）、AGENTS、README；
      AUD-14：HANDOVER 的 audit_round/audit_baseline 指向本轮。
```

- **整改后证据**：

```text
命令：grep -n "review-1218" AGENTS.md README.md docs/README.md docs/HANDOVER.md
输出：AGENTS.md:40（本轮 audit/review-1218/；历史不覆盖，更正另写勘误）；README.md:29/106（本轮 review-1218）；
      docs/README.md:20（存量治理轮次含 review-1218）；docs/HANDOVER.md:8/9/14/17/23/46/280
命令：grep -n "audit_round\|audit_baseline" docs/HANDOVER.md | head -1
输出：9:> writer/until：DSH 编码会话（lead） / 2026-12-18｜audit_round：review-1218｜audit_baseline：`77a39661ceb0b9419883d9bae09ef4ae6b5e4175`
命令：python3 ../yiAgent/scripts/check_handover.py --root /Users/wainshine/newAI --projects name_marked
输出：check_handover 1.0.0｜项目 1｜外围豁免 0｜不合格 0
      ✅ name_marked（exit 0）
时间：2026-12-18 19:33
```

- **回归测试**：`check_handover` 不合格 0；`check_drift` 漂移 0；`check_links --root .` 未发现断链。
- **关联变更**：CHANGELOG review-1218；HANDOVER §0/§1/§4/§11；docs/README 元数据 v1.3。

### SELF-NM-1218-03（CHANGELOG 缺 review-1218 条目 — AUD-12/变更留痕）

- **原问题与证据**（本轮自审）：

```text
命令：grep -n "review-1218" docs/CHANGELOG.md（整改前）
输出：none（最新条目为 review-1214；本轮隐私脱敏/勘误/例外登记未留痕）
依据：05 审计规范"改代码必须同步写清前因后果（CHANGELOG 五要素）"；docs/14 §14.3.1 步骤 6 本轮文档同步。
```

- **整改后证据**：

```text
命令：grep -n "review-1218" docs/CHANGELOG.md
输出：10:## 未发版（review-1218 存量项目自审整改，2026-12-18）
      ……14/17/31/32/49 行引用 review-1218
命令：sed -n '10,50p' docs/CHANGELOG.md | grep -n '^### '
输出：为什么改 / 改了什么 / 新契约是什么 / 什么操作会破坏它 / 对端仓库条目引用（5 节齐全）
时间：2026-12-18 19:33
```

- **回归测试**：`check_links --root .` 未发现断链；`check_drift` 漂移 0。
- **关联变更**：CHANGELOG review-1218；CONTRACTS 未变。

### SELF-NM-1218-04（`.gitignore` 误伤历史扫描例外登记 — GIT-01）

- **原问题与证据**（本轮自审，实施中发现）：

```text
命令：git check-ignore -v registry/secrets-history-allowlist.yaml（新增文件后、.gitignore 放行前）
输出：.gitignore:26:secret*.yaml	registry/secrets-history-allowlist.yaml
命令：git status --short（同一时点）
输出：未出现 registry/（allowlist 被忽略，无法随本轮提交）
依据：GIT-01 .gitignore 覆盖七层但不能屏蔽本仓按 D-035 登记的合法治理文件。
```

- **整改后证据**：

```text
命令：git check-ignore -v .env .env.local
输出：.gitignore:14:.env	.env / .gitignore:15:.env.*	.env.local（凭据忽略仍生效）
命令：git ls-files registry/secrets-history-allowlist.yaml
输出：registry/secrets-history-allowlist.yaml
命令：git show --stat --oneline 088f86b | grep allowlist
输出：registry/secrets-history-allowlist.yaml | 15 +++++++++++++++
时间：2026-12-18 19:33
```

- **回归测试**：`git ls-files -ci --exclude-standard` 为空（新规则未误忽略已跟踪文件）；`check_secrets` 当前树 0 风险。
- **关联变更**：CHANGELOG review-1218；`.gitignore` 新增负向例外。

### SELF-NM-1218-05（docs 文档地图未登记勘误/例外登记位置 — DOC-07）

- **原问题与证据**（本轮自审）：

```text
命令：grep -n "ERRATUM\|secrets-history-allowlist" docs/README.md（整改前）
输出：none（文档地图无审计勘误与历史扫描例外登记位置；新文档类型未定位）
依据：DOC-07 文档地图=磁盘；新文档先登记本表再创建。
```

- **整改后证据**：

```text
命令：grep -n "ERRATUM\|secrets-history-allowlist" docs/README.md
输出：21:| 审计回执勘误 | `audit/<轮次>/ERRATUM-<YYYYMMDD>.md`（不覆盖原回执；如 `audit/review-1213/ERRATUM-20261218.md`） | … |
      22:| 历史隐私扫描例外（SEC-01） | `registry/secrets-history-allowlist.yaml`（仅历史扫描，当前树不放宽） | … |
      20:…存量治理轮次 `audit/review-1213/`、`audit/review-1214/`、`audit/review-1218/`…
时间：2026-12-18 19:33
```

- **回归测试**：`check_links --root .` 未发现断链；`docs/README.md` 元数据 v1.3 / 2026-12-18。
- **关联变更**：CHANGELOG review-1218。

### SELF-NM-1218-06（HANDOVER 坑清单缺 git 身份输出脱敏教训 — D10/防复发）

- **原问题与证据**（本轮自审）：

```text
命令：git show 77a3966:docs/HANDOVER.md | grep -c "git 身份输出"
输出：0（§4 坑清单未记录“引用 git 身份输出必须脱敏”，同类事故可能复发）
依据：D10 可维护性与交接；AUD-12 留痕；AGENTS §2 不伪造证据/不扩大写范围。
```

- **整改后证据**：

```text
命令：grep -n "git 身份输出必须脱敏" docs/HANDOVER.md
输出：140:12. **git 身份输出必须脱敏**：引用 `git log --format` 的身份输出（作者名 + 邮箱）时按 SEC-01 脱敏…；2026-12-18 起 `check_secrets` 会检出邮箱/姓名-邮箱身份映射。
命令：grep -n "git 身份输出" AGENTS.md
输出：40:…引用 git 身份输出（姓名/邮箱）前必须按 SEC-01 脱敏。
命令：python3 ../yiAgent/scripts/check_handover.py --root /Users/wainshine/newAI --projects name_marked
输出：不合格 0；✅ name_marked（无占位符警告，exit 0）
时间：2026-12-18 19:33
```

- **回归测试**：`check_handover` 不合格 0；`check_links` 无断链。
- **关联变更**：HANDOVER §4 坑 12；AGENTS §5。

## 4. 未闭环与豁免

| 问题ID | 状态 | 卡点 | 计划完成 | 申请豁免？ |
|---|---|---|---|---|
| — | — | 本轮 6 项已全部闭环，无未闭环项 | — | — |

说明：历史 PII 命中（commit `9f4d9f9`，1 文件 2 条 SEC-01）按业主 2026-12-18 既有决定 D-035（接受本人姓名/邮箱的历史公开风险；当前树已脱敏，历史不重写）处理，并在本仓 `registry/secrets-history-allowlist.yaml` 登记；这是对业主既有风险接受的落地，不是本轮新增豁免申请，当前树扫描不放宽（`check_secrets` 当前 0 风险）。若业主后续要求清理历史，另按 GIT-06 决策。

## 5. 残留风险与说明

- **基线与未提交改动**：基线清单为空（本仓 `git status --short` 空）；最终提交后 `git status --short` 仍为空（见 §6）。治理仓只读，未改、未提交、未 push/tag；`registry/projects.yaml` 等被动索引属治理侧。
- **历史隐私**：`audit/review-1213/AUDIT-RECEIPT.md` 原文含业主姓名/邮箱的提交 `9f4d9f9` 仍在 git 历史（按 GIT-06/AUD-25 不重写）；当前树已脱敏并有勘误 `audit/review-1213/ERRATUM-20261218.md`；本仓 allowlist 引用 D-035，至 2027-12-31 失效（过期按 fail-closed）。`audit/review-1214/AUDIT-RECEIPT.md` 的“check_secrets --history 0 风险”是 2026-12-14 扫描器结果，不改历史回执，以本回执/勘误为准。
- **继承未闭环（非本轮新增、非本轮范围）**：W1 批历史提交作者为业主身份、无 AI trailer（GIT-14 不合规，按 GIT-06 不改史）；`data/ref/nameb.txt`、`data/samples/明代进士人名1.2w.txt` 来源 URL 未登记（P3；内容已核无个人信息，`data/README.md` §5）；`export_gender_guess.py:25` 硬编码 name_nlp 路径（COD-11 边界基线内既有项）；v2.2.0 训练运行无台账且输入已删、不可重建（`runs/README.md` §4）；2010s+ 真实数据源（P1 路线图阻塞项，需新数据源）。
- **环境差异**：本机契约 CSV/产物齐备，`bash scripts/check.sh --full` 为 39 PASS / 0 SKIP / 0 FAIL；`git archive HEAD` 干净副本为 18 PASS / 12 SKIP / 0 FAIL（SKIP 为契约 CSV 不在场，属预期）；`check_secrets` 提示 7 个 >1024KB 文本超过默认单文件上限未扫描（治理工具固有盲区，当前树 0 命中）。
- **未提交改动**：无（§6 所列验证在 HEAD `088f86b`、工作区干净时执行；本回执 `dd1a0a4` 与 HANDOVER 收尾改动随交付提交，交付 HEAD 见 §6 末行）。
- **范围外**：未改治理仓、其他项目或历史回执正文（review-1213 仅第 146 行按 SEC-01 最小脱敏并另写勘误）；未改 registry、未 pull/push/reset/checkout/改历史、未建/切分支。

## 6. 验收记录（以治理侧 `reports/CURRENT.md` 与审计台账为准）

| 复验项 | 做法 | 结果 |
|---|---|---|
| 工程门禁 | `bash scripts/check.sh --full` @ `088f86b` | 通过（39 PASS / 0 SKIP / 0 FAIL，版本源一致 2.2.4，exit 0） |
| 治理自检（默认） | `python3 ../yiAgent/scripts/project_selfcheck.py --project name_marked --repo "$PWD" --json` @ `088f86b` | PASS（`dirty: false`；audit_projects issues=0；check_handover ✅；check_drift ✅；check_secrets 0） |
| 治理自检（完整） | `python3 ../yiAgent/scripts/project_selfcheck.py --project name_marked --repo "$PWD" --run-tests --history --json` @ `088f86b` | PASS（check_secrets 0 + 2 项已登记例外；check_test_gate exit 0：Ran 57 tests, OK） |
| 抽查 SELF-NM-1218-01 | `python3 ../yiAgent/scripts/check_secrets.py --path . --history --fail-on high --quiet` | 通过（0 项风险；2 项已登记例外） |
| 抽查 SELF-NM-1218-02 | `grep -n "review-1218" AGENTS.md README.md docs/README.md docs/HANDOVER.md`；`check_handover` | 通过（4 文件命中；不合格 0） |
| 抽查 SELF-NM-1218-03 | `grep -n "review-1218" docs/CHANGELOG.md` | 通过（第 10 行起新条目，五要素齐全） |
| 抽查 SELF-NM-1218-04 | `git check-ignore -v .env .env.local`；`git ls-files registry/secrets-history-allowlist.yaml` | 通过（凭据仍忽略；allowlist 已入库） |
| 抽查 SELF-NM-1218-05 | `grep -n "ERRATUM\|secrets-history-allowlist" docs/README.md` | 通过（第 21–22 行新增位置约定） |
| 抽查 SELF-NM-1218-06 | `grep -n "git 身份输出必须脱敏" docs/HANDOVER.md` | 通过（第 140 行） |
| 复现证据有效性 | 上述命令在仓库根/治理仓根可独立运行 | 命令不依赖临时环境变量，输出与回执一致 |
| 干净归档副本 | `git archive HEAD` → `/tmp` 新目录 `bash scripts/check.sh` | 通过（18 PASS / 12 SKIP / 0 FAIL，exit 0） |
| 是否引入新问题 | `python3 ../yiAgent/scripts/audit_projects.py --root /Users/wainshine/newAI --projects name_marked --no-write` | 无新增（问题 0 项，P0/P1/P2/P3=0） |
| 边界扫描 | `python3 ../yiAgent/scripts/check_boundary.py --all --baseline ../yiAgent/registry/boundary-baseline.json` | 通过（基线 70 项｜新增 0｜已修复 0） |
| 数据登记复核 | `data/MANIFEST.json` 逐文件 sha256/bytes 对账 | 通过（5/5 一致，ALL_OK） |
| 历史密钥 | `python3 ../yiAgent/scripts/check_secrets.py --path . --history --fail-on high --quiet` | 0 项风险；2 项已登记例外（D-035） |
| 回执交付 HEAD | 提交后 `git log -1 --format=%H -- audit/review-1218/AUDIT-RECEIPT.md` 应等于 `git rev-parse HEAD`；`git status --short` 为空 | 交付提交后复核 |

- 复验人：待 L2（自审不替代 L2）｜复验日期：`—`｜结论：待 L2 复验（自审：P0=0、P1=0、P2 3/3 闭环、P3 2/2 闭环）
- 签字：不需要人工 md 签字；验收结论以 `reports/CURRENT.md` 当前记录与审计台账（`reports/audits/INDEX.md`）为准（AUD-27）；本回执为业务仓自服务回执。
