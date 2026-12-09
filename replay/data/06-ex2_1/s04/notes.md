**What changed:** a fourth step writes one line with `>>` (add), then another with `>` (overwrite).

**Expect:**
- **Result:** green.
- **The card:** "this line is written first" is gone. "and this single-caret line replaced it" is there. The lines from the earlier steps are still there.
- **What to point out:** `>` empties only the file of its own step, and it can't touch what other steps wrote. Use `>>` in a summary so you don't wipe your own earlier lines.
