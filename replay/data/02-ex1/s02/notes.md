**Check on GitHub** (Actions tab, newest run on `main`):
- **The graph:** three build boxes (`build_car`, `build_motorbike`, `build_truck`) start at the same time, with no arrows between them. `test_car` and `test_motorbike` wait behind their own builds.
- **No test for the truck yet:** `build_truck` has no `test_` job after it, because Step 2 adds it.
- **The new job:** open `build_truck` and read the `Assemble truck` log. It prints the parts and "Truck Assembly Completed!".
- **Artifacts:** `truck-files` appears at the bottom, alongside `car-files` and `motorbike-files`.
- **Result:** the whole run is green with five jobs.

**What to point out:** the new job has no `needs:`, which is why it starts immediately with the others. The order of jobs in the file means nothing.
