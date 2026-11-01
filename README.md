dotfiles
========

My macOS setup: configuration for zsh, Neovim, tmux, Ghostty, and git,
along with a Brewfile, VS Code settings, and the Fira Code and Comic
Code fonts the terminal and editor are set to use.

To install, clone the repo anywhere and run `./install.sh`. It symlinks
`zsh/.zshrc` to `~/.zshrc`, the `zsh`, `nvim`, `tmux`, and `ghostty`
directories into `~/.config/`, and the files in `git/` to `~/.gitconfig`
and `~/.config/git/ignore`. Anything already at a target that isn't
the expected link is moved to `~/dotfiles-backup-<timestamp>/` first,
so the script is safe to re-run. Formulae, casks, VS Code extensions,
and cargo crates are installed separately with
`brew bundle --file Brewfile`.

VS Code isn't symlinked; `vscode/install.sh` copies `settings.json` and
`keybindings.json` into place and installs every extension listed in
`extensions.txt`. Fonts aren't installed by either script, so copy them
out of `fonts/` into `~/Library/Fonts/` or open them with Font Book.

The Neovim config uses lazy.nvim, which bootstraps itself on first
launch. Each plugin has its own file under `nvim/lua/nico/lazy/`, and
versions are pinned in `nvim/lazy-lock.json`.
