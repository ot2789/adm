**What changed:** each of the three deploy jobs gets one more line under `with:`, `fail_vehicle: ${{ inputs.fail_vehicle }}`. It passes the input on to `deploy-vehicle.yml`.

**Expect:**
- **Result:** a red run with **0 jobs**, named after the file path. This is intended.
- **Why:** `deploy-vehicle.yml` doesn't accept `fail_vehicle` yet.
- **The check:** click the run and read the annotation: `Invalid input, fail_vehicle is not defined in the referenced workflow`. Any other message means a wrong paste.
- **What to point out:** the reusable workflow's `workflow_call.inputs` is a strict contract. The caller can't pass something the called workflow hasn't declared, and GitHub rejects the whole run before any job starts.
