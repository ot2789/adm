**What's in the file:**
- **`runs: using: composite`** marks it as a composite action, a bundle of steps.
- **`inputs: token`** (`required: true`) is what the caller hands over.
- **One step**, `Authenticate`, with **`shell: bash`**. Every `run:` step in a composite action needs a `shell:`.

**Expect:**
- **Result:** a green run. This push changes only a file under `.github/actions/`, which `main`'s trigger doesn't filter, so a run starts.
- **Nothing calls the action yet,** so the logs look the same as before.
- **What to point out:** this is the same logic as the repeated step, now packaged once. Without `shell: bash`, GitHub rejects it with `Required property is missing: shell`.
