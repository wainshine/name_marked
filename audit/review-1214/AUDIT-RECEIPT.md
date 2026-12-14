# name_marked 审计回执 — 2026-12-14

> 回执ID：`RCPT-NM-20261214-01`｜对应报告ID：`none`（本轮为自审，无 L2 报告；自审不替代 L2）
> 审计轮次：`review-1214`｜整改执行：DSH 编码会话（lead，自审/自修/自验）｜回执提交：`2026-12-14`｜复验状态：待复验
> 整改基线：`audit/review-1213/AUDIT-RECEIPT.md`（上一轮）｜整改起点 HEAD：`9f4d9f91d8a03712e546c75357c43b5aa21ad8fc`
> 整改提交：`bb2418c`（`bb2418cde5b676daceecb8f33696c5903e7e6988`）｜回执提交：`017bf12`｜交付 HEAD：见 §6 末行（提交后以 `git rev-parse HEAD` 为准）
> 自检：`cd /Users/wainshine/newAI/yiAgent && python3 scripts/project_selfcheck.py --project name_marked --run-tests --history --json` → `result: PASS`（摘要见 §6）

## 1. 整改总览

| 项 | 数量 | 说明 |
|---|---|---|
| 报告问题总数 | 4 | 自审发现，编号 SELF-NM-1214-01..04（无治理报告，ID 由本会话按发现顺序编号） |
| 已闭环 | 4 | 全部闭环 |
| 部分完成 | 0 | — |
| 未整改 | 0 | — |
| 申请豁免 | 0 | — |

一句话结论：review-1214 自审 P0/P1=0；P2×2、P3×2 全部闭环（整改提交 `bb2418c`）；工程门禁、治理自检与干净归档副本全绿；自审不替代 L2，待 L2 复验。

自审范围与方法：按 yiAgent `docs/14-项目注册与接入.md` §14.3.1 自服务闭环，读本仓 `AGENTS.md`/`docs/HANDOVER.md`、治理仓 `AGENTS.md`/`docs/QUICKSTART.md`/`docs/14-项目注册与接入.md` §14.3.1/§14.4 与回执模板；核对 B 档文档包、GIT-14/D-032、D-031 证据边界、GIT-01 `.gitignore`、SEC-03、DAT-11、API-10；跑 `project_selfcheck`（含 `--run-tests --history`）、`audit_projects`、`check_handover`、`check_drift`、`check_links`、`check_secrets`（含 `--history`）、`check_boundary`、`bash scripts/check.sh --full` 与 `git archive` 干净副本；复核 `data/MANIFEST.json` 哈希、git 历史敏感文件名与 README 示例输出。治理仓只读，未改 registry、未 push/tag/建分支。

常规门禁复核（未发现问题）：

- `bash scripts/check.sh --full`：39 PASS / 0 SKIP / 0 FAIL，版本源一致 2.2.4，退出码 0。
- `data/MANIFEST.json` 逐文件 sha256/bytes 对账：5/5 一致（ALL_OK）。
- git 历史文件名扫描：`git log --all --pretty=format: --name-only | sort -u | grep -E "有效数据|holdout|\.env|id_rsa|credential|secret"` → `none`。
- `.gitignore` 敏感数据防护仍生效：`有效数据.txt`、`data/有效数据.txt`、`data/holdout.txt` 均命中忽略规则。
- `python3 scripts/audit_projects.py --root /Users/wainshine/newAI --projects name_marked --no-write --skip-size` → 问题 0 项（P0=0 P1=0 P2=0 P3=0）。
- `python3 scripts/check_boundary.py --all --baseline registry/boundary-baseline.json` → 基线 70 项｜新增 0｜已修复 0（`name_marked/scripts/export_gender_guess.py:25` 为历史基线项，见 §5）。

## 2. 问题闭环明细

