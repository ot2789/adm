**What changed:** each of the three deploy jobs gets a new first step, `Checkout repository`, which runs `actions/checkout@v4`.

**Expect:**
- **Result:** a green run.
- **The log:** open `deploy_car`. The first step is `Checkout repository`.
- **What to point out:** a local action is a file in your repo, and a fresh runner has no files. The job must check out the repo before it can find `./.github/actions/...`. Without the checkout, Part 3c would fail with "Can't find action.yml".
