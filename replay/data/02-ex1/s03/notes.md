**Expect:**
- **Graph:** six green jobs, with a new arrow `build_truck` → `test_truck`.
- **The new job:** open `test_truck` and read the `Test truck` log. It prints "Truck tests passed!".
- **What to point out:** `needs: build_truck` makes the test wait for the build. The test downloads `truck-files` and checks it.