| 问题ID | 等级 | 整改动作（改了什么） | 修改文件 | commit | 复现/验证命令 | 实际结果 | 自检结论 |
|---|---|---|---|---|---|---|---|
| SELF-NM-1214-01 | P2 | Git 规则文本对齐 GIT-14/D-032：`AGENTS.md` §2.5 补 Git 边界完整口径（只禁 pull/push/reset/checkout/改历史；本地 add/commit 允许；作者 `yiAgent` + trailers；pull 不是 commit 前置）；`docs/HANDOVER.md` §6 与 `docs/CHANGELOG.md` 头部规则替换旧“提交/发版默认由业主本人执行”口径 | `AGENTS.md`; `docs/HANDOVER.md`; `docs/CHANGELOG.md` | `bb2418c` | `git log -1 --format='%an <%ae>' bb2418c`；`git log -1 --format='%B' bb2418c`；`grep -n "Git 边界" AGENTS.md`；`grep -n "git 提交/发版" docs/HANDOVER.md docs/CHANGELOG.md` | author/committer 均为 `yiAgent <yiagent@local>`，body 含 `AI-Harness: DSH`、`AI-Model: deepseek-flash`；三条规则行均为 GIT-14/D-032 口径 | 已闭环 |
| SELF-NM-1214-02 | P2 | `AGENTS.md` §5 交付自检回执路径由 `audit/r<NN>/` 改为 `audit/<轮次>/`（本轮 `audit/review-1214/`；历史 `audit/rNN/` 不覆盖） | `AGENTS.md` | `bb2418c` | `grep -n "audit/<轮次>" AGENTS.md`；`grep -n "audit/r<NN>" AGENTS.md` | 新路径命中（第 40 行）；旧路径无匹配（none） | 已闭环 |
| SELF-NM-1214-03 | P3 | 轮次指针切到 review-1214：README 回执入口/目录树、`docs/README.md` 审计回执行与活文档索引日期、`docs/HANDOVER.md` 状态快照/基线/待办/§1 表/§11；新增 CHANGELOG review-1214 条目 | `README.md`; `docs/README.md`; `docs/HANDOVER.md`; `docs/CHANGELOG.md` | `bb2418c` | `grep -n "review-1214" README.md docs/README.md docs/HANDOVER.md`；`python3 ../yiAgent/scripts/check_handover.py --root /Users/wainshine/newAI --projects name_marked` | 9 行命中 review-1214 指针；check_handover 不合格 0（✅ name_marked） | 已闭环 |
| SELF-NM-1214-04 | P3 | `.gitignore` 补凭据与隐私忽略层（`.env`/`.env.*`/密钥/凭据 JSON 等，保留 `.env.example` 例外），消除 GIT-01 警告 | `.gitignore` | `bb2418c` | `git check-ignore -v .env .env.local`；`grep -n "凭据与隐私" .gitignore`；`python3 ../yiAgent/scripts/audit_projects.py --root /Users/wainshine/newAI --projects name_marked --no-write --skip-size` | `.env`/`.env.local` 命中忽略（`.gitignore:14`/`:15`）；凭据段命中（第 13 行）；audit_projects 问题 0 项 | 已闭环 |

**填写规则**：`修改文件`写相对路径，多个用 `;` 分隔；`commit` 为包含该修改的整改提交 `bb2418c`；`复现/验证命令`在仓库根或治理仓根可独立运行；`自检结论`仅取 `已闭环`/`部分完成`/`未整改`。回执在 `017bf12` 新增、随交付提交刷新，不改变上述整改内容。

## 3. 逐条证据

### SELF-NM-1214-01（Git 提交/身份规则文本与 GIT-14/D-032 不一致 — GIT-14/D-032/AGENTS 模板）

- **原问题与证据**（自审）：

