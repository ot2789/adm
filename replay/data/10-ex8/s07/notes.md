**What changed:** `workflow_dispatch:` gets an input, `fail_vehicle`, a dropdown (`type: choice`) with the options `none`, `car`, `motorbike` and `truck`. The default is `none`.

**Expect:**
- **Result:** a green run.
- **Nothing uses the input yet.** The logs look the same as before.
- **The form:** Actions → **Test Pipeline** → **Run workflow** → branch `main` shows the new dropdown, "Which vehicle should fail its health check".
- **What to point out:** this input is the switch for a controlled failure. It lets you break one vehicle on purpose in a later part, so the failure path can be demoed on demand.
