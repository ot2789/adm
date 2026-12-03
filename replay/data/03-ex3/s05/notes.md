**What changed:** `workflow_dispatch:` gets two `inputs:`. `environment` is a dropdown (`type: choice`, options `staging` and `production`, default `staging`). `vehicle` is a text box (`type: string`, default `all`).

**Expect:**
- **Push run:** this push starts a green run, because the workflow file changed.
- **The form:** open Actions, click the workflow for `assembly.yml` in the left sidebar, then the **Run workflow** button, and choose branch `main`. You should see a *Target environment* dropdown and a text box for the vehicle. Close it without running.
- **Sidebar name:** the button lives only under the sidebar entry. The entry may still show the name from `main` (`Test Pipeline`), because `main` has its own `assembly.yml`. Pick that entry and the branch `main`.
- **What to point out:** inputs exist only for manual runs. A push has no form.
