**Expect:**
- **Result:** a green run.
- **The card:** in `quality_report summary`, the Car row's Build Tag cell now shows `car-build-N`.
- **Graph:** `quality_report` gets an extra arrow from `build_car`.
- **What to point out:** the `needs` context holds only the jobs listed in `needs:`. Adding the job both fills the cell and makes the report wait for that job.
