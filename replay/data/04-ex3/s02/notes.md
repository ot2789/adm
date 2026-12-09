**What changed:** `on.push` gets `paths:` with `.github/workflows/**` and `vehicles/**`. The workflow now starts only when a file in one of those folders changes.

**Expect:**
- **Result:** this push does start a run, because the commit changes a file in `.github/workflows/`. It is green.
- **What to point out:** the filter is on which files changed, not on the branch. The next two commits test it.
