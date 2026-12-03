**What changed:** a third step, `Step two also writes`, appends the line "written by step two" to its own `$GITHUB_STEP_SUMMARY`.

**Expect:**
- **Result:** green.
- **The card:** below the graph, `experiment summary` shows both lines: "Hello from step one" and "written by step two", in step order.
- **What to point out:** each step wrote to its own file, and GitHub glued the files together in step order. That answers the question from Step 1: the steps share one card even though they never share a file.
