**Expect:**
- **Result:** `test_all` goes red. The other jobs stay green.
- **The log:** in `Verify all vehicles`, the `test ! -f build/invoice_car.txt` line fails.
- **What to point out:** the guard job caught the leak. Without `test_all`, the run would have been green.
