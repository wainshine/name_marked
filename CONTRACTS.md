# name_marked 对外契约（CONTRACTS）

> 文档ID：NM-API-001｜状态：生效 v1.0｜归属：主会话｜生效：2026-12-01
> 关联：[README](README.md)、[HANDOVER](docs/HANDOVER.md)、[治理规范 11-上下游接口](../yiAgent/docs/11-上下游接口.md)
> 一句话：本文件是**跨仓协作的合同**；代码与本文冲突时先停下对齐，不得单方面按代码执行。

**连接方式**：跨仓只允许文件产物与 Python API，**禁止 import 或复制他仓代码**（2026-08-30 审计裁定）；
契约变更唯一通道是 name_nlp（消费方）`docs/requests/` 工单 + 双方 CHANGELOG。

## 1. 读谁（本仓的输入）

| 上游 | 提供方 | 入口（路径/接口） | 格式与版本 | 频率/时机 | 失败怎么办 |
|---|---|---|---|---|---|
| NameC 词频修正表 | `name_nlp` | `/Users/wainshine/newAI/name_nlp/output/freq/NameC词频-修正.csv`（实现内硬编码，见 HANDOVER §4 坑 6） | CSV，utf-8-sig；首列为 NameC 名，表头行跳过 | 每次 `export_gender_guess.py` 导出时 | 文件缺失 → 脚本报错并 `exit 1`；不得用旧键集静默续跑 |
| 姓氏表 | 本仓 `data/ref/nameb.txt` | 仓内只读 | 文本，一行一姓 | 首次调用 `given_name` 时（懒加载） | 缺失 → 导入/测试失败 |
| 标准汉字表 | 本仓 `data/ref/《通用规范汉字表》（2013年）.txt` | 仓内只读 | 文本 | 首次繁简判断/`to_simplified` 时（懒加载） | 缺失 → 导入/繁简判断失败 |
| OpenCC | 运行环境 | Python 包（可选） | — | 繁简转换时 | 缺失 → 静默降级，繁体输入按原字处理（见 HANDOVER §3.7） |
| ChineseNames | GitHub（仅训练） | `scripts/train.py` 下载 | 远程 CSV | 重训 2000s 插值时 | 下载失败/为空 → 全局兜底 r=0.7，CHANGELOG 声明 |

**只读声明**：对上表跨仓路径只读；需要上游变更 → 发 `docs/requests/` 工单，不得自行改 name_nlp。

## 2. 谁读我（本仓的输出）

| 消费方 | 消费内容 | 入口（路径/接口） | 格式与版本 | 兼容承诺 | 通知方式 |
|---|---|---|---|---|---|
| `name_nlp` s12 | 性别直查表 | `namecore/tables/gender_name.csv` | CSV，utf-8 无 BOM；`given_name,female,male` | 见 §5，stable | 契约变更前工单 + CHANGELOG |
| `name_nlp` s12 | 性别回退表 | `namecore/tables/gender_guess.csv` | CSV，utf-8-sig；`name,boy_prob`，四位小数 | 见 §5，stable | 同上 |
| `name_nlp` s12 → NameMoe | 字级年代分布 | `namecore/tables/unihan_year.csv` | CSV，utf-8-sig；`UniHan,Year,TF` | 见 §5，stable | 同上 |
| 直接使用方（含 name_nlp 文档冻结的调用） | 5 个 guesser | `namecore` 包 | Python 3.x，纯标准库 | 函数签名冻结 | 同上 |

**产物清单**：

| 产物 | 路径 | 生成命令 | 是否可重建 | 是否入 git |
|---|---|---|---|---|
| 性别直查表 | `namecore/tables/gender_name.csv` | `python3 scripts/train.py` | 是（需敏感训练数据） | 否 |
| 性别回退表 | `namecore/tables/gender_guess.csv` | `python3 scripts/export_gender_guess.py` | 是（需 NameC 表 + 直查表） | 否 |
| 字级年代表 | `namecore/tables/unihan_year.csv` | `python3 scripts/export_unihan_year.py` | 是（需 `decade_char.csv`） | 否 |
| 模型 pkl 缓存 | `namecore/tables/*.csv.pkl` | 首次加载 CSV 自动生成（protocol 4） | 是 | 是（分发格式） |
| 训练统计 | `data/train_stats.json` | `python3 scripts/train.py` | 是 | 是 |

> 模型表 CSV 不入库（仅 pkl 入库）；导出脚本依赖 CSV，只能在训练机/产物齐备环境运行。

## 3. 不变量

