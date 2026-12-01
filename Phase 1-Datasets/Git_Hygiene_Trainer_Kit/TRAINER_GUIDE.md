# Lesson 03 Demo 01 — Git Hygiene and Undoing Changes

## Trainer kit contents
- `starter/README.md`: original tracked practice file.
- `scripts/setup.sh`: makes a fresh local repository with an initial README commit.
- `scripts/run_demo.sh`: runs the six exact instructional steps and validates results.
- `TRAINER_GUIDE.md`: instructions, learner checkpoints and cautions.

## Requirements
Git and a Bash terminal (Linux/macOS or Git Bash on Windows). A GitHub account, Python and online connectivity are NOT required. The sample email used for local commits is not a real address.

## Prepare the repository
Open Git Bash **inside the extracted `Git_Hygiene_Trainer_Kit` folder** (the folder containing `scripts/`), then run:

```bash
bash scripts/setup.sh git-section3-lab
```

If the trainer has a previous Section 1/2 repository with an already tracked README, skip setup and start there instead. Do not run the demonstration against a valuable shared/production repository.

## Live demonstration, one command group at a time
Start inside the laboratory folder:

```bash
cd git-section3-lab
```

### 1. Create ignore rules and matching sample files
```bash
cat > .gitignore <<'EOF_IGNORE'
.env
*.log
__pycache__/
EOF_IGNORE
touch .env app.log
mkdir -p __pycache__
touch __pycache__/cache.pyc
```

### 2. Verify ignored files
```bash
git status --short --ignored
```

Expected: `?? .gitignore` and `!! .env`, `!! app.log`, `!! __pycache__/` (ordering can vary). Explain `??` = untracked and `!!` = ignored.

### 3. Commit ignore rules
```bash
git add .gitignore
git commit -m "Add Git ignore rules"
git log --oneline -3
```

### 4. Make an intentionally mistaken commit
```bash
echo "mistaken line" >> README.md
git add README.md
git commit -m "Add mistaken README line"
git log --oneline -3
```

### 5. Safely undo that mistaken commit
```bash
git revert --no-edit HEAD
git log --oneline -4
```

Explain: `git revert` adds another commit and preserves both the original and mistaken commits in history. It is safer than rewriting shared history with `git reset --hard`.

### 6. Verify
```bash
git status
git log --oneline -5
cat README.md
git check-ignore .env app.log __pycache__/cache.pyc
```

Expected: clean tracked working tree; one new revert commit above the mistake; `README.md` has no `mistaken line`. Ignored files remain on disk and are not tracked. `git status` being clean does not imply ignored files were deleted.

## Alternate fully automatic rehearsal
From inside the kit folder, use a different lab directory name for each run:

```bash
bash scripts/setup.sh git-section3-lab-test
bash scripts/run_demo.sh git-section3-lab-test
```

Run both scripts from the extracted `Git_Hygiene_Trainer_Kit` folder. Paths are relative to your current working directory. Do not run `run_demo.sh` twice on the same lab; it intentionally refuses an existing `.gitignore`. For classroom delivery, demonstrate the commands in steps 1–6 manually; the automatic script is for trainer rehearsal.

## Trainer notes
- `.gitignore` prevents normally untracked files from being added, but does not automatically untrack previously committed files.
- Never use real passwords/tokens in the sample `.env`.
- `git revert --no-edit HEAD` assumes HEAD is the mistaken commit and there are no later commits or unresolved conflicts.
- On Windows, use Git Bash; the provided shell commands are not Windows CMD/PowerShell syntax.
- The original lesson lists previous Section 1/2 work as prerequisite. This kit recreates the minimum prerequisites to run Demo 01 independently.
