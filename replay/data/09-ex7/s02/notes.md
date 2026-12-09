**What changed:** each of the three deploy jobs gets `if: github.ref_name == 'ex7'`, under `needs:`. In the exercise this is `'main'`. I use your branch name, as agreed, so the check is true here.

**Expect:**
- **Result:** a green run.
- **Deploys:** all three ran, because you're on `main`.
- **What to point out:** `if:` on a job skips the whole job when the expression is false. A skipped job is grey, not failed.
