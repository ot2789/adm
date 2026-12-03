**Expect:** a green run called `Vehicle Assembly` with 11 jobs. It's the Exercise 1 pipeline: `start`, three builds, three tests, `test_all`, three deploys.

**What to point out:** this is where Exercise 2 starts from. Today every job runs directly on the runner, which is what Step 1 changes with `container:`.
