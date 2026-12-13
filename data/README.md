# data/ 数据资产登记（README）

> 文档ID：NM-DATA-001｜状态：生效 v1.0｜归属：主会话｜生效：2026-12-13
> 用途：登记 `data/` 下**入库**数据的来源、隐私级别、哈希、行数与版本；机器可读清单见 [MANIFEST.json](MANIFEST.json)。
> 依据：yiAgent [10-数据与同步](../../yiAgent/docs/10-数据与同步.md)（DAT-02/DAT-11/DAT-27）、[04-Git与隐私](../../yiAgent/docs/04-Git与隐私.md)（SEC-01/SEC-03）。

## 1. 入库范围与原则

- 只入库代码、契约、manifest 与 **≤1MB 的可重建/公开 fixture**；模型表 CSV（`namecore/tables/*.csv`）与 `*_marked.csv` 生成物不入库（DAT-02）。
- 本目录入库的 5 个文件均为公开/参考/样本数据（**P2**：无手机号、无身份证号、无姓名-身份映射），单文件均 ≤100KB。
- **敏感训练真值 `有效数据.txt` 永不入库**（SEC-01）；`data/holdout.txt` 为同类衍生物，评估后即删、不常驻（处置见 [docs/有效数据-格式契约.md](../docs/有效数据-格式契约.md)）。

## 2. 数据资产清单（与 `MANIFEST.json` 同源）

| 文件 | 内容 | 格式 / 行数 | bytes | sha256 前 8 位 | 隐私级 | 数据版本 |
|---|---|---|---|---|---|---|
| `data/ref/nameb.txt` | 姓氏表（供 `given_name` 懒加载） | UTF-8 文本 / CRLF；首行 `NameB`，其后一行一姓，1,074 行 | 5,543 | `42b02413` | P2 | `v2026.12.13-42b02413` |
| `data/ref/《通用规范汉字表》（2013年）.txt` | 标准汉字表（繁简/常见字判断） | UTF-8 文本；3 行注释 + 8,105 字 | 32,882 | `ce505792` | P2 | `v2026.12.13-ce505792` |
| `data/samples/待标记NameC-1k.csv` | 1,000 个待标记纯名（抽样） | UTF-8-sig；表头 `NameC` + 1,000 行 | 8,010 | `bd7e905a` | P2 | `v2026.12.13-bd7e905a` |
| `data/samples/明代进士人名1.2w.txt` | 明代进士人名清单 | GBK 文本；12,954 行（2–4 字名，无表头） | 89,542 | `e8d4ec61` | P2 | `v2026.12.13-e8d4ec61` |
| `data/train_stats.json` | 训练规模/分布/表行数（聚合统计） | JSON 对象（31 行） | 719 | `e82fd9fd` | P2 | `v2026.12.13-e82fd9fd` |

> 版本格式 `vYYYY.MM.DD-<sha8>`（DAT-25）。本表日期为**登记日**：历史文件原始生成日不可考，内容身份以 sha256 为准；`MANIFEST.json` 的 `created_at` 记文件系统 mtime。

## 3. 来源与脱敏声明（SEC-03）

SEC-03 点名的两个 P2 样本，其来源与脱敏声明如下：

- **`data/samples/待标记NameC-1k.csv`**：来源＝从 name_nlp 只读输入 `NameC词频-修正.csv` 抽样 1,000 个纯名（见 [HANDOVER §2](../docs/HANDOVER.md) 反向输入只读）。脱敏声明：仅姓名，无编码、联系方式、地址或姓名-身份映射；用途为批处理冒烟/抽检。
- **`data/samples/明代进士人名1.2w.txt`**：来源＝初版提交 `628fe43` 带入的公开历史人名资料，**来源 URL 未登记**（历史缺口，§5）。脱敏声明：仅明代进士历史人物姓名（2–4 字），不含在世自然人标识；GBK 编码。
- `data/ref/nameb.txt`：公开姓氏表，首行 `NameB` 表头；来源同上为初版带入、URL 未登记。
- `data/ref/《通用规范汉字表》（2013年）.txt`：公开标准文件《通用规范汉字表》（2013 年 6 月公布，8,105 字），无个人信息。
- `data/train_stats.json`：`scripts/train.py` 的聚合产物（规模/分布/表行数），无个体姓名。

## 4. 生成物与不入库文件

| 文件/模式 | 生成命令 | 处置 |
|---|---|---|
| `namecore/tables/*.csv`（10 张模型表 + 3 张契约表） | `python3 scripts/train.py` / `export_*.py` | 不入库（仅 pkl 缓存入库） |
| `data/samples/*_marked.csv` | `python3 scripts/batch_guess.py` | 不入库（`.gitignore` 的 `*_marked.csv`） |
| `data/ref/.cache_givenname.csv` | 训练时人名缓存 | 不入库（`.gitignore`） |
| `data/holdout.txt` | `scripts/train.py` 写出、`evaluate.py` 使用 | 不入库、不常驻（用完即删） |
| 单次运行产物 | 训练/评估/导出/批处理 | 写仓外或 `/tmp`；台账见 [runs/README.md](../runs/README.md) |

## 5. 已知缺口与说明

- **来源 URL 未登记**：`nameb.txt`、`明代进士人名1.2w.txt` 由初版提交 `628fe43` 带入，上游 URL 未留档；已核内容为公开姓氏/历史人名清单，无个人信息。补登记需追溯初版来源，非本轮回溯范围。
- **版本日期**：`v2026.12.13` 为登记日而非生成日；内容身份以 sha256 为准，重算哈希即可复核。
- **2000s 插值列**不是本目录数据：它是训练期由 ChineseNames 字频比值估计出的模型列，非真实样本（见 [HANDOVER §3.8](../docs/HANDOVER.md)）。

## 6. 校验方式

```bash
# 哈希对账（应等于 MANIFEST.json 中的 sha256）
shasum -a 256 data/ref/nameb.txt data/samples/待标记NameC-1k.csv

# manifest 必填字段与数据版本（DAT-11/DAT-25）
python3 ../yiAgent/scripts/check_drift.py --root . --projects .
```
