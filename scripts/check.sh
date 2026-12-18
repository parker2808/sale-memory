#!/bin/sh
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
GATE_STATUS=0
gate_bad() { GATE_STATUS=1; }

required_files_check() {
  RF_MISSING=""
  for RF_PATH in scripts/check.sh tests/test-gate-coverage.sh CHANGELOG.md README.md \
    AGENTS.md PROJECT_CONTEXT.md docs/LESSONS.md rules/STYLE_GUIDE.md rules/COMMON_RULES.md \
    rules/NEW_CLIENT.md archive/README.md; do
    [ -s "$ROOT/$RF_PATH" ] || RF_MISSING="$RF_MISSING $RF_PATH"
  done
  if [ -n "$RF_MISSING" ]; then
    printf 'required-files FAIL%s\n' "$RF_MISSING"
    gate_bad; return
  fi
  printf 'required-files RAN\n'
}

all_markdown_files() {
  find "$ROOT" -path "$ROOT/.git" -prune -o -type f -name '*.md' -print | LC_ALL=C sort
}

bilingual_check() {
  VI_MARKS='àáảãạăằắẳẵặâầấẩẫậèéẻẽẹêềếểễệìíỉĩịòóỏõọôồốổỗộơờớởỡợùúủũụưừứửữựỳýỷỹỵđÀÁẢÃẠĂẰẮẲẴẶÂẦẤẨẪẬÈÉẺẼẸÊỀẾỂỄỆÌÍỈĨỊÒÓỎÕỌÔỒỐỔỖỘƠỜỚỞỠỢÙÚỦŨỤƯỪỨỬỮỰỲÝỶỸỴĐ'
  BL_LIST="$(d=${TMPDIR:-/tmp}; d=${d%/}; mktemp "$d/salebl.XXXXXX")"
  all_markdown_files > "$BL_LIST"
  while IFS= read -r BL_ABS; do
    BF="${BL_ABS#"$ROOT"/}"
    case "$BF" in
      *.vi.md)
        BL_SRC="${BF%.vi.md}.md"
        if [ ! -f "$ROOT/$BL_SRC" ]; then
          printf 'bilingual FAIL %s\n' "$BF"; gate_bad; rm -f "$BL_LIST"; return
        fi
        BL_SRC_BASE="$(basename "$BL_SRC")"
        LB="$(printf '%s' ']')"; LP="$(printf '%s' '(')"
        if ! grep -qF "${LB}${LP}${BL_SRC_BASE})" "$ROOT/$BF"; then
          printf 'bilingual FAIL %s\n' "$BF"; gate_bad; rm -f "$BL_LIST"; return
        fi
        ;;
      *)
        if grep -qx '### VN' "$ROOT/$BF" || grep -qx '### EN' "$ROOT/$BF"; then
          # Transition only: the old shared layout stays valid until the content is split.
          if ! grep -qx '### VN' "$ROOT/$BF" || ! grep -qx '### EN' "$ROOT/$BF"; then
            printf 'bilingual FAIL %s\n' "$BF"; gate_bad; rm -f "$BL_LIST"; return
          fi
          continue
        fi
        if LC_ALL=C.UTF-8 grep -q "[${VI_MARKS}]" "$ROOT/$BF"; then
          printf 'bilingual FAIL %s\n' "$BF"; gate_bad; rm -f "$BL_LIST"; return
        fi
        BL_VI="${BF%.md}.vi.md"
        BL_VI_BASE="$(basename "$BL_VI")"
        LB="$(printf '%s' ']')"; LP="$(printf '%s' '(')"
        if [ ! -f "$ROOT/$BL_VI" ] || ! grep -qF "${LB}${LP}${BL_VI_BASE})" "$ROOT/$BF"; then
          printf 'bilingual FAIL %s\n' "$BF"; gate_bad; rm -f "$BL_LIST"; return
        fi
        ;;
    esac
  done < "$BL_LIST"
  rm -f "$BL_LIST"
  printf 'bilingual RAN\n'
}

links_check() {
  LB="$(printf '%s' ']')"; LP="$(printf '%s' '(')"
  LK_LIST="$(d=${TMPDIR:-/tmp}; d=${d%/}; mktemp "$d/salelk.XXXXXX")"
  all_markdown_files > "$LK_LIST"
  while IFS= read -r LK_ABS; do
    LF="${LK_ABS#"$ROOT"/}"
    LF_DIR="$(dirname "$LF")"
    [ "$LF_DIR" = . ] && LF_DIR=""
    while IFS= read -r LN || [ -n "$LN" ]; do
      REST="$LN"
      while [ -n "$REST" ]; do
        case "$REST" in
          *"${LB}${LP}"*)
            REST="${REST#*"${LB}${LP}"}"
            LT="${REST%%)*}"
            REST="${REST#*)}"
            LT="${LT%%#*}"
            case "$LT" in ''|http:*|https:*|mailto:*) continue ;; esac
            if [ -n "$LF_DIR" ]; then LPATH="$ROOT/$LF_DIR/$LT"
            else LPATH="$ROOT/$LT"; fi
            [ -e "$LPATH" ] || { printf 'links FAIL %s\n' "$LT"; gate_bad; rm -f "$LK_LIST"; return; }
            ;;
          *) break ;;
        esac
      done
    done < "$LK_ABS"
  done < "$LK_LIST"
  rm -f "$LK_LIST"
  printf 'links RAN\n'
}

