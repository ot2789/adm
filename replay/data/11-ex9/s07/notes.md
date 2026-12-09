**What changed:**
- **`deploy-vehicle.yml`:** step `Move the production pointer`: once the state is recorded, branch `prod-<vehicle>` moves to the state commit.
- **`assembly.yml`:** new job `promote` (`if: success()`): creates branch `release/v<run number>` on this commit, the known good state.

**Expect:** let the automatic run finish, then Run `none`.
- **Branches page:** `prod-car`, `prod-motorbike`, `prod-truck` (latest commit message starts with `deploy:`) and two `release/v...` branches, one per run.
- **A blue notice** "Release created" on the manual run.
- **What to point out:** `prod-*` is the pointer to what is live. A failed deploy never moves it and never produces a release.
