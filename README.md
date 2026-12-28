# dotfiles

Configs linked into `~` with [GNU Stow](https://www.gnu.org/software/stow/). Each top-level directory is a
package whose contents mirror `~`, e.g. `nvim/.config/nvim` → `~/.config/nvim`. Packages and system
config come from the NixOS config in `~/nixos`.

## Install

```sh
git clone git@github.com:Cyber3x/.dotfiles.git ~/.dotfiles
cd ~/.dotfiles
stow */
```

Stow refuses to overwrite existing files. Move them away first, or adopt them with `stow --adopt <package>`
and review the result with `git diff`.

Shared skills live in `~/.agents/skills`. For an agent harness that doesn't read that folder, link each skill into the
harness's own skills folder:

```sh
skills_dir=~/.config/<harness>/skills  # wherever the harness looks for skills
mkdir -p "$skills_dir"
for skill in ~/.agents/skills/*/; do ln -sfn "${skill%/}" "$skills_dir/"; done
```

## Agents

- `agents`: my main config for LLMs, global and shared by every harness. Keep it lean.
