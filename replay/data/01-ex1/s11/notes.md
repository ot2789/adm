**What changed:** a new `start` job that prints "Starting assembly of the vehicles". Each of the three builds gets `needs: start`.

**Expect:**
- **Graph:** `start` on the far left, with the three builds waiting behind it. Eight green jobs in total.
- **What to point out:** `start` is written at the bottom of the file but runs first. Order comes from `needs:`, not from the position in the file.
