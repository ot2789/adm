**What changed:** a fourth job, `too_big`. It appends 22,000 padding lines (about 1.1 MB) to the summary and prints the byte count.

**Expect:**
- **Result:** `too_big` is green. Its log ends with `BYTES WRITTEN: ...`, around 1.1 million.
- **No card:** there is no `too_big` card at all, not even a cut-off one.
- **The reason:** under **Annotations** on the run page, an error says the summary is too large and was not uploaded. The limit is 1 MiB per step.
- **Other cards:** the other jobs' cards are still there. `fails_after_writing` is still red, as in Step 5, so the run stays red.
- **What to point out:** the job is green, but the report is silently missing. If a green job has no card, check **Annotations** and the size before anything else. A big diagnostic dump belongs in an artifact, not the summary.
