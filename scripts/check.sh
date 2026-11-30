#!/usr/bin/env bash
# check.sh — 本地交付门禁：单元测试 + 锚点自检 + 版本源一致性
#
# 用法:
#   bash scripts/check.sh          # 默认：anchor_check --skip-missing（干净克隆缺 CSV 记 SKIP，不红）
#   bash scripts/check.sh --full   # 严格：缺 CSV 即 FAIL（训练机/产物齐备环境）
#
# 退出码: 0 全过 / 1 任一检查失败。改完代码或文档必须跑。
set -euo pipefail
cd "$(dirname "$0")/.."

MODE="${1:-default}"
if [ "$MODE" != "default" ] && [ "$MODE" != "--full" ]; then
  echo "用法: bash scripts/check.sh [--full]" >&2
  exit 2
fi

echo "== 1/3 单元测试 =="
python3 tests/test_guessers.py

echo "== 2/3 锚点自检 =="
if [ "$MODE" = "--full" ]; then
  python3 tests/anchor_check.py
else
  python3 tests/anchor_check.py --skip-missing
fi

echo "== 3/3 版本源一致性 =="
python3 - <<'PY'
import pathlib
import re
import sys

root = pathlib.Path('.')
version = (root / 'VERSION').read_text(encoding='utf-8').strip()
init_src = (root / 'namecore' / '__init__.py').read_text(encoding='utf-8')
readme = (root / 'README.md').read_text(encoding='utf-8')
init_version = re.search(r"__version__\s*=\s*'([^']+)'", init_src)
readme_version = re.search(r'\(v([0-9]+\.[0-9]+\.[0-9]+)\)', readme)
if not init_version or not readme_version:
    print('无法解析版本副本（namecore/__init__.py 或 README 标题）')
    sys.exit(1)
if not (version == init_version.group(1) == readme_version.group(1)):
    print(f'版本源不一致: VERSION={version} '
          f'namecore.__version__={init_version.group(1)} README={readme_version.group(1)}')
    sys.exit(1)
print(f'版本源一致: {version}')
PY

echo "== 门禁通过 =="
