**What changed:**
- **Publish:** `build_car` gets an `outputs:` block, `car_tag: ${{ steps.tag_step.outputs.car_tag }}`, which maps the step's output to a job-level output.
- **Read:** `test_car`, which already has `needs: build_car`, gets a last step, `Print car tag from build job`. It prints `${{ needs.build_car.outputs.car_tag }}`.

**Expect:**
- **Result:** a green run with 12 jobs.
- **Two logs:**
  - `build_car`, step `Print build tag`: `Car build tag: car-build-N`.
  - `test_car`, step `Print car tag from build job`: `Testing build: car-build-N`, with the same tag.
- **What to point out:** two lines carry a value between jobs. One publishes it under `outputs:` and the other reads it through `needs.<job>.outputs.<name>`. A job output is a short text value. Files travel as artifacts.
