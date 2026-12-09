**What changed:** a new `README.md`.
**Expect:** no run. Wait 30 seconds and look at the Actions tab.
- **What to point out:** the push trigger has `paths: robots/**, .github/**`, and `README.md` matches neither. `workflow_dispatch` ignores the path filter.
- **Part C (manual runs, no commit):** run 1 staging / dry run / none (all `skipped`, 16 characters); run 2 production, unticked (all `deployed`, 33 characters); run 3 production with `welder` (welder `failed`, `welder-diagnostics`, red run). Let each finish: a new run on the same branch cancels the one in progress.
