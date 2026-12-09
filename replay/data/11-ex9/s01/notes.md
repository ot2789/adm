**What this is:** the Exercise 8 pipeline without the `environment:` block (no preview environments): composite action `authenticate-deployment`, reusable `deploy-vehicle.yml` and `assembly.yml`. Permissions are still `contents: read`.
**Expect:** a green run with 16 jobs, among them `deploy_car / deploy`, `deploy_motorbike / deploy` and `deploy_truck / deploy`.
- `curl: (22) ... 404` in `Deploy vehicle` means the repository is private: make it public and re-run the failed jobs.
- **What to point out:** nothing is deployed anywhere real. Exercise 9 is about what a pipeline must remember so that it can undo a deployment.
