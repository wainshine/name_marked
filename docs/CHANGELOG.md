# 更新记录（CHANGELOG）

> 版本规则（用户钦定口径）：
> - 格式固定 `v主.次.补丁`（如 v1.0.0）
> - **同一天、同一大模块的更新，只允许动补丁位**（v1.0.0 → v1.0.1）
> - 次版本晋升（v1.0.x → v1.1.0）**仅当用户主动要求**
> - 主版本晋升（→ v2.0.0）**仅当项目推翻重来**；例外：v1.9.9 用尽才允许 v2.0.0
> - **git 提交/发版**：AI 提交身份按 yiAgent GIT-14（作者 `yiAgent`，body 带 `AI-Harness:`/`AI-Model:` trailer）；本地 `add`/`commit` 允许，只禁 `pull`/`push`/`reset`/`checkout`/改历史（D-032/GIT-08）；不要求 GitHub CLI，pull 不是 commit 前置；发版/tag 仍只由业主签字

## 未发版（review-1218 存量项目自审整改，2026-12-18）

### 为什么改

yiAgent review-1218 存量项目自审：治理仓 2026-12-18 版 `check_secrets.py` 新增邮箱地址/姓名-邮箱身份映射检测后，
`project_selfcheck --project name_marked` 基线 FAIL——`audit/review-1213/AUDIT-RECEIPT.md:146` 引用了
`git log --format` 的真实身份输出（作者名 + 邮箱），含业主真实姓名与个人邮箱（SEC-01 HIGH×2；`--history`
另报历史提交命中 2 条）。另按治理仓 `docs/14-项目注册与接入.md` §14.3.1 步骤 6，本轮 `review-1218`
需同步进 `AGENTS`/`README`/`docs/README`/`HANDOVER`。P0=1（当前树 PII）、P2×3、P3×2；无业务代码/契约变更，
版本保持 2.2.4（VER-07）。

### 改了什么

- **P0 隐私脱敏（SEC-01/D-035）**：当前树对 `audit/review-1213/AUDIT-RECEIPT.md` 第 146 行做最小脱敏
  （真实姓名/邮箱 → `【已脱敏】 <【已脱敏邮箱】>`）；新增 `audit/review-1213/ERRATUM-20261218.md` 勘误，
  不改原结论、不覆盖原回执、不重写历史。
- **历史命中登记**：新增 `registry/secrets-history-allowlist.yaml`，按业主 2026-12-18 决策 D-035
  （接受本人姓名/邮箱的历史公开风险；当前树已脱敏、历史不重写）登记 `9f4d9f9` 的 1 个文件/2 条历史
  SEC-01 finding；仅豁免历史扫描，不豁免当前树。`.gitignore` 的 `secret*.yaml` 会误伤该文件，补
  `!registry/secrets-history-allowlist.yaml` 负向例外（`.env`/密钥等凭据忽略层保留）。
- **轮次同步（docs/14 §14.3.1 步骤 6）**：`AGENTS.md` §5、`README.md` 回执入口/目录树、`docs/README.md`
  回执与勘误/例外登记位置、`docs/HANDOVER.md` 状态快照/基线/待办/§1 表/§4 坑/§11 更新到 review-1218。
- **回执**：新增 `audit/review-1218/AUDIT-RECEIPT.md`（SELF-NM-1218-01..06，问题ID/文件/commit/命令/输出/未闭环）。

### 新契约是什么

无产物/格式变更：3 张契约 CSV 与 5 个 `guess_*` 函数签名未动（INV-1~INV-10 不变）；本轮只改历史回执脱敏、
勘误、历史扫描例外登记与轮次文档。

### 什么操作会破坏它

- 在回执/文档中引用 `git log --format` 的真实身份输出而不脱敏（SEC-01；`check_secrets` 会拦当前树）。
- 重写历史或删除 review-1213 回执（GIT-06/AUD-25/AUD-12）；本地 allowlist 不得用于当前树扫描或未列入的历史命中。
- 把回执写到 `audit/rNN/` 或覆盖历史 `audit/review-1213/`、`audit/review-1214/`（AUD-12/D-031）。
- 改动 `data/` 入库文件不同步 `data/MANIFEST.json`（DAT-11）。

