**Do this in GitHub first (1a):** Settings → Secrets and variables → Actions → **New repository secret**. Set the name to `DEPLOY_TOKEN` and the value to `my-secret-token-123` (19 characters), then **Add secret**. You should see "Repository secret added." and no value anywhere.

**What changed:** each of the three deploy jobs gets a step, `Authenticate deployment`, before its `Deploy ...` step. It passes the secret in as `env: TOKEN: ${{ secrets.DEPLOY_TOKEN }}`. It prints the token and its length with `${#TOKEN}`.

**Expect:**
- **Result:** a green run with 12 jobs.
- **The log:** open `deploy_car` (and the other deploys), step `Authenticate deployment`. It shows `Authenticating with token: ***` and `Token length: 19`.
- **What to point out:** GitHub masks the exact secret text, but the length prints in clear. Anything derived from a secret isn't masked, so never print anything derived from one.
