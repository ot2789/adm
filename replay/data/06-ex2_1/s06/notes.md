**What changed:** a third job, `fails_after_writing`. Its step writes a line to the summary and then runs `exit 1`.

**Expect:**
- **Result:** `fails_after_writing` is red and the run is red. The other two jobs stay green.
- **The card:** there is still a card, `fails_after_writing summary`, with "Written just before the step failed".
- **What to point out:** a failed step doesn't lose what it already wrote. The summary is uploaded even when the job fails, so it's good for diagnostics. If a job's report is missing while the job is green, check whether anything wrote to the summary at all.
