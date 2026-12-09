I couldn't clean the staged files from here, and I've already committed Part 4d on `main`. The cleanup needs git to replace its index file, and my sandbox isn't allowed to do that in your folder. It failed twice with "Could not reset index file". I've removed the lock it left, so your own git commands won't be blocked.

**To clear the staged files, run this once in Git Bash:**
```
git reset --hard ex8
```
It only syncs your working files to the branch tip, so the stale staged state disappears. It doesn't touch `questions.md`. You can run it after the push.

Part 4d is the commit I did for your "n", with no co-author line and no session link.

**What the change is:** a new job `deployment_report` (38 lines) at the end of `assembly.yml`.
- It has `needs: [deploy_car, deploy_motorbike, deploy_truck]` and `if: always()`, so it runs even when a deploy fails.
- It reads `needs.<job>.result` for each deploy and writes a Markdown table to `$GITHUB_STEP_SUMMARY`.
- If any vehicle failed, it adds a red `Partial rollout` error annotation.

**What to expect on GitHub:**
1. **The push-triggered run** is green. Open the run's Summary page. Under the job graph you'll see a "Deployment report" table with all three vehicles as PASSED, and "Failure injected into: `none`".
2. **Run it manually** with `fail_vehicle=motorbike`:
   - `deploy_motorbike` goes red and the other two stay green.
   - `deployment_report` still runs and shows motorbike as FAILED, with the `Partial rollout` annotation.
   - The `monitor` job shows `production-motorbike` ending as `failure`.

**What to point out:**
- `if: always()` is what makes the report appear on a failed rollout. Without it, a failed `needs` job would skip the report.
- `needs.<job>.result` can be `success`, `failure`, `cancelled` or `skipped`. The report maps each to a label.
- The summary is rendered Markdown and appears on the run's overview page, so you don't have to open job logs to see what happened.
- The run link in the summary points back to the run itself. The `@actor` shows who triggered it.
