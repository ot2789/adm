I also moved a few stale lock files out of the way in your repo's `.git` folder. They were left behind by my earlier commits. You'll see files named like `stale-head-lock-…` and `stale-ex8-lock-…` there. They're empty and safe to delete whenever you like.

**What the change is:** one line added at the top of the assembly workflow:
```yaml
run-name: "Assembly #${{ github.run_number }} - fail_vehicle=${{ inputs.fail_vehicle }}"
```

**What to expect on GitHub:**
1. **The push-triggered run** is titled `Assembly #N - fail_vehicle=`, and the value is empty. A push has no `inputs`, so that expression evaluates to an empty string. It's all green.
2. **The manual run:** click Run workflow, choose branch `main`, and set `fail_vehicle` to `car`. The run is titled `Assembly #N+1 - fail_vehicle=car`.
   - `deploy_car` goes red after three health-check attempts.
   - `deploy_motorbike` and `deploy_truck` stay green.

**What to point out:**
- Before this change, every run was titled with the commit message or "Run workflow", so you couldn't tell a car failure from a truck failure without opening it. Now the run list shows it at a glance.
- `run-name` is evaluated before any job runs. It can use `github.*` and `inputs.*`, but not job outputs or `env`.
- Compare it with the 3d truck run in the list. The two manual runs are now distinguishable by title.

**Then, no commit (Part 4b):** open the `deploy_truck / deploy` log of the Part 3d manual run (or `deploy_car` of this one). The three attempts are collapsible `::group::` sections; every `::group::` needs its `::endgroup::`.