```text
命令：grep -rn "禁止任何 git\|不 commit\|必须 pull\|git 写操作\|业主本人执行\|pull" AGENTS.md docs/*.md README.md
输出：docs/CHANGELOG.md:8:> - **git 提交/发版默认由业主本人执行**；本轮 W1 整改经业主显式授权由编码会话按批提交（不 push、不建/切分支、不改历史），发版仍只由业主签字
      docs/HANDOVER.md:209:- **git 提交/发版默认由业主本人执行**；本轮 W1 整改经业主显式授权由编码会话按批提交（不 push、不建/切分支、不改历史），发版仍只由业主签字
命令：sed -n '22p' AGENTS.md（整改前）
输出：5. 禁止 `git push --force`、`git reset --hard`、重写历史；除任务明确授权不得建/切分支或 push。
依据：yiAgent docs/04-Git与隐私.md GIT-14（Agent 作者统一 `yiAgent`，body 标 `AI-Harness:`/`AI-Model:`）
      与 D-032（只禁 pull/push/reset/checkout/改历史；本地 add/commit 允许；不要求 GitHub CLI；
      pull 不是 commit 前置）；AGENTS 模板 §3.2 已改为完整 Git 边界口径。
      项目 AGENTS 缺本地提交/身份口径，HANDOVER/CHANGELOG 旧口径与现行规则冲突。
```

- **整改后证据**：

```text
命令：grep -n "Git 边界\|git 提交/发版" AGENTS.md docs/HANDOVER.md docs/CHANGELOG.md
输出：AGENTS.md:22:5. **Git 边界（GIT-14/D-032）**：只禁 `pull`/`push`/`reset`/`checkout`/改历史；本地 `add`/`commit` 允许（作者 `yiAgent`，body 带 `AI-Harness:`/`AI-Model:` trailer）……
      docs/HANDOVER.md:210:- **git 提交/发版**：AI 提交身份按 yiAgent GIT-14（作者 `yiAgent`，body 带 `AI-Harness:`/`AI-Model:` trailer）；本地 `add`/`commit` 允许，只禁……
      docs/CHANGELOG.md:8:> - **git 提交/发版**：AI 提交身份按 yiAgent GIT-14（作者 `yiAgent`，body 带 `AI-Harness:`/`AI-Model:` trailer）；本地 `add`/`commit` 允许，只禁……
命令：git log -1 --format='%an <%ae>' bb2418c && git log -1 --format='%B' bb2418c | grep -E 'AI-(Harness|Model):'
输出：yiAgent <yiagent@local>
      AI-Harness: DSH
      AI-Model: deepseek-flash
时间：2026-12-14 20:45
```

- **回归测试**：`bash scripts/check.sh --full` 39 PASS / 0 SKIP / 0 FAIL（退出码 0）；`check_links` 57 条链接 0 断链；`check_drift` 漂移 0 项；提交门禁通过（暂存区 6 文件通过、提交信息合规、check_secrets 0 风险）。
- **关联变更**：CHANGELOG「未发版（review-1214…）」；CONTRACTS 未变（无契约变更）。

### SELF-NM-1214-02（AGENTS 交付自检仍指向 audit/r<NN> 旧回执路径 — D-031/§14.3.1）

- **原问题与证据**（自审）：

```text
命令：grep -n "audit/r<NN>" AGENTS.md（整改前）
输出：40:...有审计轮次时 `audit/r<NN>/AUDIT-RECEIPT.md` 已写（问题ID/commit/命令/输出齐全）。
依据：yiAgent docs/14-项目注册与接入.md §14.3.1 本轮存量治理统一 `audit/review-1214/AUDIT-RECEIPT.md`
      （历史 rNN 不覆盖）；D-031 禁止 audit/r<NN>/evidence/ 逐项小文件；AGENTS §5 仍用旧回执路径，
      会引导下一轮写到错误落点。
```

- **整改后证据**：

