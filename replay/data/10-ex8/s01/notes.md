**Before you push, check these three in GitHub:**
- **The repo is public.** The health checks in Part 3 need it, or they end in a 404.
- **Secret `DEPLOY_TOKEN`** is `super-secret-token` (Settings → Secrets and variables → Actions → pencil icon → **Update secret**). In Exercise 7 it was `my-secret-token-123`.
- **Variable `APP_VERSION`** exists (`1.0.0` or `2.0.0`, either works).

**Expect:**
- **Result:** a green `Vehicle Assembly` run.
- **Boxes:** `deploy_car / deploy`, `deploy_motorbike / deploy` and `deploy_truck / deploy`.
- **The card:** `start summary` shows `App Version: <your value>`.
- **What to point out:** this is the Exercise 7 pipeline already finished: the composite action and the reusable workflow. Exercise 8 adds real deployment tracking on top.
