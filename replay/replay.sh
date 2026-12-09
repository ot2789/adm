#!/usr/bin/env bash
# ADM-034 replay tool.
# Replays the exercises on the main branch of this repo, one commit at a time.
#   bash replay/replay.sh          (run it inside the adm repository)
# main is reset from the base branch every time an exercise starts. Uncommitted
# changes to tracked files are discarded; untracked files (questions.md) stay.
set -u

# run from a temporary copy: the script file itself disappears when main is reset
if [ -z "${REPLAY_CHILD:-}" ]; then
  T=$(mktemp -d 2>/dev/null || mktemp -d -t replay) || exit 1
  cp "$0" "$T/replay.sh"
  REPLAY_CHILD=1 REPLAY_TMP="$T" exec bash "$T/replay.sh" "$@"
fi

die() { echo "ERROR: $*" >&2; exit 1; }
if [ -t 1 ] && [ -z "${NO_COLOR:-}" ]; then B=$'\033[1m'; G=$'\033[32m'; Y=$'\033[33m'; C=$'\033[36m'; Z=$'\033[0m'; else B=; G=; Y=; C=; Z=; fi

ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || die "run this inside the adm repository"
cd "$ROOT" || exit 1
GITDIR=$(git rev-parse --absolute-git-dir)
STATE="$GITDIR/replay-state"
BASE_REF=refs/heads/base
git rev-parse -q --verify "$BASE_REF" >/dev/null || BASE_REF=refs/remotes/origin/base
git rev-parse -q --verify "$BASE_REF" >/dev/null || die "branch base not found (git fetch, or git checkout base)"
BASE=$(git rev-parse "$BASE_REF")
git archive "$BASE" replay/data 2>/dev/null | tar -x -C "$REPLAY_TMP" || die "replay/data is missing on the base branch"
DATA="$REPLAY_TMP/replay/data"
HAS_ORIGIN=0; git remote get-url origin >/dev/null 2>&1 && HAS_ORIGIN=1
if [ -z "$(git config user.name)" ]; then export GIT_AUTHOR_NAME=Trainer GIT_COMMITTER_NAME=Trainer; fi
if [ -z "$(git config user.email)" ]; then export GIT_AUTHOR_EMAIL=trainer@example.com GIT_COMMITTER_EMAIL=trainer@example.com; fi

EX=""; POS=0; AUTO=0; SIDE=""; PUSHED=0

save_state() {
  { echo "EX='$EX'"; echo "POS=$POS"; echo "AUTO=$AUTO"; echo "SIDE='$SIDE'"; echo "PUSHED=$PUSHED"
    echo "HEAD_SAVED=$(git rev-parse -q --verify refs/heads/main 2>/dev/null)"; } > "$STATE"
}
sd()      { printf '%s/%s/s%02d' "$DATA" "$EX" "$1"; }
nsteps()  { local n=0; while [ -d "$(sd $((n+1)))" ]; do n=$((n+1)); done; echo "$n"; }
label()   { cat "$DATA/$1/label"; }
title()   { cat "$DATA/$1/title"; }

# make_commit <step dir> <parent>  -> prints the new commit
make_commit() {
  local d=$1 parent=$2 ix="$REPLAY_TMP/index" f blob tree
  rm -f "$ix"
  GIT_INDEX_FILE=$ix git read-tree "$parent" || return 1
  if [ -d "$d/files" ]; then
    while IFS= read -r f; do
      blob=$(git hash-object -w --no-filters "$d/files/$f") || return 1
      GIT_INDEX_FILE=$ix git update-index --add --cacheinfo "100644,$blob,$f" || return 1
    done < <(cd "$d/files" && find . -type f | sed 's|^\./||')
  fi
  if [ -f "$d/deleted" ]; then
    while IFS= read -r f; do [ -n "$f" ] && GIT_INDEX_FILE=$ix git update-index --force-remove "$f"; done < "$d/deleted"
  fi
  tree=$(GIT_INDEX_FILE=$ix git write-tree) || return 1
  git commit-tree "$tree" -p "$parent" -m "$(cat "$d/msg")"
}

# apply_step <n> <main head>  -> prints the new main head (side-branch steps leave main alone)
apply_step() {
  local d; d=$(sd "$1")
  if [ "$(cat "$d/kind")" = "branch" ]; then
    local b c; 
    if [ -d "$d/files" ] && [ -n "$(ls -A "$d/files")" ]; then c=$(make_commit "$d" "$2") || return 1; else c=$2; fi
    for b in $(cat "$d/branch"); do git update-ref "refs/heads/$b" "$c" || return 1; done
    echo "$2"
  else
    make_commit "$d" "$2"
  fi
}

register_side() {   # remember side branches made by step $1 (apply_step runs in a subshell)
  local d; d=$(sd "$1")
  if [ "$(cat "$d/kind")" = "branch" ]; then
    local b
    for b in $(cat "$d/branch"); do
      case " $SIDE " in *" $b "*) ;; *) SIDE="$SIDE $b";; esac
    done
  fi
}
drop_side() {
  local b
  for b in $SIDE $(git for-each-ref --format='%(refname:short)' refs/heads/feature2); do git branch -D "$b" >/dev/null 2>&1; done
  SIDE=""
}
set_main() { git checkout -q -f -B main "$1" 2>/dev/null || die "could not move main"; }

rebuild_to() {   # rebuild main from base up to step $1
  local k head=$BASE
  drop_side
  for ((k=1; k<=$1; k++)); do head=$(apply_step "$k" "$head") || die "step $k failed"; register_side "$k"; done
  set_main "$head"; POS=$1; PUSHED=0
}
next_step() {
  local head new; head=$(git rev-parse refs/heads/main)
  new=$(apply_step $((POS+1)) "$head") || die "step failed"
  register_side $((POS+1))
  set_main "$new"; POS=$((POS+1)); PUSHED=0
}

