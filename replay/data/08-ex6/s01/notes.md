**Expect:**
- **Result:** a green `Vehicle Assembly` run with 12 jobs.
- **Variable:** `start` still writes `App Version: 1.0.0` or `2.0.0` into its card. `vars.APP_VERSION` is a repo-wide variable, so it shows on every branch's runs, whatever value you left it at.
- **What to point out:** this exercise is about passing values around inside a run: from one step to the next, then from one job to the next. Step 1 starts with the step-to-step case.
