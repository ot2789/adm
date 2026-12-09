**What changed:** each deploy job gets a last step, `Upload failure artifact`, with `if: failure()`. It saves `<vehicle>-files-failure` with `retention-days: 3`.

**Expect:**
- **Result:** a green run with all 11 jobs.
- **Artifacts:** only the three `*-files` artifacts and no `*-failure` one, because nothing failed.
- **The skipped step:** in `deploy_car`, the new step shows as skipped.
- **What to point out:** `if: failure()` makes a step run only when an earlier step in the same job failed. The next step triggers it on purpose.

**Then, no commit (Step 8):** look at the last run after the next push. What to point out: `if: failure()` fired in the car job only, and it saved the evidence.
