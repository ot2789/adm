# ADM-034 replay tool

Replays the exercises on the **main** branch of this repo, one commit at a time, so the whole course can be run again without typing git commands.

## Run it

In Git Bash, inside the adm repository (any branch):

    bash replay/replay.sh

If `replay/` is not in your folder, switch once with `git checkout base` and run it from there. After that the script moves you to `main`.

## What it does to main

- When you start an exercise, **main is reset from the `base` branch** (License + this tool) and the first step of the exercise is committed. Uncommitted changes to tracked files are discarded. Untracked files such as `questions.md` stay.
- **n** (or Enter) adds the next commit. Nothing is rewritten, so a plain push works.
- **b** and **g N** rebuild main up to the chosen position (the numbers shown as "Position N of M", not the step numbers in the commit messages). The commits get new hashes, so GitHub needs a force push: press **p** (`git push --force origin main`).
- **a** switches auto-push on: every new commit is pushed straight away.
- **r** restarts the exercise from step 1. A restart is a new commit with a new hash, which puts the run at the top of the Actions tab.
- **q** quits; the position is remembered in `.git/replay-state` and offered next time.

Each step shows the commit message and the notes: what to expect on GitHub, and what to point out.

## Steps that are not a commit on main

Exercise 7 creates a second branch, **feature2/ex7**, after Part 1 and again at the end. Exercise 9 creates **deploy-state** and **prod-car / prod-motorbike / prod-truck** in its second step (the exercise makes them by hand). They are pushed together with main (p), which also resets them to the starting state on GitHub. Branches `release/v...` made by the Exercise 9 workflow on GitHub are not removed: delete them on the Branches page before a replay.

## Secrets and variables

The script cannot set them. Before an exercise that needs one (4, 5, 7, 8, 9, 10) it prints what to create in Settings -> Secrets and variables -> Actions.

## Updating the steps

The steps live in `replay/data/`, one folder per exercise and one per step: `msg` (commit message), `notes.md`, `files/` (the files of that commit), `kind` (`commit` or `branch`). `tools/build_data.py` rebuilds all of it from the exercise branches (`ex0` ... `ex10`) and adds a commit on `base`. Edit a `notes.md` and commit on `base` to change what is shown.
