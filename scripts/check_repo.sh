#!/usr/bin/env bash
set -euo pipefail

required_files=(
  "README.md"
  "SECURITY.md"
  "CHANGELOG.md"
  "CONTRIBUTING.md"
  "CODE_OF_CONDUCT.md"
  "docs/PROJECT_OVERVIEW.md"
  "docs/DEPENDENCIES.md"
  "docs/SECURITY.md"
  "docs/ROADMAP.md"
  "docs/TESTING.md"
  "docs/ARCHITECTURE.md"
  "docs/IMPLEMENTATION_PLAN.md"
  "docs/RELEASE_PROCESS.md"
  "src/README.md"
  "tests/README.md"
)

failed=0

for file in "${required_files[@]}"; do
  if [[ -s "$file" ]]; then
    printf 'OK   %s\n' "$file"
  else
    printf 'MISS %s\n' "$file"
    failed=1
  fi
done

if [[ -d ".github/workflows" ]]; then
  printf 'OK   .github/workflows/\n'
else
  printf 'MISS .github/workflows/\n'
  failed=1
fi

if (( failed != 0 )); then
  printf '\nRepository checks failed. Review the missing files above.\n' >&2
  exit 1
fi

printf '\nRepository structure checks passed.\n'
