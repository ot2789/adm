**Expect:**
- **Result:** `test_truck` is still red, but the message has changed. It now says `Artifact not found for name: truck-files`.
- **Why:** the name is correct now, but the artifact doesn't exist yet when the test looks for it. That is Bug 2, which Step 5 fixes.
- **What to point out:** the artifact names in `upload-artifact` and `download-artifact` are two separate strings, and nothing checks that they match. Fixing one bug often shows the next one.
