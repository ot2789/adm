**Expect:**
- **Result:** `quality_report` is red, with "exit code 1".
- **The run itself is green**, with a green tick in the Actions list, and the deploys are green.
- **Why:** `continue-on-error: true` on `quality_report` means that if this job fails, the run does not turn red.
- **What to point out:** a failing report shouldn't block a release, but the failure is still visible on the red job box.