### 对端仓库条目引用

name_nlp `docs/CONTRACTS.md` §1（I1-I3）+ 注 3（三表消费口径，2026-10-12 已对账）；本轮无契约变更，无需重签。
回执：`audit/review-1218/AUDIT-RECEIPT.md`（自审，不替代 L2）。

## 未发版（review-1214 存量项目自审整改，2026-12-14）

### 为什么改

yiAgent review-1214 存量项目自审：按 B 档文档包 / GIT-14 / D-032 / D-031 / GIT-01 / SEC-03 / DAT-11 / API-10 逐项核对，
发现 Git 规则文本仍写“提交/发版默认由业主本人执行”、`AGENTS.md` 交付自检仍用旧回执路径 `audit/r<NN>/`、
README/文档地图/HANDOVER 的“本轮”仍指向 review-1213、`.gitignore` 缺凭据/隐私忽略层（GIT-01 警告）。
P0/P1=0；本轮只改文档、规则文本与忽略配置，
不改业务代码与数据，版本保持 2.2.4（VER-07：无五类对外契约变更，不升位）。

### 改了什么

- **Git 规则文本（GIT-14/D-032）**：`AGENTS.md` §2.5 补 Git 边界完整口径（只禁 `pull`/`push`/`reset`/`checkout`/改历史；本地 `add`/`commit` 允许；作者 `yiAgent` + trailers；pull 不是 commit 前置）；`docs/HANDOVER.md` §6 与本文头部规则同步。
- **回执路径（D-031/§14.3.1）**：`AGENTS.md` §5 自检路径 `audit/r<NN>/` → `audit/<轮次>/`（本轮 `audit/review-1214/`，历史 `audit/rNN/` 不覆盖）。
- **轮次指针（DOC-03/DOC-07）**：`README.md` 审计回执入口与目录树、`docs/README.md` 文档地图审计回执行更新到 review-1214；HANDOVER 状态快照/基线/待办/下一步切到 review-1214。
- **凭据忽略（GIT-01）**：`.gitignore` 补 `.env`/密钥/凭据 JSON 等凭据与隐私忽略段（保留 `.env.example` 例外）。
- **回执**：新增 `audit/review-1214/AUDIT-RECEIPT.md`（SELF-NM-1214-01..04，问题ID/文件/commit/命令/输出/未闭环）。

### 新契约是什么

无产物/格式变更：3 张契约 CSV 与 5 个 `guess_*` 函数签名未动（INV-1~INV-10 不变）；
本轮只改项目规则文本、文档轮次指针与回执。

### 什么操作会破坏它

- 改回“git 提交默认由业主执行/编码会话不得本地 commit”的旧口径（违反 GIT-14/D-032）。
- 把回执写到 `audit/rNN/` 或覆盖历史 `audit/review-1213/`、`audit/r01/`（AUD-12/D-031）。
- 改动 `data/` 入库文件不同步 `data/MANIFEST.json`（DAT-11）；把生成物/敏感数据入库（SEC-01）。

### 对端仓库条目引用

name_nlp `docs/CONTRACTS.md` §1（I1-I3）+ 注 3（三表消费口径，2026-10-12 已对账）；本轮无契约变更，无需重签。
回执：`audit/review-1214/AUDIT-RECEIPT.md`（自审，不替代 L2）。

## 未发版（review-1213 存量项目自审整改，2026-12-13）

### 为什么改

yiAgent review-1213 存量项目自审：按 B 档文档包 / SEC-03 / DAT-11 / API-10 逐项核对，发现
`data/` 入库数据未登记来源与隐私级、缺 `docs/requests/` 工单索引、缺运行台账、README 九段语义不全。
P0/P1=0；本轮只动文档与登记，不改业务代码与数据，版本保持 2.2.4（VER-07：无五类对外契约变更，不升位）。

### 改了什么

