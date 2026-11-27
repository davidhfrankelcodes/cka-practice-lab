# Shared helpers for question scripts (setup.sh, check.sh, solution.sh, cleanup.sh).
# Source it with:  source "$(dirname "$0")/../../lib/common.sh"
set -uo pipefail
CKA_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
CP=cka-control-plane; W1=cka-worker; W2=cka-worker2
QDIR=$(cd "$(dirname "$0")" && pwd)
QID=$(basename "$QDIR" | cut -d- -f1)
ANS="${CKA_ANSWERS:-$CKA_ROOT/answers}/$QID"   # answer/workspace dir for this question
mkdir -p "$ANS" "$CKA_ROOT/.cka/logs"

# ---------- general ----------
node() { local n=$1; shift; docker exec -i "$n" bash -c "$*"; }   # run a command on a node (exam: ssh <node>)
reset_ns() { for ns in "$@"; do kubectl delete ns "$ns" --ignore-not-found --wait --timeout=120s >/dev/null 2>&1 || true; kubectl create ns "$ns" >/dev/null; done; }
apply() { kubectl apply -f - >/dev/null; }                         # apply YAML from stdin
wait_ready() { kubectl wait --for=condition=Ready --timeout="${T:-180s}" "$@" >/dev/null; }
wait_deploy() { local ns=$1; shift; for d in "$@"; do kubectl -n "$ns" rollout status deploy/"$d" --timeout="${T:-180s}" >/dev/null; done; }
provide_files() { [[ -d $QDIR/files ]] && cp -r "$QDIR/files/." "$ANS/"; return 0; }
api_up() { for _ in $(seq 1 "${1:-60}"); do kubectl get --raw=/readyz >/dev/null 2>&1 && return 0; sleep 3; done; return 1; }
backup_node_file() { node "$1" "mkdir -p /root/.cka-backup && [ -f /root/.cka-backup/\$(echo $2 | tr / _) ] || cp -a $2 /root/.cka-backup/\$(echo $2 | tr / _)"; }
restore_node_file() { node "$1" "b=/root/.cka-backup/\$(echo $2 | tr / _); [ -f \$b ] && cp -a \$b $2 && rm -f \$b || true"; }

# ---------- setup ----------
setup_begin() {
  exec 3>&1 >"$CKA_ROOT/.cka/logs/$QID-setup.log" 2>&1
  set -eE; trap 'echo "setup for Q$QID failed at line $LINENO, see .cka/logs/$QID-setup.log" >&3; exit 1' ERR
}
setup_done() { echo "Q$QID ready" >&3; }

# ---------- checks ----------
_fail=0
pass() { echo "  PASS $*"; }
fail() { echo "  FAIL $*"; _fail=1; }
ok() { local d=$1; shift; if "$@" >/dev/null 2>&1; then pass "$d"; else fail "$d"; fi; }          # ok "desc" cmd...
not() { local d=$1; shift; if "$@" >/dev/null 2>&1; then fail "$d"; else pass "$d"; fi; }         # passes when cmd fails
eq() { if [[ $2 == "$3" ]]; then pass "$1"; else fail "$1 (got '${2:0:80}')"; fi; }                 # eq "desc" actual expected
jp() { local p="${@: -1}"; kubectl get "${@:1:$#-1}" -o jsonpath="$p" 2>/dev/null; }               # jp pod x -n ns '{.spec...}'
can() { kubectl auth can-i "$@" >/dev/null 2>&1 && echo yes || echo no; }
in_pod() { local ns=$1 pod=$2; shift 2; timeout 20 kubectl -n "$ns" exec "$pod" -- sh -c "$*" 2>/dev/null; }
fetch() { in_pod "$1" "$2" "wget -qO- -T 3 $3"; }                                                  # fetch ns pod url
file_has() { [[ -f $1 ]] && grep -qE -- "$2" "$1"; }
filetrim() { [[ -f $1 ]] && tr -d '[:space:]' <"$1"; }
result() { if ((_fail)); then echo "RESULT: FAIL"; exit 1; else echo "RESULT: PASS"; exit 0; fi; }
node_ready() { jp node "$1" '{.status.conditions[?(@.type=="Ready")].status}'; }
wait_node() { for _ in $(seq 1 90); do [[ $(node_ready "$1") == "$2" ]] && return 0; sleep 2; done; return 1; }   # wait_node cka-worker False
client_pod() { kubectl -n "$1" run "${2:-client}" ${3:+-l $3} --image=busybox:1.37 --restart=Never -- sleep infinity >/dev/null; wait_ready pod/"${2:-client}" -n "$1"; }   # client_pod ns [name] [labels]
reaches() { fetch "$1" "$2" "$3" | grep -q "${4:-.}"; }   # reaches ns pod url [pattern]