```text
命令：grep -n "audit/<轮次>" AGENTS.md
输出：40:...有审计轮次时 `audit/<轮次>/AUDIT-RECEIPT.md` 已写（本轮 `audit/review-1214/`；历史 `audit/rNN/` 不覆盖；问题ID/commit/命令/输出齐全）。
命令：grep -n "audit/r<NN>" AGENTS.md
输出：none（无匹配；旧路径仅保留在 review-1214 CHANGELOG 的问题描述中）
时间：2026-12-14 20:46
```

- **回归测试**：`check_links` 0 断链（AGENTS 引用的 `docs/CHANGELOG.md` 可达）；`check_handover` 不合格 0。
- **关联变更**：CHANGELOG「未发版（review-1214…）」。

### SELF-NM-1214-03（README/文档地图/HANDOVER “本轮”指针停在 review-1213 — DOC-03/DOC-07/AUD-14）

- **原问题与证据**（自审）：

```text
命令：grep -rn "review-1213" README.md docs/README.md docs/HANDOVER.md（整改前）
输出：README.md:29:| 审计回执 | `audit/review-1213/AUDIT-RECEIPT.md`（本轮）；历史 `audit/r01/` |
      README.md:106:├── audit/                           # 审计回执（历史 r01、本轮 review-1213）
      docs/README.md:20:| 审计回执 | `audit/<轮次>/AUDIT-RECEIPT.md`（历史 `audit/rNN/`；存量治理轮次 `audit/review-1213/`）...
      docs/HANDOVER.md:8:> session_type：存量项目自审整改（review-1213）...
      docs/HANDOVER.md:9:> writer/until：DSH 编码会话（lead） / 2026-12-13｜audit_round：review-1213...
      docs/HANDOVER.md:16:- 当前状态：review-1213 自审整改已完成，回执已提交（`audit/review-1213/AUDIT-RECEIPT.md`）...
      docs/HANDOVER.md:21:- review-1213 回执待 L2 复验...
依据：review-1214 已启动；README 的“本轮”与 HANDOVER 的 audit_round/基线/待办/下一步必须指向本轮回执
      `audit/review-1214/AUDIT-RECEIPT.md`（DOC-03/DOC-07/AUD-14），否则下轮接手会读旧轮次。
```

- **整改后证据**：

```text
命令：grep -n "review-1214" README.md docs/README.md docs/HANDOVER.md
输出：README.md:29:| 审计回执 | `audit/review-1214/AUDIT-RECEIPT.md`（本轮）；历史 `audit/review-1213/`、`audit/r01/` |
      README.md:106:├── audit/                           # 审计回执（历史 r01、review-1213；本轮 review-1214）
      docs/README.md:20:...存量治理轮次 `audit/review-1213/`、`audit/review-1214/`...
      docs/HANDOVER.md:8:> session_type：存量项目自审整改（review-1214）...
      docs/HANDOVER.md:9:> writer/until：DSH 编码会话（lead） / 2026-12-14｜audit_round：review-1214｜audit_baseline：`9f4d9f91d8a03712e546c75357c43b5aa21ad8fc`
      docs/HANDOVER.md:16:- 当前状态：review-1214 自审整改已完成，回执已提交（`audit/review-1214/AUDIT-RECEIPT.md`）...
      docs/HANDOVER.md:21:- review-1214 回执待 L2 复验...
      docs/HANDOVER.md:43:| 未发版 | 2026-12-14 | review-1214 存量项目自审整改...
      docs/HANDOVER.md:276:review-1214 回执已提交：交 L2 复验...
时间：2026-12-14 20:46
```

- **回归测试**：`check_handover` 不合格 0（✅ name_marked）；`check_links` 扫描 13 个 Markdown 文件（含本回执）、57 条链接 0 断链；`check_drift` 漂移 0 项；CHANGELOG 新增 review-1214 五要素条目（为什么改/改了什么/新契约/破坏条件/对端引用）。
- **关联变更**：CHANGELOG「未发版（review-1214…）」；HANDOVER §0/§1/§6/§11；docs/README 活文档索引日期。

### SELF-NM-1214-04（.gitignore 缺凭据/隐私忽略层 — GIT-01）

