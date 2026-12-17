"""Find or refresh display-only original-text labels on Article 1's syntax layers."""

import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SOURCE = ROOT / "CnLaw/Semantics/Constitution/GeneralPrinciples/StateOrgans.lean"
TAG = "-- AI 层级原文："


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--fix", action="store_true", help="refresh generated comments in the Article 1 source")
    args = parser.parse_args()
    lines = SOURCE.read_text(encoding="utf-8").splitlines(keepends=True)
    start = next(i for i, line in enumerate(lines)
                 if line.startswith("formalized_article article1Formalization"))
    end = next(i for i in range(start + 1, len(lines))
               if lines[i].strip() and not lines[i][0].isspace())
    article = lines[start:end]
    with tempfile.TemporaryDirectory() as directory:
        snippet = Path(directory) / "article.lean"
        snippet.write_text("".join(article), encoding="utf-8")
        data = subprocess.check_output(
            ["lake", "env", "lean", str(HERE / "PrintArticleLayers.lean")],
            cwd=ROOT, text=True, env={**os.environ, "CNLAW_ARTICLE_LAYER_INPUT": str(snippet)})
    layers = json.loads(data)
    actual = {i for i, line in enumerate(article) if line.lstrip().startswith(TAG)}
    wanted = {}
    if len(layers) < 4 or sum(row["role"] == "句子" for row in layers) != 4:
        raise ValueError("expected all four Article 1 sentences")
    for row in reversed(layers):
        i = row["line"] - 1
        quote = row["quotation"]
        if not quote or i in wanted:
            raise ValueError(f"missing or ambiguous source span at {SOURCE}:{start + i + 1}")
        ws = re.match(r"[ \t]*", article[i]).group()
        expected = f'{ws}{TAG}{row["role"]}｜{quote}\n'
        wanted[i] = expected
    for i, expected in sorted(wanted.items()):
        if article[i - 1] != expected:
            print(f"ADVISORY {SOURCE.relative_to(ROOT)}:{start + i + 1}: "
                  f"原文标注缺失或过时：{expected.strip()[len(TAG):]}")
    for i in sorted(actual - {i - 1 for i in wanted}):
        print(f"ADVISORY {SOURCE.relative_to(ROOT)}:{start + i + 1}: 孤立的生成标注")
    print(f"Reviewed {len(wanted)} sentence and phrase labels (non-blocking).")
    if args.fix:
        result = []
        for i, line in enumerate(article):
            if i in wanted:
                result.append(wanted[i])
            if i not in actual:
                result.append(line)
        SOURCE.write_text("".join([*lines[:start], *result, *lines[end:]]), encoding="utf-8")


if __name__ == "__main__":
    main()
