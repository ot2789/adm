**Expect:**
- **Graph:** `test_truck` moves to the third column with an arrow coming from `build_truck`, and it's green.
- **Deploy:** `deploy_truck` is green too.
- **Run status:** green overall, but `quality_report` is still grey. That is Bug 3, which Step 6 fixes.
- **Before you push:** you could point at the previous run's graph, where `test_truck` sat beside `start` with no arrow coming in. That graph shape was the clue.
- **What to point out:** a job with no incoming arrow has no `needs:`, so it starts immediately and looks for an artifact that doesn't exist yet.
