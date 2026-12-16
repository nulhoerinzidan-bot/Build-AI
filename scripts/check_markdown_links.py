#!/usr/bin/env python3
"""Check relative Markdown links without third-party dependencies."""

from __future__ import annotations

import re
import sys
from pathlib import Path
from urllib.parse import unquote, urlsplit

LINK_RE = re.compile(r"(?<!!)\[[^\]]*\]\(\s*(?:<([^>]+)>|([^\s)]+))")


def markdown_files(root: Path) -> list[Path]:
    return sorted(
        path for path in root.rglob("*.md")
        if ".git" not in path.parts
    )


def main() -> int:
    root = Path.cwd()
    failures: list[str] = []

    for markdown_file in markdown_files(root):
        text = markdown_file.read_text(encoding="utf-8")
        for match in LINK_RE.finditer(text):
            destination = match.group(1) or match.group(2)
            if not destination:
                continue

            parsed = urlsplit(destination)
            if parsed.scheme or parsed.netloc or not parsed.path:
                continue

            target = (markdown_file.parent / unquote(parsed.path)).resolve()
            if not target.exists():
                line = text.count("\n", 0, match.start()) + 1
                failures.append(
                    f"{markdown_file.relative_to(root)}:{line}: "
                    f"missing target '{parsed.path}'"
                )

    if failures:
        print("Broken local Markdown links:")
        for failure in failures:
            print(f"  {failure}")
        return 1

    print("Markdown link check passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
