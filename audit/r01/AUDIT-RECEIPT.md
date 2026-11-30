# name_marked 审计回执 — 2026-12-01

> 回执ID：`RCPT-NM-20261201-01`｜对应报告：`yiAgent/reports/w1-dispatch/name_marked.md`（W1 派发单，非 AUD 报告）
> 审计轮次：`r01`｜整改执行：DSH 编码会话（lead）｜回执提交：`2026-12-01`｜复验状态：待复验
> 整改基线：`861a8093f8d251e5ec6debb2927c489c06073081`｜代码整改 HEAD：`68fd9f8722647ff116871442da29aae26f2bca02`
> 交付 HEAD：`git log -1 --format=%H -- audit/r01/AUDIT-RECEIPT.md`（本回执所在提交；交付时必须等于 `git rev-parse HEAD`）

## 1. 整改总览

| 项 | 数量 | 说明 |
|---|---|---|
| 报告问题总数 | 9 | 派发单 8 项（P1×1 / P2×6 / P3×1）+ 补漏 A-01 |
| 已闭环 | 9 | 逐条见第 2、3 节 |
| 部分完成 | 0 | — |
| 未整改 | 0 | — |
| 申请豁免 | 0 | — |

一句话结论：派发单 P1/P2/P3 与补漏 A-01 全部闭环；§5 复跑 `audit_projects` 0 问题、`check_handover` 0 不合格，
`check_links`/`check_drift`/`check_secrets` 全绿；待 L2 审计复验后由审计方签署。

补充检查（本轮一并跑的仓库级门禁）：

- `check_links.py`：扫描 7 个 Markdown 文件、30 条相对链接/锚点，未发现断链（退出码 0）。
- `check_drift.py --projects name_marked`：漂移 0 项（退出码 0）。
- `check_secrets.py --path .`：扫描 32 个文本文件，未发现凭据/密钥/隐私风险（退出码 0）。
- `scripts/check.sh`：单元测试 + 锚点自检 + 版本源一致性，退出码 0（39 PASS / 0 SKIP / 0 FAIL）。

## 2. 问题闭环明细

