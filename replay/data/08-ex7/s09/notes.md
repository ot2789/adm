**What changed:** in each deploy job, the step `Authenticate deployment` loses its `env:` and `run:` lines. It now uses **`uses: ./.github/actions/authenticate-deployment`** with `with: token: ${{ secrets.DEPLOY_TOKEN }}`.

**Expect:**
- **Result:** a green run.
- **The logs:** open a deploy job and the step `Authenticate deployment`. Expand the group inside it if there is one. It shows `Authenticating with token: ***` and `Token length: 19`, the same output as before.
- **What to point out:** three copies of the step became one action, called from each job. The secret is passed in as the `token` input, and it's still masked.
- **If it fails:** `Required property is missing: shell` means the action's `run:` step lost its `shell: bash`. `Can't find action.yml` means the checkout from 3b is missing.
