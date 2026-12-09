I added three commits on `main`, on top of the Step 4 commit:

1. `7c2c21d` `ex3 step 4: print github.ref in start`. A new step, `Print concurrency group`, in `start` prints `Concurrency group (github.ref) = refs/heads/ex3`.
2. `c62d493` `ex3 step 4 test: add vehicles/a.txt`
3. `b01dbcc` `ex3 step 4 test: add vehicles/b.txt`

Push them in this order:

Wait for the run to go green. In the `start` log you'll see `Concurrency group (github.ref) = refs/heads/ex3`. Then push the two commits as two separate pushes, a few seconds apart:

The second push is `b01dbcc`, the last commit on `main`. Pushing both in one push would start only one run, so they have to be two pushes.

**Expect:**
- **Cancelled run:** the first of the two runs (`vehicles/a.txt`) shows a grey cancelled icon. Hover it and it says cancelled.
- **Finished run:** the second one (`vehicles/b.txt`) runs to green.
- **Group name:** in the cancelled run's `start` log the group still reads `refs/heads/ex3`, because both runs share one group.
- **What to point out:** the same group means one run at a time per branch, and the newer run cancels the older one. A different branch has a different `github.ref`, so it never cancels this one.

That ends Exercise 3. The closing questions are:
1. Two reasons why a push starts nothing?
2. Why is `inputs.environment` empty on a push?
3. Why is `group:` not a constant?