- **data 登记（SEC-03/DAT-11）**：新增 `data/README.md`（来源/隐私级 P2/哈希/行数/版本/缺口）与
  `data/MANIFEST.json`（5 个入库文件：nameb、通用规范汉字表、待标记NameC-1k、明代进士人名1.2w、train_stats）。
- **跨仓工单（API-10）**：新增 `docs/requests/README.md`（现行/历史工单索引、命名与闭环规则）；
  历史两条（unihan-year、文档对账）登记为按当时口径在 CHANGELOG/HANDOVER 回应。
- **运行台账（DAT-11/B 档）**：新增 `runs/README.md`（形态② `runs/<run_id>/manifest.json`、必记字段、何时写、历史缺口）
  与首条真实运行 `runs/20261213-review1213-batch1/manifest.json`（batch_guess 1,000 行，含 input/output sha256）。
- **README 九段（DOC-03）**：补"为什么做""文档地图""已知限制"三段，目录树补 data/README、runs/、audit/、docs/requests/。
- **文档地图（DOC-07）**：`docs/README.md` 登记新增文档与审计轮次路径 `audit/<轮次>/`。
- **HANDOVER（AUD-14）**：轮次改 `review-1213`、基线与下一步同步（随回执提交）。

### 新契约是什么

无产物/格式变更：3 张契约 CSV 与 5 个 `guess_*` 函数签名逐字未动（INV-1~INV-10 不变）。
新增的是本仓**数据资产登记**（`data/MANIFEST.json`）与**运行台账机制**（`runs/`）；对 name_nlp 的读取方式与键集关系无影响。

### 什么操作会破坏它

- 改动 `data/` 入库文件却不同步 `data/MANIFEST.json` 的 sha256/行数（DAT-11/12）。
- 把生成物（`namecore/tables/*.csv`、`*_marked.csv`、holdout）提交入库（DAT-02/SEC-01）。
- 跨仓变更绕过 `docs/requests/` 只发消息（API-10）；删 `runs/` 台账或事后改写历史运行记录。
- README/地图/HANDOVER 复述契约正文（SSOT 漂移，以 CONTRACTS 为准）。

### 对端仓库条目引用

name_nlp `docs/CONTRACTS.md` §1（I1-I3）+ 注 3（三表消费口径，2026-10-12 已对账）；本轮无契约变更，无需重签。
回执：`audit/review-1213/AUDIT-RECEIPT.md`（自审，不替代 L2）。

## 未发版（W1 文档与门禁整改，2026-12-01）

### 为什么改

W1 派发单（`yiAgent/reports/w1-dispatch/name_marked.md`）核实后待办为 P1×1 + P2×6 + P3×1；
本轮按 P1→P2→P3 清项，不动业务代码与数据，版本保持 2.2.4（无对外契约变更，按 VER-07 不升位）。

### 改了什么

- **P1 X-8**：`.gitignore` 增 `有效数据.txt`、`data/有效数据.txt`、`**/有效数据*.txt`；`docs/有效数据-格式契约.md` 处置规则补忽略生效确认（禁止 `git add -f`）。
- **M-P1-1**：新建 `AGENTS.md`（B 档裁剪：红线/停问/必读顺序/验证命令）。
- **M-P2-1**：新建 `docs/README.md` 文档地图（唯一位置约定 + 3 份活文档索引）。
- **M-P2-3 + E-P2-05**：新建 `CONTRACTS.md`；README「对外契约清单」正文迁入，README 只留指针。
- **M-P2-4**：`docs/HANDOVER.md`、`docs/有效数据-格式契约.md`、`docs/README.md` 加 META-02 头。
- **M-P2-2 + E-P3-03**：新建 `scripts/check.sh` 门禁；`tests/anchor_check.py` 增 `--skip-missing`（干净克隆缺失 CSV 记 SKIP，默认仍 FAIL）。
- **A-01（补漏）**：`docs/HANDOVER.md` 补齐五段（状态快照/待办/决策与坑/验证命令/下一步第一个动作）与 `session_type`/`goal`/`known_gaps`/`audit_round`/`audit_baseline`，过 `check_handover.py`。

### 新契约是什么

