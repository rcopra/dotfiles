# Dotfiles (chezmoi)

macOS dotfiles managed with [chezmoi](https://chezmoi.io). Apple Silicon Macs only.

## Import dotfiles

```bash
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply --branch main https://github.com/rcopra/dotfiles.git
```

HTTPS works before SSH keys exist. Once they do, switch the remote for pushing:
`chezmoi git -- remote set-url origin git@github.com:rcopra/dotfiles.git`.

After setup:

```bash
exec zsh                    # Reload shell
```

Neovim is managed outside this repo: the install script clones
[rcopra/kickstart.nvim](https://github.com/rcopra/kickstart.nvim) to `~/.config/nvim`
and installs its dependencies. Plugins, parsers and Mason tools install on the
first `nvim` launch.

Terminal workflow: Rex, with Ghostty configured as a fallback. Run `tms` (or
Ctrl+f) to pick a project; each gets its own Rex session. Rex and Ghostty are
installed manually.

## Cheat Sheet

```bash
chezmoi edit ~/.zshrc       # Edit a file
chezmoi apply               # Apply changes
chezmoi diff                # Preview changes
chezmoi update              # Pull and apply latest
chezmoi cd                  # Jump to source directory
```

## Updating the Repo

```bash
chezmoi cd
git add -A && git commit -m "message" && git push
```

## Adopting Local Changes Into Chezmoi

If a managed file changed locally and you want to keep that local version, re-add it into the source state:

```bash
chezmoi re-add ~/.config/opencode/opencode.json
chezmoi diff
chezmoi apply
```

This resolves errors like: `has changed since chezmoi last wrote it` while preserving your current machine settings.

## Planning keybinds

See the [keybinding inventory](docs/keybindings.md) for bindings across the
keyboard, desktop, terminal, shell, and Neovim, plus cleanup decisions.

Keyboard and keybinding work require context from outside this repo:

- `~/personal/zmk-config` — Hillside D50 physical keymap and firmware. Read its
  `AGENTS.md` and `docs/d50-map.md` before proposing keymap changes.
- Svalboard — the layout lives on the board and is edited in Keybard; the
  default keymap source is in `~/personal/svalboard-repos/qmk/keyboards/svalboard/`.
  The `AGENTS.md` snapshot summarises the current layout.

Trace physical key/layer → emitted chord → interceptor → application action
before changing either side, and pick a single owner for the change.
