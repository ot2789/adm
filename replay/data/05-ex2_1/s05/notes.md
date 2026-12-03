**What changed:** a second job, `other_job`, with one step that writes "This came from other_job" to the summary.

**Expect:**
- **Graph:** two jobs, `experiment` and `other_job`, side by side with no arrow between them. Both green.
- **Cards:** two cards below the graph, `experiment summary` and `other_job summary`.
- **What to point out:** each job gets its own card. The jobs can't share one table, and that is the question the sheet asks at the end: when you want one table from several jobs, a last job has to collect the pieces. `quality_report` in Exercise 2 did exactly that.
