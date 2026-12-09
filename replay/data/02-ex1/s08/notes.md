**Expect:**
- **Graph:** a new job `test_all` with three arrows coming in, one from each build. All green, seven jobs in total.
- **The log:** open `test_all` and the `Verify all vehicles` step. It prints "All vehicles present, no invoices leaked!".
- **What to point out:** `needs: [a, b, c]` waits for all three jobs. `merge-multiple: true` puts all the artifacts into one folder, and `test ! -f` proves no invoice is in it.