| 问题ID | 等级 | 整改动作（改了什么） | 修改文件 | commit | 复现/验证命令 | 实际结果 | 自查结论 |
|---|---|---|---|---|---|---|---|
| X-8 | P1 | `.gitignore` 增 3 条敏感文件名模式；数据契约补“忽略生效确认”；本机装 hooks（派发单建议项） | `.gitignore`; `docs/有效数据-格式契约.md`; `.git/hooks/*`（本地未跟踪） | `9d543be` | `git check-ignore -v --no-index 有效数据.txt data/有效数据.txt data/sub/有效数据-2.txt`；`git ls-files \| grep -E '有效数据.*\.txt\|holdout'` | 三路径均命中；跟踪列表无命中 | 已闭环 |
| M-P1-1 | P2 | 新建 B 档裁剪 `AGENTS.md`（40 行：红线/停问/必读顺序/验证命令） | `AGENTS.md` | `68fd9f8` | `wc -l AGENTS.md`；`check_links.py --root .` | `40 AGENTS.md`；0 断链 | 已闭环 |
| M-P2-1 | P2 | 新建 `docs/README.md`：唯一位置约定 + 3 份活文档索引 + META-02 头 | `docs/README.md` | `68fd9f8` | 文档地图覆盖脚本（见 §3） | 3 份活文档全部登记，missing=[] | 已闭环 |
| M-P2-2 | P2 | 新建 `scripts/check.sh`（单元测试 + 锚点自检 + 版本源一致性）；README/AGENTS 增加“改完必须跑” | `scripts/check.sh`; `README.md`; `AGENTS.md` | `0b72bb2`; `68fd9f8` | `bash scripts/check.sh` | 39 PASS / 0 SKIP / 0 FAIL；退出码 0 | 已闭环 |
| M-P2-3 | P2 | 新建 `CONTRACTS.md`，补齐八项必备（读谁/谁读我/不变量/格式版本/兼容/失败/超时重试/样例）+ 变更记录 | `CONTRACTS.md` | `68fd9f8` | `grep -c '^## ' CONTRACTS.md` + 八项关键词检查 | 9 个章节（8 必备 + 变更记录），无 MISSING | 已闭环 |
| M-P2-4 | P2 | 给 HANDOVER、有效数据契约、docs 地图加 META-02 头 | `docs/HANDOVER.md`; `docs/有效数据-格式契约.md`; `docs/README.md` | `68fd9f8` | 头部 12 行 grep `文档ID：` + `状态：生效` | 3/3 OK | 已闭环 |
| E-P2-05 | P2 | README「对外契约清单」表格/对账声明迁入 CONTRACTS，README 只留一行指针 | `README.md`; `CONTRACTS.md` | `68fd9f8` | `grep -c 'gender_name.csv' README.md`；`grep -n '唯一书写处是' README.md` | README 复述 0 处；指针命中 | 已闭环 |
| E-P3-03 | P3 | `anchor_check.py` 增 `--skip-missing`：缺失 CSV 记 SKIP，默认仍 FAIL；`check.sh` 默认用该开关 | `tests/anchor_check.py`; `scripts/check.sh` | `0b72bb2` | 本机 `--skip-missing`；`git archive` 干净副本 `bash scripts/check.sh`；干净副本默认模式 | 本机 39/0/0；干净副本 18 PASS/12 SKIP/0 FAIL；默认 14 FAIL（未放宽） | 已闭环 |
| A-01 | P2 | HANDOVER 补齐五段（状态快照/待办/决策与坑/验证命令/下一步第一个动作）与 `session_type`/`goal`/`known_gaps`/`audit_round`/`audit_baseline` | `docs/HANDOVER.md` | `68fd9f8` | `python3 ../yiAgent/scripts/check_handover.py --projects name_marked` | 不合格 0；✅ name_marked；退出码 0 | 已闭环 |

> A-01 是派发单外补漏：§5 的 `check_handover.py` 在基线上报 5 处缺段/空段 + 3 个必填字段缺失，
> 按 DOC-04 / AGT-03 / AGT-04 记 P2，编号为本轮新增（模板允许“新增问题另开新编号”）。

## 3. 逐条证据

### X-8（敏感数据文件名未忽略）

```text
命令：git check-ignore -v --no-index 有效数据.txt data/有效数据.txt data/sub/有效数据-2.txt
输出：
.gitignore:10:**/有效数据*.txt  有效数据.txt
.gitignore:10:**/有效数据*.txt  data/有效数据.txt
.gitignore:10:**/有效数据*.txt  data/sub/有效数据-2.txt
退出码：0

命令：git ls-files | grep -E '有效数据.*\.txt|holdout'
输出：（空，无跟踪命中）

命令：bash ../yiAgent/scripts/install_hooks.sh（派发单建议项）
输出：已安装 .git/hooks/commit-msg、.git/hooks/pre-commit
```

- 回归：`python3 tests/test_guessers.py`（57 tests OK）、`python3 tests/anchor_check.py`（39 PASS）在改动后仍全过。
- 关联变更：CHANGELOG「未发版（W1…）」P1 X-8 条；CONTRACTS 不涉及（非产物格式）。

### M-P1-1（缺少 AGENTS.md）

```text
命令：wc -l AGENTS.md
输出：40 AGENTS.md

命令：python3 ../yiAgent/scripts/check_links.py --root .
输出：扫描 7 个 Markdown 文件，检查 30 条相对链接/锚点；✅ 未发现断链
退出码：0
```

- 回归：AGENTS 只链 README/HANDOVER/CHANGELOG/CONTRACTS 四个实际存在的文件；无死链。

