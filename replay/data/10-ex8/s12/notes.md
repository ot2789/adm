**What the change is:** a new job `monitor` in `assembly.yml` (45 lines).
- It has `needs: [test_car, test_motorbike, test_truck]`, so it starts at the same time as the deploy jobs.
- It polls the Deployments API every 10 seconds, at most 20 times, and prints a table of the three `production-*` deployments. It stops as soon as all three are in a final state.
- `if: always()` makes it run even if a test failed. `continue-on-error: true` and `timeout-minutes: 10` keep it from turning a good run red or hanging.
- It has its own `permissions: deployments: read`, because it only reads.

**What to expect on GitHub:**
1. The push-triggered run is green. In the graph, `monitor` sits next to the three deploy jobs.
2. Open `monitor`, then the "Watch the rollout" step. You'll see collapsible "Poll N" groups, each with a table like:
   ```
   ENVIRONMENT   STATE         DEPLOYMENT
   production-car   in_progress   123456
   production-motorbike  success   123457
   ```
   - The early polls show `not created` or `in_progress`.
   - The last poll shows all three as `success`, followed by "All three deployments reached a final state after N polls".
3. Optional: run it manually with `fail_vehicle=truck` and watch `production-truck` end as `failure`. The monitor itself still finishes green.

**What to point out:**
- The monitor only works because the Deployment records and statuses from Part 2 exist. Part 2 writes the data and 4c reads it.
- Run #N matching: each deployment's description ends with `run #N`, so the monitor ignores deployments from other runs on the same commit.
- `continue-on-error: true` means a broken monitor is a warning, not a failed pipeline.