无产物/格式变更：3 张 CSV 与 5 个 `guess_*` 函数签名逐字未动；新增的是契约**书写处**（`CONTRACTS.md`）与门禁入口（`scripts/check.sh`）。契约内容以 CONTRACTS 为准。

### 什么操作会破坏它

- README/HANDOVER 重新复述契约正文（SSOT 漂移）；改 CONTRACTS 不同步对端工单。
- 删掉 `scripts/check.sh` 或 anchor_check 的 `--skip-missing` 分支；把默认行为改为跳过缺失。
- 把 `有效数据.txt` 加入暂存区（`git add -f` 绕过忽略）。

### 对端仓库条目引用

name_nlp `docs/CONTRACTS.md` §1 + 注 3（三表消费口径，2026-10-12 已对账）；本次无格式变更，无需重签。

## v2.2.4 (2026-10-12)

### 跨仓对账登记 + 4 条隐含口径成文 + 导出关系自证

- **为什么改**：name_nlp 跨仓文档同步单（`docs/requests/cross-repo-doc-sync-20261009.md` §三）对账结论为"本仓 0 处错误，仅登记"；同时本仓回执提出 2 项：① 对方的 s12 零缺失保证依赖"两表互补分割"，此前双方都没有成文的口径；② 该关系无人守护（对方 C6 原只验 `⊆`）。
- **改了什么**：
  - `README.md`：对外契约表旁加**对账声明**（v2.1.0 / 三表表头编码 / 互斥且互补 / 40,416 行零漂移；并注明"快照非锚点"）；`gender_guess.csv` 行补键集定义与指向对方 `CONTRACTS.md` 注 3 的指针
  - `docs/HANDOVER.md`：§9 增补第 10-13 条对端口径（四位小数 / 空值兜底 0.5 / `Boy`·`Girl` 列语义 / 读取方式），第 5 条键集表述改为**互补分割**；§2 依赖图与 §3.9 的"拼万能姓调用约定"改为指向对方 `CONTRACTS.md` 注 3，本仓不复述；§5 锚点表中写死的断言值（`一:1950=4479,1980=24243`、`>400万`）改为指向 `tests/anchor_check.py`（唯一锚点出处）
  - `scripts/export_gender_guess.py`：收尾新增 `self_prove()` **关系自证**（读回三张表断言 `交集==∅`、`NameC 覆盖缺口==0`，打印三计数、并集−NameC 的预期余量、三表 sha256；不成立即 `exit 1`）；模块 docstring 的调用口径改为指向对方 `CONTRACTS.md`
- **新契约是什么**：无产物/格式变更（三张契约表内容与列名/列序逐字未动）。新增约定：**导出脚本收尾必须过关系自证**；对外口径的唯一书写处是对方 `docs/CONTRACTS.md` §1 注 3，本仓只登记"必须保持什么"。
- **什么操作会破坏它**：删掉 `self_prove()` 或忽略其非零退出；把锚点值抄回 HANDOVER（重跑即腐坏）；改 §9 第 5 条的互补关系（如让 `gender_guess` 包含直查表已覆盖的名）；改 `gender_name.csv` 列序或 `boy_prob` 小数位。
- **对端仓库条目引用**：name_nlp `docs/requests/cross-repo-doc-sync-20261009.md` §三（3 条建议 + 回执）；name_nlp `docs/CONTRACTS.md` §1 I1-I3 + 注 3（其 C6 已补三条集合关系断言）。**另回执一处对方文档瑕疵**：其注 3 第 4 条"s12 取上游表中文字段键名（`_strokes`/`_pinyinA`）"经四仓定向 grep 证实**该键名不存在**，且 s12 的拼音/笔画由 name_nlp `shared/pinyin.py`+`shared/unihan.py` 本地计算、不读本仓 → 该条不适用 I1-I3（详见 HANDOVER §9 第 13 条注）。

## v2.2.3 (2026-09-03)

### 安全与健壮性复查修复

