# Exam-style shell setup. Load it with:  source profile
# (add `source /path/to/this/repo/profile` to ~/.bashrc to make it permanent)
CKA_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
export PATH="$CKA_ROOT:$PATH"            # puts `cka` on your PATH

alias k=kubectl
source <(kubectl completion bash)
complete -o default -F __start_kubectl k
export do="--dry-run=client -o yaml"     # k run web --image=nginx $do > pod.yaml
export now="--force --grace-period=0"    # k delete pod web $now

# On the exam you reach nodes with `ssh <node>`. Here nodes are kind containers,
# so `ssh cka-worker2` opens a root shell in that container instead.
ssh() {
  case "${1:-}" in
    cka-control-plane|cka-worker|cka-worker2) docker exec -it "$1" bash -l ;;
    *) command ssh "$@" ;;
  esac
}
