# dotfiles

macOS workstation bootstrap using `mise`.

## Setup

```sh
git clone <repo-url> ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

Or manually:

```sh
mise trust
mise bootstrap --yes
```

## What mise manages

- Homebrew formulae via `[bootstrap.packages]`
- dotfiles from `home/` via `[dotfiles]`
- `oh-my-zsh` via `[bootstrap.repos]`
- macOS defaults via `[bootstrap.macos.*]`
- dev tools via `[tools]`

## Useful commands

```sh
mise bootstrap plan
mise bootstrap --dry-run
mise bootstrap status
mise bootstrap packages status
mise bootstrap macos defaults status
```

## Notes

- `home/` contains the canonical sources for files linked into `~`.
- GUI casks are deferred for now; they are not currently applied by bootstrap on this machine.
