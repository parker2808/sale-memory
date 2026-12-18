#!/bin/sh
set -u
ROOT_SRC="$(cd "$(dirname "$0")/.." && pwd)"
CHECK_SRC="$ROOT_SRC/scripts/check.sh"

is_col0() {
  case "$1" in ''|' '*) return 1 ;; *) return 0 ;; esac
}

SM_SAMPLE="  skills-frontmatter_check"
if is_col0 "$SM_SAMPLE" || ! is_col0 "skills_frontmatter_check"; then exit 1; fi
grep -q '^skills_frontmatter_check$' "$CHECK_SRC" || exit 1
grep -q 'privacy_check' "$CHECK_SRC" && grep -q 'privacy RAN' "$CHECK_SRC" || exit 1
grep -q '^gate_coverage_check$' "$CHECK_SRC" || exit 1
grep -q 'gate-coverage RAN' "$CHECK_SRC" || exit 1
grep -q 'tests/test-gate-coverage.sh' "$CHECK_SRC" || exit 1
HN="$(printf '%s%s%s' 'docs/' 'index' '.html')"
grep -q "$HN" "$CHECK_SRC" && exit 1
grep -q "$HN" "$0" && exit 1

TD=""
newtd() {
  [ -n "$TD" ] && rm -rf "$TD"
  TD="$(d=${TMPDIR:-/tmp}; d=${d%/}; mktemp -d "$d/salecov.XXXXXX")"
  mkdir -p "$TD/scripts" "$TD/tests"
  cp "$CHECK_SRC" "$TD/scripts/check.sh"
  cp "$0" "$TD/tests/test-gate-coverage.sh"
}

run_td() {
  SAVE_PATH="$PATH"
  if [ -n "${1:-}" ]; then PATH="$1"; export PATH; fi
  RC_RUN=0
  OUT="$(cd "$TD" && SALE_GATE_COVERAGE=1 sh scripts/check.sh 2>&1)" || RC_RUN=$?
  PATH="$SAVE_PATH"; export PATH
  printf '%s\n' "$OUT"
  return "$RC_RUN"
}

take() {
  RC=0
  if [ -n "${1:-}" ]; then OUT="$(run_td "$1")" || RC=$?
  else OUT="$(run_td)" || RC=$?; fi
}

trap 'rm -rf "$TD"' EXIT

# Language split: the final gate accepts only the English source plus .vi.md
# layout, and rejects the old shared layout. Later cases cover mixed content, a missing
# Vietnamese reference, an orphan .vi.md, and links outside the old file list.
split_pair() {
  SP_DIR="$(dirname "$TD/$1")"
  mkdir -p "$SP_DIR"
  SP_BASE="$(basename "$1")"
  SP_VI="${SP_BASE%.md}.vi.md"
  SP_B="$(printf '%s' ']')"; SP_P="$(printf '%s' '(')"
  printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
    'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${SP_B}${SP_P}${SP_VI})" \
    '- gate stub en.' > "$TD/$1"
  printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
    'Last updated: 18 Dec 2026.' "English source: [x${SP_B}${SP_P}${SP_BASE})" \
    '- gate stub vn.' > "$TD/${1%.md}.vi.md"
}

entry_stubs() {
  NC_B="$(printf '%s' ']')"; NC_P="$(printf '%s' '(')";
  mkdir -p "$TD/docs" "$TD/rules" "$TD/archive"
  for EP in README.md AGENTS.md PROJECT_CONTEXT.md; do
    printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
      'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${NC_B}${NC_P}${EP%.md}.vi.md)" '- gate stub en.' > "$TD/$EP"
    printf '%s\n' "English source: [x${NC_B}${NC_P}$EP)" '- gate stub vn.' > "$TD/${EP%.md}.vi.md"
  done
  printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
    'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${NC_B}${NC_P}LESSONS.vi.md)" '- gate stub en.' > "$TD/docs/LESSONS.md"
  printf '%s\n' "English source: [x${NC_B}${NC_P}LESSONS.md)" '- gate stub vn.' > "$TD/docs/LESSONS.vi.md"
  printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
    'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${NC_B}${NC_P}STYLE_GUIDE.vi.md)" '- gate stub en.' > "$TD/rules/STYLE_GUIDE.md"
  printf '%s\n' "English source: [x${NC_B}${NC_P}STYLE_GUIDE.md)" '- gate stub vn.' > "$TD/rules/STYLE_GUIDE.vi.md"
  printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
    'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${NC_B}${NC_P}README.vi.md)" '- gate stub en.' > "$TD/archive/README.md"
  printf '%s\n' "English source: [x${NC_B}${NC_P}README.md)" '- gate stub vn.' > "$TD/archive/README.vi.md"
  printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
    'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${NC_B}${NC_P}COMMON_RULES.vi.md)" '- gate stub en.' > "$TD/rules/COMMON_RULES.md"
  printf '%s\n' "English source: [x${NC_B}${NC_P}COMMON_RULES.md)" '- gate stub vn.' > "$TD/rules/COMMON_RULES.vi.md"
  NC_B="$(printf '%s' ']')"; NC_P="$(printf '%s' '(')"
  printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
    'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${NC_B}${NC_P}NEW_CLIENT.vi.md)" \
    "- ref [x${NC_B}${NC_P}COMMON_RULES.md)" '- gate stub en.' > "$TD/rules/NEW_CLIENT.md"
  printf '%s\n' "English source: [x${NC_B}${NC_P}NEW_CLIENT.md)" '- gate stub vn.' > "$TD/rules/NEW_CLIENT.vi.md"
}

