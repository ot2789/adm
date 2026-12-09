#!/usr/bin/env python3
"""Export the exercise branches of this repo into replay/ and commit it on `base`.

Run inside the adm repo:  python3 build_data.py [notes.json]
Reads the branches ex1 ... ex10 (local, or origin/ if there is no local one),
rewrites the branch names in the workflow files to `main`, writes
replay/data/... and replay/replay.sh, and creates ONE new commit on the local
`base` branch. Nothing else in the repo is touched.
"""
import json, os, re, subprocess, sys, tempfile, shutil

HERE = os.path.dirname(os.path.abspath(__file__))
def git(*a, env=None, inp=None, text=True):
    r = subprocess.run(["git", *a], capture_output=True, env=env, input=inp)
    if r.returncode: raise SystemExit("git %s failed: %s" % (" ".join(a), r.stderr.decode(errors="replace")))
    return r.stdout.decode() if text else r.stdout
def ref(b):
    for r in ("refs/heads/" + b, "refs/remotes/origin/" + b):
        if subprocess.run(["git", "rev-parse", "-q", "--verify", r], capture_output=True).returncode == 0: return r
    raise SystemExit("no branch " + b)

EXERCISES = [  # label, branch, title
 ("0", "ex0", "Exercise 0 - The Warm-Up"),
 ("1", "ex1", "Exercise 1 - Jobs, Steps, and Artifacts"),
 ("2", "ex2", "Exercise 2 - Container Jobs, continue-on-error, and Step Summaries"),
 ("3", "ex3", "Exercise 3 - Triggers, Inputs, and Concurrency"),
 ("4", "ex4", "Exercise 4 - Debugging a Broken Workflow"),
 ("2.1", "ex2_1", "Exercise 2.1 - What $GITHUB_STEP_SUMMARY actually does"),
 ("5", "ex5", "Exercise 5 - Secrets, Variables & Environment Scopes"),
 ("6", "ex6", "Exercise 6 - Step Outputs, Job Outputs & Contexts"),
 ("7", "ex7", "Exercise 7 - Conditions, Matrix & Reusable Workflows"),
 ("8", "ex8", "Exercise 8 - Deploying Through the API - Environments, Live Status, Monitoring"),
 ("9", "ex9", "Exercise 9 - Rollback, State, Idempotency (homework)"),
 ("10", "ex10", "Exercise 10 - Capstone, Release From Scratch (homework)"),
]
PREREQ = {
 "0": "The repository should be public or have Actions enabled; nothing else is needed.",
 "4": "Optional: the repository secret ACTIONS_STEP_DEBUG (value true) shows the extra debug lines in Step 1; set it to false or delete it afterwards.",
 "5": "Repository secret DEPLOY_TOKEN = my-secret-token-123 (Settings -> Secrets and variables -> Actions).\nRepository variable APP_VERSION = 1.0.0 (Variables tab); Step 2 reads it, set it back to 1.0.0 before replaying.",
 "7": "Repository secret DEPLOY_TOKEN = my-secret-token-123 (exactly this value, a later part counts its characters).",
 "8": "Repository secret DEPLOY_TOKEN = my-secret-token-123 and repository variable APP_VERSION = 1.0.0.\nThe repository must be public (the health checks call raw.githubusercontent.com).",
 "9": "Repository secret DEPLOY_TOKEN = my-secret-token-123 and repository variable APP_VERSION = 1.0.0, as in Exercise 8; the repository must be public.\nThe branches deploy-state and prod-car/prod-motorbike/prod-truck are created by the second step. Branches release/v... that the workflow creates on GitHub are not removed by the replay: delete them on the Branches page before a replay.",
 "10": "Set by hand in Settings (nothing here is automated):\n  Variables: FLEET_NAME = Northline Robotics, ARTIFACT_RETENTION_DAYS = 2\n  Secret:    FLEET_TOKEN = repo-level-token\n  Environments: staging (nothing else) and production, with the environment secret FLEET_TOKEN = production-only-token-much-longer\nThe repository must be public (the health check fetches a raw file).",
}
DEFAULT_NOTES = {"0": "Starting point of the exercise. The first run starts on this push."}
def norm_msg(s):
    s = re.sub(r" \(restart\)", "", s); s = re.sub(r" \(trigger on ex\d+\)", "", s); return s
def norm_file(data):
    t = data.decode("utf-8")
    t = re.sub(r"branches: \[ex\d+(_1)?(, main)?\]", "branches: [main]", t)
    t = re.sub(r"github\.ref_name == 'ex\d+(_1)?' \|\| github\.ref_name == 'main'", "github.ref_name == 'main'", t)
    t = re.sub(r"github\.ref_name == 'ex\d+(_1)?'", "github.ref_name == 'main'", t)
    return t.encode("utf-8")

notes = json.load(open(sys.argv[1], encoding="utf-8")) if len(sys.argv) > 1 else {}
root = tempfile.mkdtemp(); R = os.path.join(root, "replay"); D = os.path.join(R, "data"); os.makedirs(D)
base = git("rev-parse", ref("base")).strip()

def write(p, s, binary=False):
    os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, "wb" if binary else "w", **({} if binary else {"encoding": "utf-8", "newline": "\n"})).write(s)

