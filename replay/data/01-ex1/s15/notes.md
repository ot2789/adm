**Expect:** all 11 jobs green again, and `deploy_car` passes. No new failure artifact is made.

**Exercise 1 is finished.** `main` now has 15 commits on top of `base`, and its final state matches `Solutions\exercise_1`.

The closing questions from the sheet:
1. Why can `test_car` not see the file `build_car` made?
2. What makes a job wait?
3. `needs: x` versus `needs: [a, b, c]`?
4. When does a step with `if: failure()` run?
