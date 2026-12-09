**What changed:** `workflow_call.inputs` in `deploy-vehicle.yml` gets a second input, `fail_vehicle`. It is `type: string`, `required: false` and `default: none`. It goes right above `secrets:`.

**Expect:**
- **Result:** a green run again, with all the jobs back (`deploy_x / deploy`).
- **What to point out:** this closes the loop. The dropdown in `assembly.yml` (3a), the `with:` line that passes it down (3b), and the declaration here (3c) are three links of one chain. Any missing link makes GitHub reject the run before it starts.
