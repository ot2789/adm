**What changed:** `start` gets a step, `Dump github context`. It converts the whole `github` context to text with `toJSON(github)`, hands it to the shell through `env`, and prints it.

**Expect:**
- **Result:** a green run.
- **The log:** open job `start`, step `Dump github context`.
  - `event_name` is `push`.
  - `ref` is `refs/heads/ex6`.
  - `actor` is your username.
  - The whole webhook payload sits under `event`.
- **What to point out:** the value goes through `env` and not straight into the shell command. That's safer, because the JSON never gets pasted into the script text.

**Exercise 6 is finished** (7 commits). The closing questions are:
1. Why does `export FOO=hello` not reach the next step?
2. Which two lines carry a value from `build_car` to `test_car`?
3. An expression prints nothing and there is no error: what do you check?
4. Artifact or output: a 40 MB report, a git SHA, an image digest?

The optional "build passport" creative task is not in these commits. Tell me if you want it.