- **为什么改**：v2.2.2 自审计后第二轮"挑刺"复查，发现 1 处主动降低安全标准的代码 + 1 处分发兼容隐患 + 1 处原子写不一致 + 2 处文档留痕缺口。
- **改了什么**：
  - `scripts/train.py`：`_download_cn` 去掉 `curl --insecure`（原关闭 TLS 证书校验，存在中间人篡改 ChineseNames 数据 → 污染 2000s 插值列的风险）
  - `namecore/core.py`：pkl 缓存固定 `protocol=4`（Python 3.4+ 可读），弃用 `HIGHEST_PROTOCOL`——入库分发的 pkl 此前要求高版本 Python 才能读；10 张 pkl 已按 protocol 4 从 CSV 重建，数据逐表核对不变（锚点行数一致性 + 接口锚点全过）
  - `scripts/batch_guess.py`：输出改原子写（`.tmp` + `os.replace`，对齐 export_gender_guess.py 先例），中断不再留半截 CSV
  - `docs/HANDOVER.md`：§3.5 补 pkl 盲信的信任假设声明 + protocol 4 决策；§3.8 补 2000s 插值的两个兜底分支（全局 r 兜底 0.7 / n80 估算分支）与人名级几何均值说明；§8 路线图关闭 skill 副本同步项（用户已手动删除 `~/.agents/skills/name-marked`，不再维护）
- **新契约是什么**：无产物契约变更；新增约定——pkl 分发协议固定 4，重训后 core 自动按此重建
- **什么操作会破坏它**：把 `--insecure` 加回 curl；把 pickle 协议改回 HIGHEST_PROTOCOL；绕过 `.tmp` 直接写输出文件
- **对端仓库条目引用**：无（不触及 3 个对外契约与函数签名；pkl 数据内容不变仅协议降级，下游无感）

## v2.2.2 (2026-09-03)

### 自审计修复（主会话2代接手审计）

- **为什么改**：新主会话接手时做全仓自审计（代码↔文档一致性/bug/测试匹配性），发现 1 处健壮性缺口 + 2 处文档不一致 + 1 处测试覆盖缺口，集中修复。无算法/契约变更。
- **改了什么**：
  - `tests/anchor_check.py`：§2 契约格式/§4 一致性在 CSV 缺失时改为显式 FAIL + 提示（原为 `FileNotFoundError` traceback）——CSV 不入库（仅 pkl 入库），全新克隆环境此前会直接崩溃，与 HANDOVER §10"接手自检第一步"矛盾
  - `tests/test_guessers.py`：新增 `TestTrainLabels`（15 项）——`parse_id`/`decade_of`/`zodiac_of`/`season_of`/`solar_of` 边界测试，及 train/evaluate/namecore 三处重复常量的一致性断言（漂移兜底）；此前标签函数零测试，边界写错会静默污染 10 张表
  - 合规审查跟进：`_make_id` 虚构测试编码的地区码由真实区划码改为 `000000`，消除真实身份证号外观（全仓四类合规扫描其余零命中：隐私/违法/破解类/指定企业名）
  - `namecore/__init__.py` docstring：删除 v1 遗留的过期示例数字（0.99/0.86），改指向 README（审计原则 7）
  - `namecore/utils.py` docstring："三字名极少"→"个数为 0"，与 HANDOVER §3.3 及 train_stats（no_name_rows=0）对齐
  - HANDOVER：§4 坑清单新增第 11 条（train_stats `unique_given_names` 字段名误导说明）；§5/§10 注明 anchor_check 需训练机产物在场的前提；§5 测试计数改机制描述（原则 7）
  - README：测试节用例计数改机制描述
- **新契约是什么**：无新产物契约；文档/测试层面新增约定——train.py 标签函数改动必须同步过 `TestTrainLabels`
- **什么操作会破坏它**：改 train/evaluate 的类别常量或边界函数而不更新新测试；删 anchor_check 缺失提示断言
- **对端仓库条目引用**：无（不触及 3 个对外契约与 5 个函数签名，§9 不变量全部保持）

## v2.2.1 (2026-08-31)

### 文档体系统一改造（四仓统一标准 v2）

