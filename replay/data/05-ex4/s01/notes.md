**Expect:**
- **Graph:** `test_truck` is red, and `deploy_truck` and `quality_report` are grey (skipped). Everything else is green.
- **Log:** open `test_truck` and read the error before touching anything: `Artifact not found for name: truck-output`.
- **What to point out:** this file has three hidden bugs, and each is found with a different tool. The first clue is the red job. The grey jobs are not failures of their own, they just never ran.
