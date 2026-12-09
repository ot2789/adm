**What the change is:** two lines in the `deploy` job of `deploy-vehicle.yml`:
```yaml
environment:
  name: preview-${{ inputs.vehicle_name }}
```

**What to expect on GitHub:**
1. The run is green, and each deploy job now shows an environment label. The graph shows `deploy_car`, `deploy_motorbike` and `deploy_truck` each linked to its own `preview-<vehicle>` environment.
2. Go to **Settings → Environments**. Three new environments appear: `preview-car`, `preview-motorbike` and `preview-truck`. GitHub creates them automatically the first time a job references them.
3. On the repo's front page, the **Deployments** section in the sidebar lists the three preview deployments.

**What to point out:**
- You never created these environments. Referencing a name in `environment:` creates it on the fly, and the name can be an expression, so one reusable workflow produces one environment per vehicle.
- Environments are where you attach protection rules: required reviewers, wait timers, and branch restrictions. They are also where environment-scoped secrets and variables live. Adding required reviewers to `preview-truck` would pause only the truck deploy for approval.
- These preview environments are separate from the `production-*` deployments created by the API calls in Part 2. The `monitor` job and the report still track the `production-*` ones, so nothing breaks.
- If a run now seems to wait forever, that would mean an environment has a protection rule. A fresh environment has none.