| ID | 不变量 | 违反后果 | 验证方式 |
|---|---|---|---|
| INV-1 | `gender_name.csv` 列序 `given_name,female,male`、utf-8 无 BOM；name_nlp 按位置读 `row[0..2]` | 下游列错位，性别直查失真 | `tests/anchor_check.py` §2 + 对端消费测试 |
| INV-2 | `guess_gender(name, mode='auto') → (性别, 概率)` 2 元组 | 下游解包失败 | `tests/test_guessers.py` + `anchor_check.py` §3 |
| INV-3 | `guess_decade/zodiac/season/solar(name, mode='auto') → (标签, 概率, 分布)` 3 元组，分布和为 1 | 下游解包/概率校验失败 | 同上（分布和断言） |
| INV-4 | `unihan_year.csv` 表头 `UniHan,Year,TF`、utf-8-sig、Unicode 升序 + 字内年代升序；年代映射 1950s前→`1950-01-01` 起 6 档 | NameMoe 排序/映射错误 | `anchor_check.py` §2（BOM/表头/行数%6/字内升序/锚点） |
| INV-5 | `gender_guess.csv` 表头 `name,boy_prob`、utf-8-sig、`boy_prob` 四位小数；键集 = NameC 全集 − `gender_name` 已覆盖名（两表**互斥且互补**：交集 ∅、并集覆盖 NameC） | 下游静默兜底 0.5，回退表缺名 | `export_gender_guess.py` 收尾 `self_prove()` + 对端 `run_docchecks` C6 |
| INV-6 | 位置键格式 `{字}_{p0\|p1\|p2\|p3}`；`pos_keys`：单字 p0、双字 p1/p2、叠字 p3、三字 p1+p2 | 字符级统计错位 | `tests/test_guessers.py`（utils 用例） |
| INV-7 | 各模型 `PRIORS` 和为 1 | 概率分布不归一 | `tests/test_guessers.py`（先验和为 1） |
| INV-8 | 年代 6 类及顺序：`1950s前,1960s,1970s,1980s,1990s,2000s`（顺序即 ±1 评估邻接定义） | 年代评估/下游映射错位 | `tests/test_guessers.py` + `evaluate.py` |
| INV-9 | 空值/缺失键约定值 **0.5**（非 0）；`boy_prob` 以 `f"{boy:.4f}"` 写出 | 下游对表外名用常数 0.5；少位即静默降精度 | `export_gender_guess.py` + 对端对账 |
| INV-10 | 导出契约 CSV（`unihan_year.csv`/`gender_guess.csv`）utf-8-sig；模型表 CSV（含 `gender_name.csv`）utf-8 无 BOM | Excel/duckdb 读取乱码或列名带 BOM | `anchor_check.py` §2 + `head` 抽查 |

> 对方侧口径书写处是 name_nlp [`docs/CONTRACTS.md`](../name_nlp/docs/CONTRACTS.md) §1（I1-I3）+ 注 3；
> 本表只登记“本仓必须保持什么”。注：`gender_name.csv` 按位置读、其余两张按列名/位置读的细节以对端为准。

## 4. 格式与版本

| 项 | 值 | 说明 |
|---|---|---|
| 文件编码 | 导出契约 CSV：`utf-8-sig`；模型表 CSV：`utf-8` 无 BOM | 读写双方统一；禁止 GBK 混用 |
| 时区 | 无时间戳字段 | 训练统计仅记录 `elapsed_sec`（秒） |
| 单位 | 计数（人次）/ 概率（0–1） | 数值列不写空字符串 |
| 坐标系 | 无 | 本仓不处理空间数据 |

| 对象 | 格式版本 | 版本字段位置 | 当前版本 | 升级规则 |
|---|---|---|---|---|
| 3 张契约 CSV | `v1` | 无版本列；由本文件登记 | `v1` | 末尾新增列 = 兼容（次版本）；删改列/列序/语义 = 主版本 + 工单 + 双写 |
| `namecore` Python API | `v1` | `namecore.__version__`（项目版本） | 2.2.4 | 函数签名变更 = 主版本 + 工单 |

**版本规则**：项目版本唯一源是 `VERSION`；本文件版本与项目版本解耦。`v1` 内兼容变更不得让消费方改代码；
不兼容变更必须升 `v2` 并保留 `v1` 至少一个下游发布周期。

## 5. 兼容承诺

