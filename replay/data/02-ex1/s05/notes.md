**Expect:**
- **Result:** `test_truck` goes red. Its log says "Artifact not found for name: truck-files".
- **Why:** the build now takes 25 seconds longer, and without `needs:` the test looks for the file before the build has made it.
- **Run status:** red. `build_truck` itself is still green.
- **What to point out:** this is the failure that `needs:` prevents.
