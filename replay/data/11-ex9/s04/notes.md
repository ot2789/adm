**What changed:** three additions to `deploy-vehicle.yml`:
- **`Open the deployment journal`:** reads the vehicle's current version from `deploy-state` and the commit its `prod-` branch points at, writes both into `journal-<vehicle>.json` with status `in_progress`.
- **`Record the deployment in the state branch`:** after `Deploy vehicle`, writes the new version to `state/<vehicle>.json` and sets the journal to `deployed`.
- **`Upload the deployment journal`:** last step, `if: always()`.

**Expect:** wait for the automatic run, then Run workflow with `none`.
- **Result:** green, with artifacts `journal-car`, `journal-motorbike`, `journal-truck`.
- **`deploy-state` commits:** each finished run adds up to three commits such as `deploy: car v0 -> v4 (run #4)`.
- **A red job with HTTP 409** (`is at ... but expected ...`): three jobs write the same branch at the same moment. Re-run failed jobs. Do not fix it yet, it is Part 2.
- **What to point out:** the journal is written before the deploy, so there is a record of what was about to happen even when the deploy fails. The state lives in the repo, outside the run.
