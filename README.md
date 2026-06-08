## Dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/).

### Install

```sh
brew install stow
```

### Usage

From this directory, symlink each package into `$HOME`:

```sh
stow -t $HOME zsh
stow -t $HOME aws
```

### Packages

| Package | Contents |
|---------|----------|
| `zsh`   | `.zshrc`, `.zprofile`, `.kubectl_aliases`, `.secrets` |
| `aws`   | `.aws/config` |
| `brew`  | `Brewfile` (not stowed — run `brew bundle` from here) |

### Secrets

API keys and tokens live in `zsh/.secrets`, which is gitignored. After cloning, create it manually:

```sh
cp zsh/.secrets.example zsh/.secrets
# then fill in your keys
```
