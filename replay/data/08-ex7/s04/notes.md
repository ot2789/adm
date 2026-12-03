**What changed:** a new job, `compatibility_check`, with `needs: start` and `strategy.matrix.os: [ubuntu-latest, windows-latest]`. It has `fail-fast: false` and `runs-on: ${{ matrix.os }}`. One step prints the OS from `matrix.os` and `runner.os`.

**Expect:**
- **Result:** a green run.
- **Two jobs:** two `compatibility_check` boxes, `ubuntu-latest` and `windows-latest`.
- **The logs:** open each, step `Check assembly environment`. You see `Runner OS: Linux` and `Runner OS: Windows`.
- **Time:** the Windows job takes longer to start than the Linux one.
- **What to point out:** one job definition runs once per matrix entry. `matrix.os` picks the runner, and `runner.os` tells you what it actually got.

**The last commit pushed to `feature/ex7` is not affected.** I'll leave it until Part 4's final check.
