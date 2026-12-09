**Expect:**
- **Graph:** `test_truck` no longer has an arrow from `build_truck`. Both start at the same time.
- **Result:** usually still green, because the build is fast. It's a race, so red is possible.
- **What to point out:** without `needs:`, nothing makes the test wait for the build.
