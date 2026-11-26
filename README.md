# dotfiles

## Install

Set up dotfiles, tools, packages, and macOS preferences.

If needed:

```sh
xcode-select --install
```

Then install mise if needed:

```sh
curl -fsSL https://mise.run | sh
export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"
```

Add the `export PATH=...` line to `~/.zprofile`.

Clone wherever you prefer:

```sh
git clone https://github.com/pdyck/dotfiles.git
cd dotfiles
mise trust
mise bootstrap --only dotfiles
mise bootstrap --yes
```

## Update

Pull repository changes and apply the setup. Run from the checkout.

```sh
git pull --ff-only
mise bootstrap
```

## Upgrade

Upgrade installed software. Run from the checkout.

```sh
mise upgrade                     # Upgrade development tools within configured version ranges
mise bootstrap packages upgrade  # Upgrade declared system packages
```

## Useful commands

```sh
mise bootstrap plan                   # Preview declarative setup changes
mise bootstrap --dry-run              # Preview the full bootstrap without applying it
mise bootstrap status                 # Show overall setup status
mise bootstrap packages status        # Show declared package status
mise bootstrap macos defaults status  # Show macOS preference drift
```
