**What changed:** `fail-fast` goes from `false` to `true`, and `compatibility_check` gets a step, `Fail on Linux`, with `if: runner.os == 'Linux'` and `exit 1`.

**Expect:**
- **Result:** the `ubuntu-latest` job is red and the `windows-latest` job is cancelled (grey). The run is red.
- **The message:** the run page says: `The strategy configuration was canceled because "compatibility_check.ubuntu-latest" failed`.
- **Why Linux fails first:** the step is Linux-only, and the Linux job finishes in seconds while the Windows runner is still starting.
- **What to point out:** `fail-fast: true` cancels the other matrix jobs when one fails. It saves time, but you lose the other result. `false` lets every combination finish, which is better when you want the full picture.
