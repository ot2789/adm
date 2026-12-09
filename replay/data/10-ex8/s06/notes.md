**What changed:** three new steps in `deploy-vehicle.yml`, each posting a status to `deployments/<id>/statuses`.
- **`Mark deployment in progress`:** right after `Create deployment`. State `in_progress`.
- **`Mark deployment successful`:** at the very end, with `if: success()`. State `success`, plus the `environment_url`.
- **`Mark deployment failed`:** at the very end, with `if: failure()`. State `failure`.

**Expect:**
- **Result:** a green run.
- **The logs:** in each deploy job you see `in_progress` printed by the first step and `success` printed by the last.
- **The sidebar:** on the repo's main page, right sidebar, **Deployments** lists `production-car`, `production-motorbike` and `production-truck`. Open one and you see its history with an **Active** badge and a link back to this run. The "View deployment" link points to `https://example.invalid/<vehicle>`.
- **What to point out:** a deployment has a lifecycle, `pending` to `in_progress` to `success` or `failure`. The `if: success()` and `if: failure()` pair means exactly one final status is posted. The deployment stays after the run is gone.