> 驱动：四仓统一文档矩阵（README 对外 / HANDOVER 对内 / CHANGELOG 版本史），目标"新会话只读 3~4 个文档 10 分钟接手"。

- **改了什么（文件级）**：
  - 新建 `docs/HANDOVER.md`（来龙去脉/血缘图/设计决策§3/坑清单/测试体系/编码规范/审计原则/路线图/不变量清单/自检清单）
  - 重写 `README.md`（按对外矩阵九要素；设计决策与踩坑史迁入 HANDOVER；新增对外契约清单——已与 name_nlp s12_moe.py/artifacts.py 实际消费代码核对）
  - 新建 `tests/anchor_check.py`（39 项只读锚点断言：产物存在/契约格式/接口锚点/行数一致性，全 PASS）
  - 改写本文件（版本规则头 + 五要素补齐 v1.0.0~v2.1.0 版本史）
- **自审修复（同日早些时候）**：holdout.txt 敏感衍生物删除 + evaluate.py 缺档指引 + 契约文档第 5 条（衍生物同规则）；README 版本号与 VERSION 不一致修复；export_gender_guess.py 依赖文件存在性检查
- **新契约是什么**：无新产物契约；文档契约=三件套各自独立存在（README/HANDOVER/CHANGELOG），锚点自检为接手与审计的入口
- **什么操作会破坏它**：删改 `tests/anchor_check.py` 锚点而不更新 HANDOVER §5；README 契约清单与对端消费脱节（改契约不走 requests 机制）
- **对端仓库条目引用**：name_nlp docs/CHANGELOG.md v1.3.1「四仓联合审计与契约化重构」

## v2.2.0 (2026-08-30)

### 为什么有这次改动（前因后果）

2026-08-30 四仓联合审计（name_nlp / name_marked / name_tag / NameMoe 四个会话交叉盘点依赖关系）发现本仓两处结构性问题，本版本集中修复：

1. **"只读产物"名不副实**：name_nlp s12 一直 `sys.path.insert` 后跨仓 `from namecore import guess_gender`（52 万次/轮回退调用）——本仓任何重构都会崩下游管线，且 `namemarked→namecore` 改名已真实断过一次。
2. **敏感训练数据无契约**:`有效数据.txt`（姓名+身份证式编码）是训练真值但无格式文档、无处置规则。

### 改动清单

- **新增 `scripts/export_gender_guess.py`**：把回退调用预算成文件契约 `namecore/tables/gender_guess.csv`（492 万行，name,boy_prob）。name_nlp s12 自同日起改读此文件，不再 import 本仓代码
  - **何时必须重导**：name_nlp 的 `NameC词频-修正.csv` 重建后（该表是回退表的键集来源）
  - 调用方式锁定：`guess_gender("王"+名)` 拼万能姓（与 name_nlp 历史调用逐字一致）
- **新增 `docs/有效数据-格式契约.md`**：编码位定义（7~14 位出生日期、17 位性别奇男偶女）+ 敏感数据处置规则（不留档/不备份/不入 git；重训需用户从移动硬盘拷贝，用完即删）
- **`train.py` 强化**：`parse_id` 对短编码（<17 位，含 15 位一代证）从静默丢弃改为显式计数并在 pass1 报告 ⚠（此前混入即无声丢样本）
- README：训练输入节注明敏感数据规则与契约文档指针

### 新契约是什么

- `gender_guess.csv`（`name,boy_prob`，utf-8-sig）：name_nlp s12 性别回退的唯一来源
- `docs/有效数据-格式契约.md`：训练输入的位定义与处置规则

### 什么操作会破坏它

- name_nlp NameC 修正表重建后不重跑 export_gender_guess.py（键集静默过期）
- 在本仓任何目录留存 `有效数据.txt` 副本（违反处置规则第 4 条）

### 对端联动

- name_nlp 侧对应改动见其 CHANGELOG v1.3.0「四仓联合审计与契约化重构」节（实际落地于 v1.3.1）
- name_nlp s10b 已不再读取 `yiname/iddata/有效数据.txt`（改用脱敏字集存档）；本仓 `train.py` 是该敏感文件的唯一剩余消费方

