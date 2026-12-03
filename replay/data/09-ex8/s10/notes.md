**What to expect:**
1. **The push-triggered run** uses the default `fail_vehicle=none`, so it should be all green. In the logs of any `deploy_x / deploy` job, open the Deploy step. You'll see a line like `Health endpoint for car: https://raw.githubusercontent.com/ot2789/adm/main/.github/workflows/assembly.yml` and then `car is healthy`.
2. **Then run it manually.** Go to Actions, pick the assembly workflow, and click Run workflow. Set the branch to `main` and `fail_vehicle` to `truck`.
   - `deploy_car` and `deploy_motorbike` stay green.
   - `deploy_truck` goes red after about 15 seconds, because it does three attempts with a 5-second sleep between them.

**What to point out:**
- The health check is a plain `curl --fail` on a raw GitHub URL. For the failing vehicle, the code points the URL at `assembly-truck-broken.yml`, which doesn't exist. The 404 makes `curl` fail, so the job fails.
- Open the red truck job. You'll see three collapsible "Health check attempt N of 3" groups (`::group::`), a yellow warning annotation for each failed attempt, and a final red `Deployment unhealthy` error annotation.
- A real endpoint failing would look the same. This is just a safe way to trigger it on demand.
- The other two vehicles don't depend on the truck, so they finish normally. Only the `deploy_truck` job fails.
- The status the earlier steps post to the Deployments API will end as `failure` for the truck.
