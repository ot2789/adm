**What changed:** a top-level `permissions:` block, `contents: read` and `deployments: write`. It sits between `on:` and `concurrency:`.

**Expect:**
- **Result:** a green run.
- **What to point out:** the caller workflow grants the permission. A called workflow can only narrow what its caller grants, never widen it. The next commit adds the same block to `deploy-vehicle.yml`, which declares what it uses.