### M-P2-1（缺少 docs 文档地图）

```text
命令：python3 - <<'PY'
import pathlib
docs = {p.name for p in pathlib.Path('docs').glob('*.md')} - {'README.md'}
text = pathlib.Path('docs/README.md').read_text(encoding='utf-8')
print('docs/', sorted(docs)); print('missing from map:', sorted(d for d in docs if d not in text))
PY
输出：
docs/ ['CHANGELOG.md', 'HANDOVER.md', '有效数据-格式契约.md']
missing from map: []
```

- 地图含 META-02 头、唯一位置约定、3 份活文档索引（状态/最后更新/负责人）。

### M-P2-2（缺少本地门禁命令）

```text
命令：bash scripts/check.sh
输出：
== 1/3 单元测试 ==
Ran 57 tests ... OK
== 2/3 锚点自检 ==
结果: 39 PASS, 0 SKIP, 0 FAIL
== 3/3 版本源一致性 ==
版本源一致: 2.2.4
== 门禁通过 ==
退出码：0
```

- 门禁默认用 `anchor_check.py --skip-missing`（干净克隆不红）；`--full` 走严格模式。
- README「如何跑测试」已改为「改完必须跑 `bash scripts/check.sh`」。

### M-P2-3（缺少 CONTRACTS.md）

```text
命令：grep -c '^## ' CONTRACTS.md
输出：9
命令：for k in 读谁 谁读我 不变量 格式与版本 兼容承诺 失败模式 超时 样例; do
        grep -q "$k" CONTRACTS.md || echo "MISSING:$k"; done
输出：（无 MISSING）
退出码：0
```

- 8 项必备分别在第 1～8 节；第 9 节为变更记录。三张 CSV 与 5 个函数签名逐字未动。

### M-P2-4（文档头不符合 META-02）

```text
命令：for f in docs/HANDOVER.md docs/有效数据-格式契约.md docs/README.md; do
        head -12 "$f" | grep -q '文档ID：' && head -12 "$f" | grep -q '状态：生效' && echo "OK $f"; done
输出：
OK docs/HANDOVER.md
OK docs/有效数据-格式契约.md
OK docs/README.md
```

- 说明：`audit_projects.py` v1.0.0 对项目仓的 `docs_head` 是 **skip**（DOC-08 项目仓只要求文档在地图登记状态），
  因此本条以头部 grep 自证，而不是用 audit 的 docs_head 计数；不伪称 audit 覆盖。

### E-P2-05（README 复述契约）

```text
命令：grep -c 'gender_name.csv' README.md
输出：0
命令：grep -n '唯一书写处是' README.md
输出：87:三张契约 CSV 与 5 个 `guess_*` 函数的列名/列序/编码/不变量/失败模式/兼容承诺，**唯一书写处是
      [CONTRACTS.md](CONTRACTS.md)**；本文件不复述。
```

- 反向输入、再生命令保留在 README（操作说明，不是契约正文）；对账快照移入 CONTRACTS §9。

### E-P3-03（anchor_check 干净克隆必红）

```text
命令：python3 tests/anchor_check.py --skip-missing        # 本机 CSV 齐备
输出：结果: 39 PASS, 0 SKIP, 0 FAIL；退出码 0

命令：git archive HEAD | tar -x -C /tmp/nm-clean-final
      cd /tmp/nm-clean-final && bash scripts/check.sh     # 干净副本，无 CSV
输出：结果: 18 PASS, 12 SKIP, 0 FAIL；== 门禁通过 ==；退出码 0

回归：cd /tmp/nm-clean-final && python3 tests/anchor_check.py   # 默认模式
输出：结果: 18 PASS, 0 SKIP, 14 FAIL；退出码 1
```

- 默认行为仍是“缺 CSV 即 FAIL”，只是新增了显式 `--skip-missing` 供干净克隆使用；SKIP 项会打印缺失原因。

### A-01（HANDOVER 五段/必填字段缺失）