skills_frontmatter_check() {
  SK_ANY=0
  for SK_FILE in "$ROOT"/skills/*/SKILL.md; do
    [ -f "$SK_FILE" ] || continue
    SK_ANY=1
    SK_DIR="$(basename "$(dirname "$SK_FILE")")"
    SK_NAME="$(awk '/^---$/{p++;next} p==1 && /^name:/{sub(/^name:[ ]*/,"");print;exit}' "$SK_FILE")"
    if [ "$SK_NAME" != "$SK_DIR" ]; then
      printf 'skills-frontmatter FAIL %s\n' "$SK_FILE"; gate_bad; return
    fi
  done
  if [ "$SK_ANY" -eq 0 ]; then printf 'skills-frontmatter RAN count=0\n'
  else printf 'skills-frontmatter RAN\n'; fi
}

secrets_gitleaks_check() {
  if ! command -v gitleaks >/dev/null 2>&1; then
    printf 'secrets-gitleaks NOT-RUN\n'; gate_bad; return
  fi
  if gitleaks detect --source "$ROOT" --redact --no-banner; then
    printf 'secrets-gitleaks RAN\n'
  else
    printf 'secrets-gitleaks FAIL %s\n' "$?"; gate_bad
  fi
}

privacy_check() {
  N1="$(printf '%s%s' 's' 'k-')"; N2="$(printf '%s%s' 'AK' 'IA')"
  N3="$(printf '%s %s %s' 'BEGIN' 'PRIVATE' 'KEY')"
  N4="$(printf '%s %s %s' 'BEGIN' 'RSA' 'PRIVATE KEY')"
  N5="$(printf '%s%s' 'xox' 'b-')"; N6="$(printf '%s%s' 'gh' 'p_')"
  N7="$(printf '%s%s' 'github_pat' '_')"
  R4P="$(printf '%s_%s|%s-%s|%s%s|%s|%s%s|%s' \
    api key api key api key secret pass word token)"
  PF_LOG="$(d=${TMPDIR:-/tmp}; d=${d%/}; mktemp "$d/salepriv.XXXXXX")"
  find "$ROOT" -path "$ROOT/.git" -prune -o -type f -print | while read -r PF; do
    grep -oE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+' "$PF" 2>/dev/null | while read -r EM; do
      case "${EM#*@}" in example.com|example.org|example.net) ;; *)
        printf 'privacy FAIL %s\n' "$PF"; echo 1 >> "$PF_LOG"; break ;; esac
    done
    grep -oE '\+[0-9][0-9 -]{6,}[0-9]' "$PF" 2>/dev/null | while read -r PH; do
      PD="$(echo "$PH" | tr -cd 0-9 | wc -c | tr -d ' ')"
      if [ "$PD" -ge 8 ] && [ "$PD" -le 15 ]; then
        printf 'privacy FAIL %s\n' "$PF"; echo 1 >> "$PF_LOG"; break
      fi
    done
    for NN in "$N1" "$N2" "$N3" "$N4" "$N5" "$N6" "$N7"; do
      if grep -qF "$NN" "$PF" 2>/dev/null; then
        printf 'privacy FAIL %s\n' "$PF"; echo 1 >> "$PF_LOG"; break
      fi
    done
    grep -qiE "(${R4P})[[:space:]]*[:=][[:space:]]*[^[:space:]]" "$PF" 2>/dev/null && {
      printf 'privacy FAIL %s\n' "$PF"; echo 1 >> "$PF_LOG"
    }
  done
  if [ -s "$PF_LOG" ]; then rm -f "$PF_LOG"; gate_bad; return; fi
  rm -f "$PF_LOG"
  printf 'privacy RAN\n'
}

gate_coverage_check() {
  if [ -n "${SALE_GATE_COVERAGE:-}" ]; then return 0; fi
  if [ ! -f "$ROOT/tests/test-gate-coverage.sh" ]; then
    printf 'gate-coverage NOT-RUN\n'; gate_bad; return
  fi
  SALE_GATE_COVERAGE=1 export SALE_GATE_COVERAGE
  sh "$ROOT/tests/test-gate-coverage.sh"; GC=$?
  if [ "$GC" -eq 0 ]; then printf 'gate-coverage RAN\n'
  else printf 'gate-coverage FAIL %s\n' "$GC"; gate_bad; fi
}

required_files_check
links_check
skills_frontmatter_check
secrets_gitleaks_check
privacy_check
bilingual_check
gate_coverage_check
exit "$GATE_STATUS"
