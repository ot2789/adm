**What changed:** step one now also prints the path of its summary file. A new second step prints its own path, tries to `cat` the file, and prints its size.

**Expect:**
- **Result:** green. Open job `experiment` and expand both steps.
- **Two different paths:** `PATH IN STEP ONE` and `PATH IN STEP TWO` end in different UUIDs.
- **Empty file:** step two shows `--- size in bytes: 0 ---`, so it can't read what step one wrote.
- **What to point out:** each step gets its own empty summary file. GitHub reads them all after the steps finish and glues them together.
