**What changed:** `build_car` gets two steps between `Create invoice` and `Upload car artifact`.
- **Step one:** `Generate build tag` has `id: tag_step`. It writes `car_tag=car-build-<run number>` to `$GITHUB_OUTPUT`.
- **Step two:** `Print build tag` reads it back as `steps.tag_step.outputs.car_tag`.

**Expect:**
- **Result:** a green run with 12 jobs.
- **The log:** open `build_car`, step `Print build tag`. It prints `Car build tag: car-build-N`, where N is the run number from the Actions list (`#N`).
- **What to point out:** a step passes a value to later steps through `$GITHUB_OUTPUT`. The `id:` is the handle you use to read it, as `steps.<id>.outputs.<name>`.
