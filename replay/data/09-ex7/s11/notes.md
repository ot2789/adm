**What changed:** each deploy job loses its `steps:` (96 lines deleted, 15 added) and becomes a call. `uses: ./.github/workflows/deploy-vehicle.yml` names the file, `with: vehicle_name: car` hands over the vehicle, and `secrets: DEPLOY_TOKEN: ${{ secrets.DEPLOY_TOKEN }}` hands over the token. `needs:` and `if:` stay on the caller job.

**Expect:**
- **Result:** a green run.
- **Graph:** the boxes are named **`deploy_car / deploy`**, **`deploy_motorbike / deploy`** and **`deploy_truck / deploy`**. The `/` shows the caller job and the job inside the called workflow. This is where you see it working.
- **The token:** still masked. A deploy log shows `Authenticating with token: ***`.
- **What to point out:** a reusable workflow replaces a whole **job**. Three copies became three short calls, and the steps exist once in `deploy-vehicle.yml`. The caller must pass the inputs and secrets explicitly.