## v2.1.0 (2026-08-28)

### UniHan_Year 真数据导出

- **为什么改**：NameMoe `UniHan_Year` 表为假数据占位（其 v2.1.1 删除假数据生成器后未补真源），name_nlp 经 `docs/requests/name_marked-unihan-year.md` 提出需求，本仓 decade_char.csv 是唯一可信真源
- **改了什么**：新增 `scripts/export_unihan_year.py`（decade_char.csv 跨位置 p0~p3 按字求和 → `namecore/tables/unihan_year.csv`，6,736 字 × 6 年代 = 40,416 行）；README 增「下游导出」节
- **新契约**：`unihan_year.csv`（`UniHan,Year,TF`，utf-8-sig，字升序+字内年代升序，`1950s前→1950-01-01` 六档映射），格式冻结
- **什么操作会破坏它**：改动 decade_char.csv 列序/年代类定义；导出不跑或改排序编码而不通知 name_nlp
- **对端联动**：name_nlp 验收全过（6,736 字/40,416 行/抽样 2,000 字数值零误差），s12 子步骤⑦集成、s13 部署替换假数据；粒度裁定=十年（年度/日度数据稀疏，待新数据源）
- **注意**：2000s 列为插值估计（ChineseNames 字频外推），非真实样本计数，三处声明（README/脚本 docstring/requests 文档）

## v2.0.0 (2026-08-06)

### 推翻重构 + 全量重训

- **为什么改**：v1 效果差（性别 86.2% 为训练集自评、虚高不可复现；未知字/三字名/生僻字频繁"未知"；5 个 guesser + 5 个 build 脚本重复代码散落根目录）
- **改了什么**：
  - 架构：根目录 12 个模块删除 → `namecore/` 包（core 统一引擎 + 5 模型声明式）+ `scripts/`（train/evaluate/batch_guess）+ `tests/`
  - 算法：人名级+字符级双层贝叶斯、Lidstone 平滑、缺键跳过（修复"易烊千玺→女 0.877"的分母偏置 bug）、对数概率、三字名 p1/p2 回退、OpenCC 快速路径（34k→61k 行/s）
  - 训练：`scripts/train.py` 单管线两遍扫描 3327 万行（246s），按姓名 crc32 切 10% 真实 holdout（写出时 shuffle，修复小样本评估偏倚）
  - 评估：`scripts/evaluate.py` 真实 holdout 对账——性别 88.3%、年代精确 41.3%/±1 82.0%（v1 对照 87.6%/32.1%/70.1%，且 v1 含测试泄漏）
  - 分发：模型表 pkl 入库、CSV 不入库；core 加载「CSV 缺失时信任 pkl」（修复克隆即坏）
- **新契约**：`from namecore import guess_gender 等`（替代 v1 `from gender_guess import guess`，无兼容 shim，干净切换）；10 张模型表 `{model}_{char|name}.csv`
- **什么操作会破坏它**：重命名包/改 guess_* 签名（name_nlp 当时仍跨仓 import，v2.2.0 才改文件契约）；改位置键格式 `{字}_{p0..p3}`
- **对端联动**：无（此版本 name_nlp 尚未建立文件契约）
- 训练数据：`yiname/iddata/有效数据.txt`（3327 万行，敏感，处置规则见 v2.2.0 契约文档）

## v1.0.0 (2026-05)

### 初版

- **为什么做**：基于海量中文人名数据的姓名属性识别（性别/年代/星座/四季/节气）
- **做了什么**：5 个 guesser 模块（gender/decade/zodiac/season/solar）+ 5 个 build 脚本 + 批处理 CLI + 5 张频率表；算法参考 ngender 朴素贝叶斯，位置感知（p0~p3）字符级建模；2000s 经 ChineseNames 插值；训练数据 1930~1999 年真实登记样本
- **已知局限**（v2.0.0 推翻重来的原因）：无评估集切分（自评虚高）、低频键填充 (5,5) 致未知字判"未知"、无平滑、无三字名支持、重复代码
