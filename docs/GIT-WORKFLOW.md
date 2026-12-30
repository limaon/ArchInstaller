# Git Workflow

## Overview

Each change is made on its own short-lived branch, created from `main` and merged back through a pull request. There is no `develop` branch.

`main` must always work: `scripts/curl-install.sh` clones it to run the installation.

```text
main --o---------------o---------------o--
        \             / \             /
         fix/swap ---o   feat/hyprland
```

## Making a Change

1. Start from an updated `main`:

    ```bash
    git switch main
    git pull
    ```

2. Create a branch:

    ```bash
    git switch -c fix/swap-btrfs
    ```

3. Edit, test and commit:

    ```bash
    git add scripts/utils/system-config.sh
    git commit -m "fix(swap): handle missing btrfs subvolume"
    ```

4. Push and open a pull request:

    ```bash
    git push -u origin fix/swap-btrfs
    gh pr create --base main --title "fix(swap): handle missing btrfs subvolume"
    ```

5. Merge after the checks pass:

    ```bash
    gh pr checks --watch
    gh pr merge --squash --delete-branch
    ```

Squash merging turns the pull request into a single commit on `main`.

## Branch Names

Keep one subject per branch.

| Prefix      | Use                        | Example                   |
| ----------- | -------------------------- | ------------------------- |
| `feat/`     | New feature                | `feat/hyprland`           |
| `fix/`      | Bug fix                    | `fix/curl-install`        |
| `refactor/` | Restructure, same behavior | `refactor/disk-functions` |
| `ci/`       | GitHub Actions workflows   | `ci/shellcheck-warnings`  |
| `docs/`     | Documentation              | `docs/install-guide`      |

## Commit Messages and PR Titles

Pull request titles must follow [Conventional Commits](https://www.conventionalcommits.org/). Use the same format for commit messages:

```text
type(scope): short description
```

The scope is optional. For a pull request with a single commit, a squash merge may use the commit message instead of the pull request title.

## Protection of `main`

- Changes require a pull request. No approval is needed.
- The `build` (ShellCheck and shfmt) and `Validate PR title` checks must pass.
- Force pushes and deletion are blocked.
- Branches are deleted from GitHub after the merge.

These rules have no exceptions, including for administrators. They are defined in the `Protect main` ruleset, under **Settings > Rules > Rulesets**.

## Common Situations

### Committed to `main` by Mistake

The push is rejected, but the commit is not lost. Move it to a new branch:

```bash
git switch -c fix/my-change
git push -u origin fix/my-change
```

After the pull request is merged, realign the local `main`. This discards any local commits and uncommitted changes on it:

```bash
git switch main
git fetch origin
git reset --hard origin/main
```

### Merged on the GitHub Website

Only the remote branch is deleted. Remove the local copy:

```bash
git switch main
git pull
git branch -D fix/swap-btrfs
```

`-D` is needed because Git does not recognize squashed branches as merged. Confirm that the pull request was merged first.

### Branch Behind `main`

```bash
git fetch origin
git merge origin/main
```
