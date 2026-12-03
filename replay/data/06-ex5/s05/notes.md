**What changed:**
- **Workflow level:** a top-level `env: ASSEMBLY_PLANT: "Factory A"`, between `concurrency:` and `jobs:`.
- **Job level:** `build_car` gets its own `env: ASSEMBLY_PLANT: "Factory B"` under `runs-on`.
- **Print steps:** a `Print assembly plant` step is added to `start`, `build_car`, `build_motorbike` and `build_truck`.

**Expect:**
- **Result:** a green run.
- **The logs:** open `Print assembly plant` in each of the four jobs.
  - `start`, `build_motorbike` and `build_truck` print `Assembling at: Factory A`.
  - `build_car` prints `Assembling at: Factory B`.
- **What to point out:** the closer scope wins, so the job-level `env` overrides the workflow-level one.
- **Spare time (optional):** a step-level `env:` beats both. I'll commit it if you want it.
