**What changed:** a new `robots/crane.spec`.
**Expect:** four `build` and four `test` jobs and a `crane-build` artifact; the deploys are still the three fixed ones, so crane is built and tested but not deployed.
- To see the grey run (self-check 3): push a `scout.spec` edit and this commit within seconds; the first run is cancelled by the concurrency group.
- **What to point out:** the matrix grows by itself, the deploy jobs do not: the design decides which robots ship.