NC_B="$(printf '%s' ']')"; NC_P="$(printf '%s' '(')"

cl() {
  printf '%s\n' 'Who: sale-memory maintainers.' 'What: local gate for sale-memory.' \
    'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${NC_B}${NC_P}CHANGELOG.vi.md)" '- x' > "$TD/CHANGELOG.md"
  printf '%s\n' "English source: [x${NC_B}${NC_P}CHANGELOG.md)" '- x' > "$TD/CHANGELOG.vi.md"
  entry_stubs
}

newtd; cl
take /usr/bin:/bin
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'secrets-gitleaks NOT-RUN' || exit 1
echo "$OUT" | grep 'secrets-gitleaks RAN' && exit 1

newtd
printf '%s\n' "$(printf '%s@%s.%s' 'sales' 'acme' 'test')" > "$TD/leak.txt"
cl; take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx "privacy FAIL $TD/leak.txt" || exit 1
echo "$OUT" | grep 'privacy RAN' && exit 1

newtd
printf '2026-12-18 ok name@example.com sentence password\n' > "$TD/ok.txt"
printf '%s\n' 'Who: sale-memory maintainers.' 'What: local gate for sale-memory.' \
  'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${NC_B}${NC_P}CHANGELOG.vi.md)" '- 18 Dec 2026: add the local gate.' > "$TD/CHANGELOG.md"
printf '%s\n' "English source: [x${NC_B}${NC_P}CHANGELOG.md)" '- 18 Dec 2026: thêm cổng kiểm tra cục bộ.' > "$TD/CHANGELOG.vi.md"
entry_stubs
take
[ "$RC" -eq 0 ] || exit 1
for ID in required-files links skills-frontmatter secrets-gitleaks privacy bilingual; do
  echo "$OUT" | grep -q "${ID} RAN" || exit 1
done

newtd
printf '%s\n' "$(printf '%s%s %s %s %s' '+' '1' '234' '567' '8901')" > "$TD/phone.txt"
cl; take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx "privacy FAIL $TD/phone.txt" || exit 1
echo "$OUT" | grep 'privacy RAN' && exit 1

newtd
printf '%s\n' "$(printf '%s%s-%s-%s-%s' '+' '84' '901' '234' '567')" > "$TD/hy.txt"
cl; take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx "privacy FAIL $TD/hy.txt" || exit 1
echo "$OUT" | grep 'privacy RAN' && exit 1

newtd
PW="$(printf '%s%s' 'pass' 'word')"
printf '%s: hunter2\n' "$PW" > "$TD/assign.txt"
cl; take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx "privacy FAIL $TD/assign.txt" || exit 1
echo "$OUT" | grep 'privacy RAN' && exit 1

newtd
printf '%s\n' 'Who: sale-memory maintainers.' 'What: local gate for sale-memory.' \
  'Last updated: 18 Dec 2026.' '### VN' '- x' '### EN' '- x' > "$TD/CHANGELOG.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'bilingual FAIL CHANGELOG.md' || exit 1
echo "$OUT" | grep 'bilingual RAN' && exit 1

newtd; rm -f "$TD/CHANGELOG.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -q 'required-files FAIL.*CHANGELOG.md' || exit 1
echo "$OUT" | grep 'required-files RAN' && exit 1

newtd; cl
i=0
for P in "$(printf '%s%s' 's' 'k-')x" "$(printf '%s%s' 'AK' 'IA')x" \
  "$(printf '%s %s %s' 'BEGIN' 'PRIVATE' 'KEY')" \
  "$(printf '%s %s %s' 'BEGIN' 'RSA' 'PRIVATE KEY')" \
  "$(printf '%s%s' 'xox' 'b-')x" "$(printf '%s%s' 'gh' 'p_')x" \
  "$(printf '%s%s' 'github_pat' '_')x"