- **原问题与证据**（自审）：

```text
命令：git show 9f4d9f9:.gitignore | grep -nE "env|凭据|secret|key|credential"
输出：none（整改前 .gitignore 仅覆盖 __pycache__/、.DS_Store、.cache_givenname.csv、*.pyc、*_marked.csv、
      data/holdout.txt、有效数据*.txt、namecore/tables/*.csv，共 11 行，无凭据/密钥规则）
基线：audit_projects 的 gitignore 检查为 warn：".gitignore 未见 .env/凭据忽略规则"（当时 issues 合计 0）；
      依据 yiAgent docs/04-Git与隐私.md GIT-01（.gitignore 覆盖七层，凭据层最高优先级）。
```

- **整改后证据**：

```text
命令：git check-ignore -v .env .env.local
输出：.gitignore:14:.env	.env
      .gitignore:15:.env.*	.env.local
命令：grep -n "凭据与隐私" .gitignore
输出：13:# 凭据与隐私（GIT-01 第⑥层）：凭据永不入 git；示例文件可入库
命令：python3 ../yiAgent/scripts/audit_projects.py --root /Users/wainshine/newAI --projects name_marked --no-write --skip-size
输出：完成：1 个项目｜问题 0 项（P0=0 P1=0 P2=0 P3=0）
时间：2026-12-14 20:46
```

- **回归测试**：`git ls-files -ci --exclude-standard` 为空（新规则未误忽略任何已跟踪文件）；`git check-ignore -v --no-index 有效数据.txt data/有效数据.txt data/holdout.txt` 仍命中既有忽略规则（`.gitignore:10`、`.gitignore:6`）；`bash scripts/check.sh --full` 39 PASS。
- **关联变更**：CHANGELOG「未发版（review-1214…）」；CONTRACTS 未变。

## 4. 未闭环与豁免

| 问题ID | 状态 | 卡点 | 计划完成 | 申请豁免？ |
|---|---|---|---|---|
| — | — | 本轮 4 项已全部闭环，无未闭环项 | — | — |

说明：历史遗留项（W1 提交身份不可改史、两个公开/历史数据文件来源 URL 未登记、边界基线内 COD-11 路径硬编码、v2.2.0 训练运行无台账）已在 review-1213 回执与 HANDOVER known_gaps 登记，本轮不重复开号、不申请豁免，见 §5。

## 5. 残留风险与说明

- **历史提交身份（GIT-14）**：本轮前 18 个提交中 16 个 author 为业主身份、无 AI trailer（W1 批），2 个 review-1213 提交与本次整改提交 `bb2418c` 为 `yiAgent <yiagent@local>` + `AI-Harness`/`AI-Model`；按 GIT-06 不改历史，延续 review-1213 §5 登记。
- **数据来源缺口（P3）**：`data/ref/nameb.txt`、`data/samples/明代进士人名1.2w.txt` 由初版提交 `628fe43` 带入，上游 URL 未登记；内容已核为公开姓氏/历史人名清单、无手机号/身份证/姓名-身份映射（P2，SEC-03），延续 `data/README.md` §5 与 HANDOVER known_gaps。
- **边界基线（COD-11）**：`check_boundary --all --baseline registry/boundary-baseline.json` 基线 70 项、新增 0、已修复 0；`name_marked/scripts/export_gender_guess.py:25` 硬编码 name_nlp 路径为既有基线项（HANDOVER §4 坑 6、CONTRACTS §1 已登记），本轮只改文档/规则文本/.gitignore，未改业务代码。
- **运行台账**：v2.2.0 训练批（2026-08-06，输入 `有效数据.txt`）早于台账机制且输入已删、不可重建；不补录伪造条目（`runs/README.md` §4）。本轮未执行 train/evaluate/export/batch，无新运行需登记。
- **环境差异**：本机产物齐备，`bash scripts/check.sh --full` 为 39 PASS / 0 SKIP / 0 FAIL；`git archive HEAD` 干净副本为 18 PASS / 12 SKIP / 0 FAIL（SKIP 为契约 CSV 不在场，属预期，见 HANDOVER §5）。
- **未提交改动**：无（§6 所列验证在 HEAD `bb2418c`、工作区干净时执行；本回执与 HANDOVER 收尾改动随交付提交，交付 HEAD 见 §6 末行）。
- **范围外**：治理仓只读，未改/未提交/未 push/tag/未改 registry；`registry/projects.yaml` 的 `last_commit` 等被动索引由治理侧按回执更新。本仓非 fork 且 registry `upstream: []`，`UPSTREAM.yaml` 不适用（API-12）。

