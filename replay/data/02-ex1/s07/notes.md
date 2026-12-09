**What changed:** each build writes an invoice file (`invoice_car.txt` and so on). The upload step changes from `path: build/` to a list of the two files it should send.

**Expect:**
- **Result:** a green run with six jobs.
- **The check:** download `car-files` from Artifacts and unzip it. It holds only `car.txt` and `spare_parts_car.txt`, with no invoice.
- **What to point out:** the invoice exists on the build machine, but it never leaves the job. Only what `path:` lists is uploaded.
