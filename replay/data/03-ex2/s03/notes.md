**What changed:**
- Each test job now records `pass`/`fail` rows in a results file. It uploads the file as `test-results-<vehicle>` with `if: always()`.
- A new last job, `quality_report`, has `needs:` on every build, test and deploy job. It also has `if: always()` and `continue-on-error: true`.
- It downloads the rows with `pattern: test-results-*` and writes a table into `$GITHUB_STEP_SUMMARY`.

**Expect:**
- **Graph:** `quality_report` is the last job. Twelve green jobs.
- **Artifacts:** three new ones, `test-results-car`, `test-results-motorbike` and `test-results-truck`, next to the three `*-files`.
- **The summary card:** below the graph, `quality_report summary` (click **Load summary** if you only see a link). It has a table with `success` in every cell, the line "All vehicles together (test_all): success", and **Test details** with nine rows, all `pass`.
