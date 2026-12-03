**What changed:** each deploy job gets a last step, `Deployment complete`, with `if: always()`. `deploy_car` also gets `exit 1` as the first command of `Deploy car`, so it fails on purpose.

**Expect:**
- **Result:** `deploy_car` is red and the run is red. The motorbike and truck deploys are green.
- **The key check:** open `deploy_car`. `Deploy car` is red, but `Deployment complete` still ran and printed "Deployment attempt complete for car".
- **The report card:** `quality_report` still ran, and its table shows `Car | success | success | failure`.
- **What to point out:** `always()` runs a step even after a failure, which suits cleanup or release-lock steps. `failure()` would run only on failure.
