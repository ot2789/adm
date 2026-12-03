**What changed:** one line in `build_car`, `container: ubuntu:22.04`, right under `runs-on: ubuntu-latest`.

**Expect:**
- **Result:** a green run with 11 jobs.
- **The check:** open `build_car`. The log now has extra steps, `Initialize containers` at the start and `Stop containers` at the end.
- **What to point out:** the job still runs on an `ubuntu-latest` runner, but its steps run inside the container. `container:` changes where the commands run, not which machine hosts the job.