## 6. 验收记录（以治理侧 `reports/CURRENT.md` 与审计台账为准）

| 复验项 | 做法 | 结果 |
|---|---|---|
| 工程门禁 | `bash scripts/check.sh --full` @ HEAD `bb2418c` | 通过（39 PASS / 0 SKIP / 0 FAIL，版本源一致 2.2.4，退出码 0） |
| 治理自检 | `python3 scripts/project_selfcheck.py --project name_marked --run-tests --history --json` @ HEAD `bb2418c` | PASS（`dirty: false`；audit_projects issues=0；audit_evidence_dir 无 evidence；check_handover ✅；check_drift ✅；check_secrets --history 0；check_test_gate 实跑 exit 0：Ran 57 tests, OK） |
| 抽查 SELF-NM-1214-01 | `git log -1 --format='%an <%ae>' bb2418c`；`git log -1 --format='%B' bb2418c`；`grep -n "Git 边界" AGENTS.md` | 通过（author=`yiAgent <yiagent@local>`；trailers 齐全；规则行已对齐 GIT-14/D-032） |
| 抽查 SELF-NM-1214-02 | `grep -n "audit/<轮次>" AGENTS.md`；`grep -n "audit/r<NN>" AGENTS.md` | 通过（新路径第 40 行；旧路径无匹配） |
| 抽查 SELF-NM-1214-03 | `grep -n "review-1214" README.md docs/README.md docs/HANDOVER.md`；`check_handover` | 通过（9 行命中；不合格 0） |
| 抽查 SELF-NM-1214-04 | `git check-ignore -v .env .env.local`；`audit_projects` | 通过（忽略命中；问题 0 项） |
| 复现证据有效性 | 上述命令可在当前仓库根/治理仓根独立运行 | 命令不依赖临时环境变量，输出与回执一致 |
| 干净克隆 | `git archive HEAD` → 新目录 `bash scripts/check.sh` | 通过（18 PASS / 12 SKIP / 0 FAIL，退出码 0） |
| 是否引入新问题 | `python3 scripts/audit_projects.py --root /Users/wainshine/newAI --projects name_marked --no-write --skip-size` | 无新增（问题 0 项，P0/P1/P2/P3=0） |
| 数据登记复核 | 逐文件 sha256/bytes 对账 `data/MANIFEST.json` | 通过（5/5 一致，ALL_OK） |
| 历史密钥 | `python3 scripts/check_secrets.py --path /Users/wainshine/newAI/name_marked --history --fail-on high --quiet` | 0 项风险（扫描最近 200 个提交） |
| 回执交付 HEAD | `git log -1 --format=%H -- audit/review-1214/AUDIT-RECEIPT.md`（提交后复核），应等于 `git rev-parse HEAD` | 提交后复核 |

- 复验人：待 L2（自审不替代 L2）｜复验日期：`—`｜结论：待 L2 复验（自审：P0/P1=0，P2 2/2 闭环，P3 2/2 闭环）
- 签字：不需要人工 md 签字；验收结论以 `reports/CURRENT.md` 当前记录与审计台账（`reports/audits/INDEX.md`）为准（AUD-27）；本回执为业务仓自服务回执。
