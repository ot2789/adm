**What changed:** `start` gets a step, `Dump github context`, that prints the whole `github` context as JSON with `toJSON(github)`.

**Expect:**
- **Result:** `test_truck` is still red, same as before.
- **Debug lines:** its log is now full of `##[debug]` lines, because the `ACTIONS_STEP_DEBUG` secret is set.
- **The dump:** open job `start` and the step `Dump github context`. Look for `ref` = `refs/heads/ex4`, `ref_name` = `main` and `event_name` = `push`.
- **What to point out:** this is how you see what GitHub knows about the run, which helps when an `if:` or an expression doesn't behave as expected.