```text
命令：python3 ../yiAgent/scripts/check_handover.py --projects name_marked
输出：
check_handover 1.0.0｜项目 1｜不合格 0
  ✅ name_marked
退出码：0
```

- 基线输出（整改前）：缺「状态快照/待办/验证命令/下一步第一个动作」段标题、「决策与坑」空段、
  缺 `session_type`/`known_gaps` 字段、HANDOVER 早于最近提交。
- 整改后：五段均有标题且段内有内容；`session_type`/`goal`/`known_gaps`/`audit_round`/`audit_baseline` 已写。

## 4. 未闭环与豁免

| 问题ID | 状态 | 卡点 | 计划完成 | 申请豁免？ |
|---|---|---|---|---|
| — | — | 无未闭环项 | — | 否 |

> 本轮无 P0/P1 未闭环；无豁免申请。

## 5. 残留风险与说明

### 5.1 未提交改动

无。交付前 `git status --porcelain` 为空；本回执为最后一笔提交。

### 5.2 环境差异

- 本机 CSV/契约表齐备：`anchor_check` 39 PASS / 0 SKIP / 0 FAIL。
- 干净副本（`git archive HEAD`，无 CSV）：18 PASS / 12 SKIP / 0 FAIL；SKIP 全部是 CSV 缺席项，
  真实格式/一致性断言须在训练机/产物齐备环境复跑（回执第 6 节列为复验项）。

### 5.3 范围外发现（未改，建议下轮处理）

- `audit_projects` 仍 warn：`.gitignore` 未见 `.env`/凭据类规则（GIT-01）。本轮 P1 只要求敏感数据文件名，未扩范围。
- `docs/requests/` 工单目录未建（API-10 warn）；本仓跨仓契约变更目前依赖 name_nlp 侧 `docs/requests/`。
- SEC-03 边界：`data/samples/` 两份纯名清单缺“来源与脱敏声明”（docs/04 SEC-03）；涉及数据样例，未在本轮动。
- `scripts/export_gender_guess.py` 硬编码 name_nlp 绝对路径（HANDOVER §4 坑 6），属已知耦合，未收敛。
- 版本保持 2.2.4（无对外契约变更，按 VER-07 不升位）；CHANGELOG 以「未发版」条目登记，不伪造 tag/发版。

### 5.4 治理仓待办（不在本仓改）

- `registry/projects.yaml`：name_marked `docs_grade: C → B`（audit 实测 achieved B）、
  `last_commit: 2026-10-12 → 2026-12-01`；`health: warn` 是否转正由复验结论决定。
- `reports/audits/INDEX.md`：登记本回执 `name_marked/audit/r01/AUDIT-RECEIPT.md`，状态「待复验」。
- W1 派发单：8 项在本回执标记闭环，待 L2 复验后由审计方改为正式已闭环；本回执不自签。
- 派发单 X-8 的 hooks 建议项已在本机执行（`.git/hooks` 未入库，不随仓分发）。

## 6. 审计方复验

| 复验项 | 做法 | 结果 |
|---|---|---|
| 抽查 X-8 | 重跑 `git check-ignore -v --no-index 有效数据.txt data/有效数据.txt` | 待复验 |
| 抽查 M-P2-3 八项 | 对照 `templates/CONTRACTS.template.md` 逐项核对 | 待复验 |
| 抽查 M-P2-2/E-P3-03 | 重跑 `bash scripts/check.sh` 与干净副本 `git archive` 场景 | 待复验 |
| 复现证据有效性 | 按第 3 节命令独立运行，比对输出与退出码 | 待复验 |
| 是否引入新问题 | `python3 scripts/audit_projects.py --projects name_marked --no-write` | 待复验 |

- 复验人：L2 审计会话｜复验日期：待定｜结论：待复验
- 签字：业主/审计负责人；**审计方不得对自己整改的内容签字。**