do
  i=$((i + 1)); printf '%s\n' "$P" > "$TD/n$i.txt"
done
take
[ "$RC" -ne 0 ] || exit 1
j=0; while [ "$j" -lt 7 ]; do j=$((j + 1))
  echo "$OUT" | grep -qx "privacy FAIL $TD/n$j.txt" || exit 1
done
echo "$OUT" | grep 'privacy RAN' && exit 1

newtd; cl
printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
  'Last updated: 18 Dec 2026.' '### VN' '- gate stub vn.' '### EN' '- gate stub en.' > "$TD/AGENTS.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'bilingual FAIL AGENTS.md' || exit 1
echo "$OUT" | grep 'bilingual RAN' && exit 1

for OM in README.md AGENTS.md PROJECT_CONTEXT.md docs/LESSONS.md; do
  newtd; cl
  rm -f "$TD/$OM"
  take
  [ "$RC" -ne 0 ] || exit 1
  echo "$OUT" | grep -q "required-files FAIL.*${OM}" || exit 1
  echo "$OUT" | grep 'required-files RAN' && exit 1
done

newtd; cl
LK_B="$(printf '%s' ']')"; LK_P="$(printf '%s' '(')"; LK_T="missing-target.md"
printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
  'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${LK_B}${LK_P}README.vi.md)" \
  "- bad [x${LK_B}${LK_P}${LK_T})" '- gate stub en.' > "$TD/README.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'links FAIL missing-target.md' || exit 1
echo "$OUT" | grep 'links RAN' && exit 1

for OM in rules/STYLE_GUIDE.md archive/README.md; do
  newtd; cl
  rm -f "$TD/$OM"
  take
  [ "$RC" -ne 0 ] || exit 1
  echo "$OUT" | grep -q "required-files FAIL.*${OM}" || exit 1
  echo "$OUT" | grep 'required-files RAN' && exit 1
done
newtd; cl
printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
  'Last updated: 18 Dec 2026.' '### VN' '- gate stub vn.' '### EN' '- gate stub en.' > "$TD/archive/README.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'bilingual FAIL archive/README.md' || exit 1
echo "$OUT" | grep 'bilingual RAN' && exit 1

newtd; cl
LK_B="$(printf '%s' ']')"; LK_P="$(printf '%s' '(')"; LK_T="missing-target.md"
printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
  'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${LK_B}${LK_P}STYLE_GUIDE.vi.md)" \
  "- bad [x${LK_B}${LK_P}${LK_T})" '- gate stub en.' > "$TD/rules/STYLE_GUIDE.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'links FAIL missing-target.md' || exit 1
echo "$OUT" | grep 'links RAN' && exit 1

for OM in rules/COMMON_RULES.md rules/NEW_CLIENT.md; do
  newtd; cl
  rm -f "$TD/$OM"
  take
  [ "$RC" -ne 0 ] || exit 1
  echo "$OUT" | grep -q "required-files FAIL.*${OM}" || exit 1
  echo "$OUT" | grep 'required-files RAN' && exit 1
done

for OM in rules/COMMON_RULES.md rules/NEW_CLIENT.md; do
  newtd; cl
  printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
    'Last updated: 18 Dec 2026.' '### VN' '- gate stub vn.' '### EN' '- gate stub en.' > "$TD/$OM"
  take
  [ "$RC" -ne 0 ] || exit 1
  echo "$OUT" | grep -qx "bilingual FAIL ${OM}" || exit 1
  echo "$OUT" | grep 'bilingual RAN' && exit 1
done

for OM in rules/COMMON_RULES.md rules/NEW_CLIENT.md; do
  newtd; cl
  OM_BASE="$(basename "$OM")"
  LK_B="$(printf '%s' ']')"; LK_P="$(printf '%s' '(')"; LK_T="missing-target.md"
  printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
    'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${LK_B}${LK_P}${OM_BASE%.md}.vi.md)" \
    "- bad [x${LK_B}${LK_P}${LK_T})" '- gate stub en.' > "$TD/$OM"
  take
  [ "$RC" -ne 0 ] || exit 1
  echo "$OUT" | grep -qx 'links FAIL missing-target.md' || exit 1
  echo "$OUT" | grep 'links RAN' && exit 1
done

newtd; cl
rm -f "$TD/rules/COMMON_RULES.md"
printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
  'Last updated: 18 Dec 2026.' '- decoy en.' > "$TD/COMMON_RULES.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'links FAIL COMMON_RULES.md' || exit 1
