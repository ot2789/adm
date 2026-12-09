**Where to see the repo default:** Settings → Actions → General → scroll to **Workflow permissions**. It shows which of the two options is selected.

**ex8 Part 1a, deploy-vehicle.yml:** `ex8 part 1a: permissions in deploy-vehicle.yml`

**What changed:** the same `permissions:` block (`contents: read`, `deployments: write`) goes into `deploy-vehicle.yml`, between `on:` and `jobs:`.

**Expect:**
- **Result:** a green run.
- **What to point out:** the caller grants the permissions and the called workflow declares what it uses. A called workflow can only narrow what its caller granted, never widen it.
