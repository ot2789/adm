**What changed:** one word in the `permissions:` block of both files: `contents: read` becomes `contents: write`, because the jobs will write files and branches through the API.
**Expect:** a green run that looks the same as before.
- **What to point out:** a called workflow may not ask for more than its caller grants. If only `deploy-vehicle.yml` were changed, the run would be red with 0 jobs. `assembly.yml` has to be changed too.
