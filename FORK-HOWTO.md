# GSD-Pi Fork Workflow HOWTO

## Branches

| Branch | Purpose | Base |
|--------|---------|------|
| `main` | Mirror of upstream `open-gsd/gsd-pi:main` | upstream |
| `local-patches` | Your local fixes applied on top of `main` | `main` |
| `fix/*` | PR branches — always branch from clean `main` | `main` |

## Initial Setup

```bash
cd ~/Projects/gsd-pi

# Add your fork remote (one-time)
git remote add fork https://github.com/simon-kuzin/gsd-pi.git

# Create local-patches from upstream main
git checkout main
git pull origin main
git checkout -b local-patches
git cherry-pick <your-fix-commits>
git push fork local-patches
```

## Day-to-Day

### Sync upstream into fork

```bash
git checkout main
git pull origin main
git push fork main
```

### Rebase local-patches on latest main

```bash
git checkout local-patches
git rebase main
git push fork local-patches -f
```

### Apply an upstream PR to test locally

```bash
git fetch origin pull/<NNN>/head:pr-<NNN>
git checkout local-patches
git cherry-pick pr-<NNN>
```

### Create a new PR (always from clean main)

```bash
git checkout main
git pull origin main
git checkout -b fix/<short-description>
# ... make changes, commit ...
git push fork fix/<short-description>
gh pr create --repo open-gsd/gsd-pi --head simon-kuzin:fix/<short-description> --base main
```

### Build and deploy to ~/.gsd

```bash
git checkout local-patches
./scripts/global-deploy.sh
```

## Contribution Checklist

- Branch from clean `main`, not `local-patches`
- Commit follows Conventional Commits: `fix(paths): ...`
- PR body: TL;DR + What/Why/How
- Regression test included for bug fixes
- AI assistance disclosed when applicable
