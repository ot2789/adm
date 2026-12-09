**What changed:** one line in the rollback step: `{sha: $sha}` becomes `{sha: $sha, force: true}`.
**Expect:** write down the car version and the `prod-*` messages again, then Run `truck`.
- **Result:** `deploy_truck / deploy` red, `promote` skipped, `rollback` green with a red annotation "Rollback executed" (intended) and a report: car and motorbike rolled back, truck left alone.
- **State:** `state/car.json` back at the written-down version; `prod-car` and `prod-motorbike` back on the old commit; `prod-truck` unmoved.
- Open `rollback` -> `Show what the journals say`: `deployed` for car and motorbike, `in_progress` for truck. That is why the rollback reads the journal and not the current state.
- **Part 5, run it twice:** Re-run failed jobs on the same run. `rollback` is green again with the same version, pointers unmoved: safe to run twice.
- **What to point out:** `force: true` only on this one call, not everywhere.
