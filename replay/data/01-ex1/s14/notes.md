**ex1 Step 8** has no file change, so there's no commit. Just look at the last run, the Step 7 one: all 11 jobs green in the full graph. That graph is the whole exercise in one picture.

**ex1 Step 9:** `ex1 step 9: break deploy_car on purpose with exit 1`

**What changed:** `exit 1` as the first command of `Deploy car`.

**Expect:**
- **Result:** `deploy_car` goes red and the run is red. The other jobs stay green.
- **Artifacts:** a new `car-files-failure` appears. The motorbike and truck deploys have no failure artifact.
- **What to point out:** `if: failure()` fired in the car job only, and it saved the evidence.
