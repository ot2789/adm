This step makes a second branch, feature2/ex7, from main and adds vehicles/spec.txt to it (main stays as it is). Push it, then wait a minute: NO new run, because the trigger lists only main.
Then Actions -> Vehicle Assembly -> Run workflow -> branch feature2/ex7 -> Run workflow. Expect a green run with the three deploys grey (skipped): the `if:` skipped them on purpose, so grey is right here.
