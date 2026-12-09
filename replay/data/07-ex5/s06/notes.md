**Expect:**
- **Result:** a green run.
- **The logs:**
  - `build_motorbike` prints `Assembling at: Station 7`.
  - `start` and `build_truck` still print `Factory A`.
  - `build_car` still prints `Factory B`.
- **What to point out:** the three levels, from broadest to narrowest, are workflow, job and step. The narrowest scope that sets the variable wins.