for n, (label, br, title) in enumerate(EXERCISES, 1):
    ed = os.path.join(D, "%02d-%s" % (n, br))
    write(os.path.join(ed, "label"), label + "\n"); write(os.path.join(ed, "title"), title + "\n")
    if label in PREREQ: write(os.path.join(ed, "prereq"), PREREQ[label] + "\n")
    mb = git("merge-base", base, ref(br)).strip()       # the original License commit
    commits = git("rev-list", "--reverse", mb + ".." + ref(br)).split()
    steps = []   # (kind, msg, files{path:bytes}, deleted[], note, branch)
    parent = mb
    for c in commits:
        subj = git("log", "-1", "--format=%s", c).strip()
        diff = git("diff", "--name-status", "-z", parent, c).split("\0")
        files, dele = {}, []
        it = iter(diff)
        for st in it:
            if not st: continue
            p = next(it)
            if st[0] == "D": dele.append(p)
            else: files[p] = norm_file(git("show", c + ":" + p, text=False))
        note = notes.get(subj, "")
        steps.append(("commit", norm_msg(subj), files, dele, note, ""))
        parent = c
    if label == "9":   # branches that the exercise creates by hand (Parts 0b-0d)
        sf = {"state/" + f: git("show", ref("deploy-state") + ":state/" + f, text=False) for f in ["_index.json", "car.json", "motorbike.json", "truck.json"]}
        steps.insert(1, ("branch", "ex9 state: deploy-state and the prod-* pointer branches", sf, [], notes.get("ex9 state branches", ""), "deploy-state prod-car prod-motorbike prod-truck"))
    if label == "7":   # second-branch demonstrations (feature2/ex7), after "part 1" and at the end
        spec = ("branch", "ex7 part 1: feature2/ex7 with vehicles/spec.txt", {"vehicles/spec.txt": b"spec\n"}, [],
                "This step makes a second branch, feature2/ex7, from main and adds vehicles/spec.txt to it (main stays as it is). Push it, then wait a minute: NO new run, because the trigger lists only main.\nThen Actions -> Vehicle Assembly -> Run workflow -> branch feature2/ex7 -> Run workflow. Expect a green run with the three deploys grey (skipped): the `if:` skipped them on purpose, so grey is right here.", "feature2/ex7")
        fin = ("branch", "ex7 part 4: recreate feature2/ex7 from main", {}, [],
               "This step recreates feature2/ex7 from the current main (no spec.txt). Push it, then Actions -> Vehicle Assembly -> Run workflow -> branch feature2/ex7.\nExpect: the three deploys skipped, everything else green including the two compatibility_check boxes. A branch keeps its own copy of the workflow files, which is why the old feature2/ex7 still had the Part 1 workflow.", "feature2/ex7")
        steps.insert(2, spec); steps.append(fin)
    for i, (kind, msg, files, dele, note, branch) in enumerate(steps, 1):
        sd = os.path.join(ed, "s%02d" % i)
        write(os.path.join(sd, "kind"), kind + "\n"); write(os.path.join(sd, "msg"), msg + "\n")
        if i == 1 and not note: note = DEFAULT_NOTES["0"]
        write(os.path.join(sd, "notes.md"), note + "\n")
        if branch: write(os.path.join(sd, "branch"), branch + "\n")
        for p, data in files.items(): write(os.path.join(sd, "files", p), data, binary=True)
        if dele: write(os.path.join(sd, "deleted"), "\n".join(dele) + "\n")
    print("%-5s %-6s %2d steps" % (label, br, len(steps)))

shutil.copy(os.path.join(HERE, "replay.sh"), os.path.join(R, "replay.sh"))
shutil.copy(os.path.join(HERE, "README.md"), os.path.join(R, "README.md"))
os.makedirs(os.path.join(R, "tools")); shutil.copy(os.path.join(HERE, "build_data.py"), os.path.join(R, "tools", "build_data.py"))
write(os.path.join(root, ".gitattributes"), "*.sh text eol=lf\nreplay/** text eol=lf\n")

idx = os.path.join(root, ".idx"); env = dict(os.environ, GIT_INDEX_FILE=idx)
orig = git("merge-base", base, ref("ex1")).strip()     # original tree (License only)
git("read-tree", orig, env=env)
for dp, dn, fn in os.walk(root):
    for f in fn:
        full = os.path.join(dp, f); rel = os.path.relpath(full, root).replace(os.sep, "/")
        if rel == ".idx": continue
        blob = git("hash-object", "-w", "--no-filters", full).strip()
        git("update-index", "--add", "--cacheinfo", "100644,%s,%s" % (blob, rel), env=env)
tree = git("write-tree", env=env).strip()
msg = "Add replay tool: replay.sh and the exercise steps for main"
c = git("commit-tree", tree, "-p", base, "-m", msg).strip()
old = subprocess.run(["git", "rev-parse", "-q", "--verify", "refs/heads/base"], capture_output=True).stdout.decode().strip()
git("update-ref", "refs/heads/base", c, *( [old] if old else [""] ))
print("base ->", c[:7]); shutil.rmtree(root)
