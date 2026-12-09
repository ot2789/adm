**What changed:** `Open the deployment journal` also reads `state/_index.json` and keeps its `sha`; a new step `Add this vehicle to the shared index` writes it back with that `sha`.
**Expect:** run `none` (until it happens, it is a race).
- **Result:** one or two jobs red with `state/_index.json does not match ... (HTTP 409)`.
- On `deploy-state` the index lists only the vehicles that won the race.
- **What to point out:** the `sha` is GitHub's optimistic lock. The failed vehicle's deploy is done, but the shared record misses it: a lost update.
