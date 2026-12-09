**Starting point:** a first warm-up pipeline, `assembly.yml`, with a "Test Pipeline" job. The first run starts on this push.
**Expect:** a green run on `main` (Actions tab, newest run).
- **What to point out:** the file lives in `.github/workflows/` and the trigger lists the branch (`on: push: branches`). That is why a push to another branch starts nothing.
