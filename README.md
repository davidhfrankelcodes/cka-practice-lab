# CKA practice lab

A local, exam-style lab for the **Certified Kubernetes Administrator** exam: a 3-node kubeadm cluster running in Docker, plus **100 hands-on questions**, each with a setup script, an automatic grader and a reference solution. There's also a timed mock-exam mode.

The questions follow the current CKA curriculum and its domain weights:

| Domain | Exam weight | Questions |
|---|---|---|
| Troubleshooting | 30% | 30 |
| Cluster Architecture, Installation & Configuration | 25% | 25 |
| Services & Networking | 20% | 20 |
| Workloads & Scheduling | 15% | 15 |
| Storage | 10% | 10 |

Topics include broken kubelets, container runtimes and control-plane static pods; etcd backup and restore; kubeadm certificates and tokens; RBAC and CSRs; Helm and Kustomize; CRDs; NetworkPolicies (tested for real, not just by reading YAML); Ingress and the Gateway API; CoreDNS; scheduling; and persistent storage.

## Requirements

- Linux (x86_64 or arm64). It runs fine on a small ARM board with 4 GB of RAM or more.
- [Docker](https://docs.docker.com/engine/install/), usable by your user without sudo
- `curl`, `tar`, `openssl`, `sha256sum`, about 5 GB of free disk space

## Install

```bash
git clone https://github.com/davidhfrankelcodes/cka-practice-lab.git cka-lab && cd cka-lab
./install.sh          # kind, kubectl, helm -> ~/.local/bin (pinned, checksum-verified)
source profile        # k alias, completion, $do, `ssh <node>`, puts `cka` on PATH
cka up                # create the cluster (5-15 min the first time: it pre-pulls practice images)
```

Add `source /path/to/cka-lab/profile` to your `~/.bashrc` to keep the exam shell setup.

## Practice

```bash
cka list              # all questions by domain, with your progress
cka start             # set up the next question you haven't passed, and print it
cka start 37          # ...or a specific one, or: cka start random
cka check             # grade your work
cka solution          # reference solution, with explanations
```

Starting a question tears down the previous one (its namespaces, and any node or cluster changes it made), so you can move between questions freely. If you wreck the cluster, `cka reset` rebuilds it in a few minutes.

Questions that ask you to write files use `answers/<n>/` in this repo. It's also the place to keep your own YAML. `answers/` and your progress (`.cka/`) are git-ignored.

## Mock exam

```bash
cka exam              # 16 random questions, weighted by domain, 120 minutes
cka exam status       # time used
cka exam grade        # weighted score; 66% passes
```

The exam sheet is written to `answers/exam.md`. Like the real exam, all the tasks are set up at once, and some of them break nodes or control-plane components.

## How it maps to the real exam

| Real exam | This lab |
|---|---|
| `ssh <node>` | `ssh cka-control-plane`, `ssh cka-worker`, `ssh cka-worker2` (via `profile`; opens a root shell in the node container) |
| `sudo -i` on nodes | available (you're already root) |
| vim, `etcdctl`, `crictl`, `kubeadm` on nodes | installed on the nodes |
| several clusters / contexts | one cluster, context `kind-cka` |

Not covered: `kubeadm upgrade`, and joining freshly built nodes. kind nodes are containers built from a fixed image. Read through those procedures in the docs.

## Writing questions

Each question is a folder `questions/NNN-slug/`:

- `question.md`: front matter (`title`, `domain`, `weight`, `minutes`, `namespaces`, optional `exclusive`) followed by the task
- `setup.sh`: builds the scenario (quietly; output goes to `.cka/logs/`)
- `check.sh`: the grader, using the helpers in `lib/common.sh`
- `solution.sh`: the reference solution, runnable and commented
- `cleanup.sh` (optional): undoes changes outside the question's namespaces, such as node files, taints or cluster-scoped objects

`exclusive` tags mark questions that can't be set up at the same time (for example two faults on the same kubelet), so exam mode never picks both.

`tests/run.sh [ids]` checks each question end to end: setup, then the check must fail, then the solution, then the check must pass, then cleanup.
