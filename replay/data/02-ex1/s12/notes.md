**What changed:** three new jobs, `deploy_car`, `deploy_motorbike` and `deploy_truck`. Each has `needs:` on its own test job, downloads its own artifact, and prints "Deploying ... to production".

**Expect:**
- **Graph:** three chains running from `start` through the build and the test to the deploy. Eleven jobs, all green.
- **What to point out:** each deploy waits only for its own vehicle's test. A failed truck test wouldn't stop the car deploy.
