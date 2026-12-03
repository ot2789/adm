**What changed:** `quality_report` gets a last step, `Print run metadata`, that prints `github.workflow`, `github.run_number`, `github.actor`, `github.ref_name` and `github.event_name`.

**Expect:**
- **Result:** a green run.
- **The log:** open `quality_report`, step `Print run metadata`.
  - Workflow: `Vehicle Assembly`
  - Run number: the run number
  - Triggered by: your GitHub username
  - Branch: `main`
  - Event: `push`
- **What to point out:** the `github` context holds everything GitHub knows about the run, with no setup needed. It's read-only, safe to print and useful for debugging.

**Exercise 5 is finished.** The closing questions are:
1. Why did the length print but not the token?
2. A value everybody uses and that is nothing to hide (a region name): secret or variable?
3. Which value did `build_car` print, `Factory A` or `Factory B`, and which level wins?