echo "$OUT" | grep 'links RAN' && exit 1

newtd; cl
RB_B="$(printf '%s' ']')"; RB_P="$(printf '%s' '(')"; RB_T="root-only.md"
printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
  'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${RB_B}${RB_P}README.vi.md)" \
  "- bad [x${RB_B}${RB_P}${RB_T})" '- gate stub en.' > "$TD/archive/README.md"
printf '%s\n' 'root stub' > "$TD/$RB_T"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'links FAIL root-only.md' || exit 1
echo "$OUT" | grep 'links RAN' && exit 1

newtd; cl
RB_B="$(printf '%s' ']')"; RB_P="$(printf '%s' '(')"; RB_T="root-only.md"
printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
  'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${RB_B}${RB_P}README.vi.md)" \
  "- bad [x${RB_B}${RB_P}${RB_T})" '- gate stub en.' > "$TD/archive/README.md"
printf '%s\n' 'rules stub' > "$TD/rules/$RB_T"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'links FAIL root-only.md' || exit 1
echo "$OUT" | grep 'links RAN' && exit 1

newtd; cl
SP_B="$(printf '%s' ']')"; SP_P="$(printf '%s' '(')"; SP_T="$(printf '%s%s' 'COMMON_RULES' '.md')"
printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
  'Last updated: 18 Dec 2026.' "Vietnamese reference: [x${SP_B}${SP_P}README.vi.md)" \
  "- bad [x${SP_B}${SP_P}${SP_T})" '- gate stub en.' > "$TD/archive/README.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'links FAIL COMMON_RULES.md' || exit 1
echo "$OUT" | grep 'links RAN' && exit 1

newtd; cl
for SP in README.md rules/COMMON_RULES.md training/00-overview-and-mindset.md; do split_pair "$SP"; done
take
[ "$RC" -eq 0 ] || exit 1
echo "$OUT" | grep -qx 'bilingual RAN' || exit 1

newtd; cl
split_pair README.md
printf '%s\n' '- Tiếng Việt còn sót.' >> "$TD/README.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'bilingual FAIL README.md' || exit 1
echo "$OUT" | grep 'bilingual RAN' && exit 1

newtd; cl
split_pair rules/COMMON_RULES.md
printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
  'Last updated: 18 Dec 2026.' '- gate stub en.' > "$TD/rules/COMMON_RULES.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'bilingual FAIL rules/COMMON_RULES.md' || exit 1
echo "$OUT" | grep 'bilingual RAN' && exit 1

newtd; cl
split_pair rules/COMMON_RULES.md
rm -f "$TD/rules/COMMON_RULES.vi.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'bilingual FAIL rules/COMMON_RULES.md' || exit 1
echo "$OUT" | grep 'bilingual RAN' && exit 1

newtd; cl
SP_B="$(printf '%s' ']')"; SP_P="$(printf '%s' '(')"
printf '%s\n' 'What: gate stub.' 'Who: sale-memory maintainers.' \
  'Last updated: 18 Dec 2026.' "English source: [x${SP_B}${SP_P}GONE.md)" \
  '- gate stub vn.' > "$TD/GONE.vi.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'bilingual FAIL GONE.vi.md' || exit 1
echo "$OUT" | grep 'bilingual RAN' && exit 1

newtd; cl
split_pair CHANGELOG.md
printf '%s\n' '- gate stub vn.' > "$TD/CHANGELOG.vi.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'bilingual FAIL CHANGELOG.vi.md' || exit 1
echo "$OUT" | grep 'bilingual RAN' && exit 1

newtd; cl
LK_B="$(printf '%s' ']')"; LK_P="$(printf '%s' '(')"
mkdir -p "$TD/training"
split_pair training/00-overview-and-mindset.md
printf '%s\n' "- bad [x${LK_B}${LK_P}missing-training.md)" >> "$TD/training/00-overview-and-mindset.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'links FAIL missing-training.md' || exit 1
echo "$OUT" | grep 'links RAN' && exit 1

newtd; cl
mkdir -p "$TD/skills/pitch-deck"
split_pair skills/pitch-deck/SKILL.md
LK_B="$(printf '%s' ']')"; LK_P="$(printf '%s' '(')"
printf '%s\n' "- bad [x${LK_B}${LK_P}missing-vi-target.md)" >> "$TD/skills/pitch-deck/SKILL.vi.md"
take
[ "$RC" -ne 0 ] || exit 1
echo "$OUT" | grep -qx 'links FAIL missing-vi-target.md' || exit 1
echo "$OUT" | grep 'links RAN' && exit 1

exit 0
