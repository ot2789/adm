**What this step does:** creates the branches the exercise has the students make by hand (Parts 0b-0d), and pushes them with main:
- **`deploy-state`:** a branch used as a small database: `state/car.json`, `motorbike.json`, `truck.json` (all at version `v0`) and the shared `state/_index.json`.
- **`prod-car`, `prod-motorbike`, `prod-truck`:** pointer branches, all starting at the same commit.

**Expect:** the Branches page shows `deploy-state` and the three `prod-*`, and no new run (the workflow starts only on pushes to `main`).
- **What to point out:** a branch is the cheapest durable store a pipeline has: versioned, auditable, no extra service.
- The replay resets these branches to v0 every time. Branches `release/v...` that the workflow creates on GitHub are not removed: delete them on the Branches page between replays.