- **stable**：3 张 CSV 与 5 个函数签名已发布并对外可用（name_nlp 已改为文件契约）；列名/列序/编码/小数位/键集关系冻结。
- **兼容变更**：末尾新增列、放宽校验、新增函数 → 允许，CHANGELOG 标“兼容”。
- **破坏性变更**：删除/改名/改语义/收紧校验 → 升格式主版本 + `docs/requests/` 工单 + 提前通知 name_nlp + 双写 ≥14 天或 1 个下游发布周期（取长）+ 下游签收。
- **弃用**：标记 `deprecated` → 至少保留一个下游发布周期 → 全仓 grep 确认无消费方后删除。
- **禁止**：静默改行为/字段语义；消费方未签收就合并不兼容变更；用改文档掩盖代码未做到。

## 6. 失败模式

| 失败场景 | 检测方式 | 对外表现 | 降级/补偿 | 负责方 |
|---|---|---|---|---|
| 契约 CSV 缺失（干净克隆） | `anchor_check.py` 缺失提示 | 默认 FAIL；`--skip-missing` 记 SKIP 并打印原因 | 有 pkl 则正常推理；导出脚本不可用 | 本仓/使用者 |
| pkl 缺失且 CSV 缺失 | 导入时加载失败 | 明确报错，不返回假预测 | 重新训练生成 | 本仓 |
| NameC 表缺失 | `export_gender_guess.py` 前置检查 | 打印路径 + `exit 1` | 不生成半截回退表 | 上游/本仓 |
| NameC 表重建但未重导 | 键集关系自证 | `self_prove()` 失败并 `exit 1` | 重跑导出 | 本仓 |
| 两表重叠或 NameC 覆盖缺口 | 同上 | 打印交集/缺口计数，`exit 1` | 先修数据再通知对端 | 本仓 |
| 性别回退表漏名 | 下游按 0.5 静默兜底（**已知静默降级**） | 无异常，只是精度下降 | 本仓关系自证 + 对端 C6 双保险 | 本仓/下游 |
| 输入名不在任何统计表 | 概率回退先验 | 仍返回标签 + 低置信概率（设计行为） | 无（诚实低置信） | 本仓 |
| 15 位一代证编码混入训练数据 | `train.py` 显式计数 | pass1 打印 ⚠ 并丢弃 | 查数据来源，不猜测兼容 | 数据提供方 |

**错误约定**：脚本成功 `exit 0`、业务失败 `exit 1`（打印原因）；无网络重试，无静默成功。

## 7. 超时、重试与幂等

| 项 | 值 | 说明 |
|---|---|---|
| 超时阈值 | 无（纯本地计算） | 单次 guess 毫秒级；训练/导出为分钟级，以实跑为准 |
| 重试策略 | 无自动重试 | 失败即 `exit 1`，由人重跑；禁止无限重试 |
| 幂等键 | 输入名 / 输入文件内容 | 同一输入重复运行结果一致（确定性；未固定随机种子的路径除外） |
| 断点续跑 | 不支持 | 训练/导出中断后整体重跑；输出用 `.tmp` + `os.replace` 原子写 |

## 8. 样例

**输入样例（最小可运行，不含敏感数据）**：

```text
王伟
```

**输出样例（概率随重训微动；锚点只断言方向与 >0.5）**：

```python
>>> from namecore import guess_gender, guess_decade
>>> guess_gender('王伟')
('男', 0.8999)
>>> guess_decade('张宇轩')
('2000s', 0.4810, {'1950s前': ..., '2000s': 0.4810})
```

**CSV 结构样例（数值列随重训变化，仅示结构）**：

```text
# gender_name.csv（utf-8）
given_name,female,male
<名>,<女计数>,<男计数>

# gender_guess.csv（utf-8-sig）
name,boy_prob
<名>,0.xxxx

# unihan_year.csv（utf-8-sig）
UniHan,Year,TF
<字>,1950-01-01,<计数>
```

**最小消费示例**：

```bash
python3 -c "from namecore import guess_gender; print(guess_gender('王伟'))"
# 期望：('男', 概率>0.5)
```

## 9. 变更记录

| 版本 | 日期 | 变更 | 类型 | 工单/REQ | 消费方签收 |
|---|---|---|---|---|---|
| v1.0 | 2026-12-01 | 把 README「对外契约清单」迁入并补齐八项；产物/格式/列序逐字未动 | 兼容（文档成文） | W1 M-P2-3 / E-P2-05 | 不适用（无格式变更；历史对账见下） |

> 历史对账（快照，非锚点）：2026-10-12 与 name_nlp v2.1.0 对账，三表表头/编码一致，
> `gender_guess` 与 `gender_name` 互斥且互补，`unihan_year` 与对端键集相等；锚点以 `tests/anchor_check.py` 与 `export_gender_guess.py` 关系自证为准。
