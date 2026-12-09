**Before you push:** the starter's deploy jobs use `secrets.DEPLOY_TOKEN`, and Part 3 counts its characters. The secret should be exactly `my-secret-token-123` (19 characters). You created it in Exercise 5, so check it's still that value. If you changed it, Settings → Secrets and variables → Actions → pencil icon next to `DEPLOY_TOKEN` → paste that value → **Update secret**.

**Expect:**
- **Result:** a green `Vehicle Assembly` run with 12 jobs: `start`, three builds, three tests, `test_all`, `quality_report` and three deploys.
- **Deploy logs:** `Authenticating with token: ***` and `Token length: 19`.
- **What to point out:** the three deploy jobs repeat the same `Authenticate deployment` step, and later the three deploys repeat the same job. The exercise removes that repetition with a composite action and a reusable workflow.

Exercise 7 has 9 commits in total: Step 0, Part 1 (and its branch test), Part 2 (and its experiment and undo), Part 3a, 3b and 3c, and Part 4a and 4b. It also uses a `feature/ex7` branch, because Git can't create `ex7/...` while `main` exists.
