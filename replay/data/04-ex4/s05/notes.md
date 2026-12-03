**Expect:**
- **Result:** everything is green, and `quality_report` runs.
- **The report:** below the graph there is a Quality Report table (click **Load summary** if you only see a link).
- **Why it was grey:** a job's result is `success`, `failure`, `skipped` or `cancelled`, never `passed`. So the condition was never true and the job was skipped, with no error.
- **What to point out:** grey (skipped) jobs are worse than red ones. Red tells you something broke, but grey can go unnoticed.

**Step 7 is cleanup with no commit:** delete the `ACTIONS_STEP_DEBUG` secret in Settings → Secrets and variables → Actions (the bin icon, then confirm with your 2FA code). Do it now, so the debug lines don't clutter the other exercises.

The closing questions are:
1. Which tool found each bug?
2. Why is grey worse than red?
