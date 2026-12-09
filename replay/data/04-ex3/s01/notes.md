**Expect:** a green `Vehicle Assembly` run on `main`. The pipeline is the Exercise 2 state: `start` (writing the summary header), the builds (`build_car` in a container), the tests, `test_all`, the deploys and `quality_report`.

**What to point out:** the trigger is plain `push` on the branch, with no filters yet. Every push to the branch starts a run. Step 1 changes that with a `paths:` filter.
