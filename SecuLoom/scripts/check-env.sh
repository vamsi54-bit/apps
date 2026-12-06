#!/usr/bin/env bash
ok=0; bad=0
check() {
  if command -v "$2" >/dev/null 2>&1; then
    printf "  [OK]   %-16s %s\n" "$1" "$("$2" --version 2>&1 | head -n1)"; ok=$((ok+1))
  elif [ "$3" = "1" ]; then
    printf "  [MISS] %-16s REQUIRED\n" "$1"; bad=$((bad+1))
  else
    printf "  [skip] %-16s optional\n" "$1"
  fi
}
echo "SecuLoom environment check"
check git git 1
if command -v python3 >/dev/null; then check python python3 1; else check python python 1; fi
check node node 1
check npm npm 1
check docker docker 1
if docker compose version >/dev/null 2>&1; then
  echo "  [OK]   docker compose   $(docker compose version | head -n1)"; ok=$((ok+1))
else echo "  [MISS] docker compose   REQUIRED"; bad=$((bad+1)); fi
check nmap nmap 0
check psql psql 0
echo; echo "OK: $ok   Missing required: $bad"
[ "$bad" -eq 0 ]