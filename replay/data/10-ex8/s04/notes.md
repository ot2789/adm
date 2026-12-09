**What changed:** `deploy-vehicle.yml` gets a step, `Create deployment`, with `id: create_deployment`, between `Checkout repository` and `Download vehicle artifact`. It builds a JSON body with `jq` and posts it to `repos/<repo>/deployments` with `gh api`. The environment is named `production-<vehicle>`. The token is `GH_TOKEN: ${{ secrets.GITHUB_TOKEN }}`. The body asks for **`required_contexts: ["ci/full-suite"]`**, a check that doesn't exist.

**Expect:**
- **Result:** all three deploy jobs are red, and so is the run.
- **The log:** open `deploy_car / deploy`, step `Create deployment`. It prints the request body, then an error with HTTP 409. The text says the required status check `ci/full-suite` is missing or failing.
- **Yellow warning:** "No files were found" is normal here.
- **What to point out:** this failure is intended. The API refused because the deployment demanded a check that doesn't exist. You can already see `permissions:` working, because there's no 403. The error is about the request, not the token.