do_push() {
  [ "$HAS_ORIGIN" = 1 ] || { echo "${Y}No remote called origin: nothing to push.${Z}"; return; }
  echo "${C}git push --force origin main$SIDE${Z}"
  if git push --force origin main $SIDE; then PUSHED=1; else echo "${Y}Push failed (see above). Fix it and press p.${Z}"; fi
}

show_step() {
  local d total; d=$(sd "$POS"); total=$(nsteps)
  echo
  echo "${B}$(title "$EX")${Z}"
  echo "${B}Position $POS of $total${Z}  $( [ "$POS" = "$total" ] && echo '(last)')   $( [ "$PUSHED" = 1 ] && echo "${G}[pushed]${Z}" || echo "${Y}[not pushed yet]${Z}")"
  if [ "$(cat "$d/kind")" = "branch" ]; then echo "Side branch(es): $(tr '\n' ' ' < "$d/branch")  (main is unchanged by this step)"; fi
  echo "Commit: $(cat "$d/msg")"
  echo "------------------------------------------------------------"
  sed 's/\*\*//g' "$d/notes.md"
  echo "------------------------------------------------------------"
}

list_steps() {
  local k t d; t=$(nsteps); echo
  for ((k=1; k<=t; k++)); do
    d=$(sd "$k"); printf ' %s %2d  %s%s\n' "$( [ "$k" = "$POS" ] && echo '>' || echo ' ')" "$k" "$(cat "$d/msg")" "$( [ "$(cat "$d/kind")" = branch ] && echo '   [side branch]')"
  done; echo
}

start_exercise() {   # $1 = data dir name
  EX=$1
  if [ -f "$DATA/$EX/prereq" ]; then echo; echo "${B}Before you start:${Z}"; cat "$DATA/$EX/prereq"; echo; read -r -p "Press Enter when it is set... " _; fi
  rebuild_to 1
  save_state; show_step
  [ "$AUTO" = 1 ] && do_push
  save_state
}

menu() {
  local d n ans keep=$EX
  echo; echo "${B}Exercises (in the order they are taught)${Z}"
  for d in $(ls "$DATA"); do
    EX=$d; n=$(nsteps)
    printf '  %-5s %s  (%s steps)\n' "$(label "$d")" "$(title "$d" | sed 's/^Exercise [0-9.]* - //')" "$n"
  done
  EX=$keep
  echo; read -r -p "Exercise number (empty to cancel): " ans || return 1
  [ -z "$ans" ] && return 1
  for d in $(ls "$DATA"); do [ "$(label "$d")" = "$ans" ] && { start_exercise "$d"; return 0; }; done
  echo "${Y}No such exercise.${Z}"; EX=$keep; return 1
}

help_keys() {
  cat <<'H'
  n (or Enter)  next step: makes the next commit on main
  b             back one step: rebuilds main without the last step (needs a force push)
  g N           go to position N: rebuilds main up to that step
  l             list the steps of this exercise
  s             show the notes of this step again
  r             restart the exercise from step 1
  p             push main (and side branches) to GitHub with --force
  a             switch auto-push on/off
  m             pick another exercise
  q             quit (the position is remembered)
H
}

# ---- start ------------------------------------------------------------
if [ -f "$STATE" ]; then
  # shellcheck disable=SC1090
  . "$STATE"
  if [ -n "$EX" ] && [ -d "$DATA/$EX" ] && [ "$(git rev-parse -q --verify refs/heads/main 2>/dev/null)" = "${HEAD_SAVED:-x}" ]; then
    echo "Last time: $(title "$EX"), step $POS."
    read -r -p "Continue there? [Y/n] " a
    case "$a" in n|N) EX=""; POS=0;; *) show_step;; esac
  else EX=""; POS=0; fi
fi
[ -z "$EX" ] && { menu || { echo "Bye."; exit 0; }; }

echo; help_keys
while true; do
  total=$(nsteps)
  read -r -p "[ex $(label "$EX"), $POS/$total] n/b/g N/l/s/r/p/a/m/q ? > " cmd arg || break
  case "${cmd:-n}" in
    n|N|"") if [ "$POS" -ge "$total" ]; then echo "${Y}Last step of this exercise. Press m to pick the next one.${Z}"; else next_step; show_step; [ "$AUTO" = 1 ] && do_push; fi;;
    b|B)    if [ "$POS" -le 1 ]; then echo "${Y}Already at the first step.${Z}"; else rebuild_to $((POS-1)); show_step; [ "$AUTO" = 1 ] && do_push || echo "${Y}main was rebuilt: press p to force-push it.${Z}"; fi;;
    g|G)    if [[ "${arg:-}" =~ ^[0-9]+$ ]] && [ "$arg" -ge 1 ] && [ "$arg" -le "$total" ]; then rebuild_to "$arg"; show_step; [ "$AUTO" = 1 ] && do_push || echo "${Y}main was rebuilt: press p to force-push it.${Z}"; else echo "Use: g N  (1-$total)"; fi;;
    l|L)    list_steps;;
    s|S)    show_step;;
    r|R)    start_exercise "$EX";;
    p|P)    do_push;;
    a|A)    if [ "$AUTO" = 1 ]; then AUTO=0; echo "Auto-push OFF"; else AUTO=1; echo "Auto-push ON (every new commit is pushed at once)"; fi;;
    m|M)    menu;;
    h|H|\?) help_keys;;
    q|Q)    break;;
    *)      echo "Unknown key. h = help";;
  esac
  save_state
done
save_state
echo "Bye. Position saved: $(title "$EX"), step $POS."
