The exercise now uses your octodex image, with the Wikimedia one as an alternative. Exercise 5's Step 0 is restarted.

**Exercise 2.1 (exercise folder, not your branch)**
- The image line now points to `https://octodex.github.com/images/securitocat.png`.
- The Wikimedia PNG is named in the expected-result text as an alternative image to try.
- "everything renders except the external image (a broken icon)" now says the external image renders too.
- This is changed in `TASK_2_1.md`, `TASKLET_2_1.md`, `listings/step_7.yml`, the `.docx` and `Solutions\exercise_2_1`.
- The older `ENG\For Trainer\Labs` set is untouched.

**ex5 Step 0, restarted:** `ex5 step 0: starter assembly.yml (restart)`. The file is the same, and only the commit hash changed.

**Expect:**
- **Result:** a green `Vehicle Assembly` run with 12 jobs.
- **What to point out:** this workflow has no secrets and no variables yet, only the `start` job's summary header. Step 1 adds the secret `DEPLOY_TOKEN`.

**Before Step 1, create nothing yet.** Step 1 starts by creating the secret `DEPLOY_TOKEN` in Settings. I'll tell you the exact value and place when we get there.
