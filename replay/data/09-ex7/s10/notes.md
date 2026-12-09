**What's in the file:**
- **`on: workflow_call:`** makes it something other workflows can call.
- **Input:** `vehicle_name` (`type: string`, `required: true`).
- **Secret:** `DEPLOY_TOKEN` (`required: true`).
- **One job, `deploy`:** checkout, download the vehicle's artifact, authenticate with the composite action, then deploy. It writes `${{ inputs.vehicle_name }}` wherever the old jobs had a vehicle name.

**Expect:**
- **Result:** a green run of the main pipeline. The push changes a workflow file, so a run starts.
- **Nothing calls the new file yet,** so the main run looks the same as before.
- **Sidebar:** `Deploy Vehicle` appears in the Actions sidebar with 0 runs. It never runs by itself, only when another workflow calls it.
- **What to point out:** `workflow_call` is what makes a workflow reusable. Inputs and secrets are the contract between the caller and the called workflow.
