**What changed:** `start` gets a first step, `Write summary header`. It writes "Vehicle Assembly Pipeline" and the start time to `$GITHUB_STEP_SUMMARY`.

**Expect:**
- **Result:** all 12 jobs green.
- **Summary cards:** below the graph there are now two. `start summary` is first, with the header and the start time. `quality_report summary` comes next, with the table and the test details.
- **What to point out:** every job that writes to `$GITHUB_STEP_SUMMARY` gets its own card, all on one page. The last job sums up the whole run.

**Exercise 2 is finished** after this push, so you can compare `main` with `Solutions\exercise_2`.

The closing questions from the sheet:
1. What does `container:` change, and what not?
2. A notification job fails: deploy anyway? Which flag?
3. Why does `quality_report` need `if: always()`?
4. Where do the **Test details** rows come from?
5. Crash dump: `failure()` or `always()`?
