**Do this in GitHub first (2a):** Settings → Secrets and variables → Actions → **Variables** tab → **New repository variable**. Set the name to `APP_VERSION` and the value to `1.0.0`, then **Add variable**. You should see `APP_VERSION` in the list with `1.0.0` readable. Unlike a secret, a variable is shown.

**What changed (2b):** `start` gets a last step, `Write version to summary`, that writes `${{ vars.APP_VERSION }}` into the run summary.

**Expect:**
- **Result:** a green run.
- **The card:** `start summary` shows `App Version: 1.0.0`, unmasked.
- **What to point out:** secrets use `secrets.X` and are masked, and variables use `vars.X` and are shown in clear. Variables are for non-sensitive config, such as a version or a region.

**Then 2c, the point of the exercise:** wait for this run to finish so a new run doesn't cancel it. Then change the variable: Settings → Variables → pencil icon next to `APP_VERSION` → value `2.0.0` → **Update variable**. Start the workflow with no commit: Actions → **Test Pipeline** → **Run workflow** → branch `main` → **Run workflow**. In the new run, the `start summary` card shows `App Version: 2.0.0`. The workflow file never changed, only the variable did.
