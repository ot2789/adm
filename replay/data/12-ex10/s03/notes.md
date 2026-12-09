**What this is:** jobs `build` and `test`, both a matrix over the robot list from `plan`.
**Expect:** a green run: `plan`, three `build` and three `test` jobs; artifacts `scout-build`, `lifter-build`, `welder-build` that expire in two days (`ARTIFACT_RETENTION_DAYS`).
- **What to point out:** adding a robot grows the matrix without a YAML change. `test` checks the artifact that `build` produced, not the repository.
