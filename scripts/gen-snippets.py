#!/usr/bin/env python3
"""Regenerate snippets/esker.json from the pinned vscode-lean4 abbreviation table."""

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TABLE = ROOT / "vendor/vscode-lean4/lean4-unicode-input/src/abbreviations.json"
SNIPPETS = ROOT / "snippets/esker.json"

# esker's cst.rs spells a string literal "([^"\\]|\\[bfnrt'\\"])*", so these
# triggers would fire while you are typing an escape.
STRING_ESCAPES = set("bfnrt'\\\"")


def gen_snippet(abbreviation, expansion):
    assert "$" not in expansion.replace("$CURSOR", ""), f"unescaped $ in {abbreviation}"
    body = expansion.replace("\\", "\\\\").replace("$CURSOR", "$0")
    return "\\" + abbreviation, {"body": body, "description": expansion.replace("$CURSOR", "")}


def main():
    table = json.loads(TABLE.read_text())
    snippets = dict(
        gen_snippet(abbreviation, expansion)
        for abbreviation, expansion in sorted(table.items())
        if abbreviation not in STRING_ESCAPES
    )
    SNIPPETS.parent.mkdir(exist_ok=True)
    SNIPPETS.write_text(json.dumps(snippets, ensure_ascii=False, indent=2) + "\n")
    print(f"{len(snippets)} snippets -> {SNIPPETS.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
