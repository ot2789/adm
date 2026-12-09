**What changed:** `max_speed_kmh` in `robots/scout.spec`.
**Expect:** a run starts on the defaults (staging, dry run, none), as in run 1: green, deploys `skipped`, `notify` red. The build of scout shows the new value.
- **What to point out:** the path filter from the other side: the README commit started nothing, this one does. A push can never touch an environment because the defaults are staging and dry run.
