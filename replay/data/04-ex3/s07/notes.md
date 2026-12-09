**What changed:** a top-level `concurrency:` block with `group: ${{ github.ref }}` and `cancel-in-progress: true`.

**Expect:**
- **Result:** a green run.
- **What it means:** runs for the same branch share one group. When a new run starts, it cancels the older one that is still running.
- **What to point out:** `group:` is not a constant. `github.ref` gives each branch its own group, so `main` runs never cancel `main` or `main` runs.

Wait for the run to finish green. Then tell me **n**, and I'll make two quick commits, `vehicles/a.txt` and `vehicles/b.txt`. You'll push them a few seconds apart to see the first run get cancelled.
