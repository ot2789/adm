**What changed:** the `Write quality report summary` step in `quality_report` gets a header line with the run number and `github.actor`, a fourth column `Build Tag`, and the Car row reads `${{ needs.build_car.outputs.car_tag }}`. The other rows show `-`.

**Expect:**
- **Result:** a green run, with no error.
- **The card:** below the graph, `quality_report summary` (click **Load summary** if you only see a link). It shows `Run: #N | Actor: <your username>`.
- **The Build Tag cell in the Car row is empty.** That's expected.
- **Why:** `quality_report` has no `build_car` in its `needs:`, so the `needs` context has nothing for it, as you just reasoned.
- **What to point out:** a missing value gives a blank cell, not an error, so this kind of bug is quiet. Check the `needs:` list first.
