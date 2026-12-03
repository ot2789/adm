**What changed:** `start` gets a step, `Print manual run info`, with `if: github.event_name == 'workflow_dispatch'`. It prints `${{ inputs.vehicle }}` and `${{ inputs.environment }}`.

**Expect, push run first:**
- **Result:** green.
- **The step:** open job `start`. `Print manual run info` is **skipped**, because the event is `push`, not a manual run.

**Then start it by hand:**
1. Actions → **Test Pipeline** → **Run workflow**.
2. Choose branch `main`, set environment to `production` and vehicle to `truck`.
3. Click the green **Run workflow**, reload, and open the new run.

**Expect on the manual run:**
- **The log:** in job `start`, the step prints `Manual run: deploying truck to production`.
- **The run title:** it shows no commit message, because nobody pushed.
- **What to point out:** the same file behaves differently depending on how it was started. The form values arrive as `inputs.*`, and `github.event_name` tells you the trigger.
