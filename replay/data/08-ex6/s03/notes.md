**What changed:** two steps at the very end of `build_car`, after `Upload car artifact`. `Set a shell variable` runs `export FOO=hello`, and `Echo it` prints `FOO is [$FOO]`.

**Expect:**
- **Result:** a green run.
- **The log:** open `build_car`, step `Echo it`. It prints `FOO is []`, with nothing between the brackets.
- **What to point out:** every step starts a fresh shell, so an `export` dies with the step. Passing a value to later steps needs `$GITHUB_OUTPUT` for an output, or `$GITHUB_ENV` for an environment variable. Those are the supported channels.
