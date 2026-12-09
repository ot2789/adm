**What changed:** new job `rollback` at the end of `assembly.yml`, `if: failure()`. It downloads all journals, and for each vehicle whose journal says `deployed` restores the state file and moves `prod-<vehicle>` back to the commit saved in the journal.
**Expect:** note `state/car.json`'s `version` and the latest commit message of each `prod-*` branch. After the automatic run (green, `rollback` grey), Run workflow with `truck`.
- **Result:** `deploy_truck / deploy` red, `promote` skipped, `rollback` red with `Update is not a fast forward (HTTP 422)`.
- **Half done:** `state/car.json` is restored (`"status": "rolled_back"`) but `prod-car` has not moved.
- **What to point out:** moving a branch backwards is not a fast-forward and GitHub refuses it by default. A rollback that stops halfway is as dangerous as the failed deploy. Do not repair it by hand.
