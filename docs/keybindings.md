# Keybinding inventory

Checked 2026-09-10; multiplexer sections updated 2026-10-28 for Rex; Herdr, tmux and Doom Emacs removed 2026-11-30; Svalboard added 2026-12-09. This reference includes the source cleanup below; deployment
status is recorded separately. It covers explicit bindings in this dotfiles repo, the separately
managed Neovim configuration, and the D50 and Svalboard firmware's cross-application bindings.
Application and plugin defaults are identified separately, not exhaustively
reproduced. This is not an inventory of every GUI application's preferences.

## Ownership and verification

| Layer | Configuration | Owns |
| --- | --- | --- |
| D50 firmware | `~/personal/zmk-config/docs/d50-map.md`, `draw/hillside_d50.yaml` | Physical positions, layers, combos, emitted chords |
| Svalboard firmware | Keybard (layout stored on the board); default source in `~/personal/svalboard-repos/qmk/keyboards/svalboard/` | Physical positions, layers, macros, emitted chords |
| Laptop remapping | [Karabiner](../home/dot_config/private_karabiner/karabiner.json) | Built-in keyboard only: Caps tap/hold, Option remapping; ignores the D50 and Svalboard |
| Desktop | [OmniWM](../home/dot_config/omniwm/private_settings.luau) | Workspaces, windows, columns, monitors |
| Application launch | [Hammerspoon](../home/dot_hammerspoon/init.lua) | Launch/focus applications, new application windows |
| Terminal | [Ghostty](../home/dot_config/ghostty/config) | macOS chords and terminal translation |
| Multiplexer | [Rex](../home/dot_config/rex/init.lua) | Projects/sessions, tabs, panes |
| Shell | [zsh](../home/dot_zshrc), [aliases](../home/dot_aliases) | Prompt editing, history, fuzzy pickers |
| Editor | `~/.config/nvim/init.lua`, `lua/custom/plugins/`, `lua/kickstart/plugins/` | Editing, search, Git, tests, debugging |

The deployed Karabiner, Hammerspoon, OmniWM, and Ghostty files matched
their source files. Deployed `.zshrc` differed, but its explicit `bindkey` lines
matched; no direct `bindkey` lines were found in `.zshrc.local`. That is not a
complete audit of code sourced by local shell configuration.

Subsequent source cleanup removed zsh's Alt+Shift+w forward-word alias, leaving
Alt+w intact and explicitly unbinding the uppercase chord so no Emacs default
action takes its place.

Ghostty's CLI
reported the configured translations and inherited tab shortcuts (it also
printed `SentryInitFailed`). Neovim was inspected statically, including which
plugin modules are loaded. GUI hotkey registration, firmware currently flashed,
and end-to-end keypress behavior were not tested.

No explicit custom keybindings were found in gh-dash, gh CLI, Git, Powerlevel10k,
or `.zprofile`. The macOS defaults script sets repeat behavior, not shortcuts.
Forgit is sourced but defines no `bindkey` lines in the installed plugin;
its interactive pickers still inherit fzf behavior. The sessionizer also uses
fzf without its own `--bind` options.

## Notation and physical access

- **Alt** means Option. Ghostty sets `macos-option-as-alt = left`: Left Option
  is Alt, Right Option stays macOS Option (the Svalboard umlaut macros use it).
- **H3** means Ctrl+Alt+Cmd. **H4** means Ctrl+Alt+Shift+Cmd.
  OmniWM spells H4 `Hyper`; Hammerspoon's variable `hyper` means H3.
- **P** means press Ctrl+a, release, then press the following key (Rex has no prefix; the D50 thumb key still emits it).
- **Leader** in Neovim means Space; **LocalLeader** means `,` (Conjure's REPL
  maps in Clojure buffers, e.g. `,ee` eval, `,K` REPL doc; `K` stays LSP hover).
  Uppercase letters require Shift.
- **N/V/X/T** below mean Neovim normal/visual/visual/terminal modes; X excludes
  Select mode. Buffer-specific bindings require the relevant plugin/LSP attachment.

| Input | Laptop QWERTY | D50 Colemak DH | Svalboard Colemak DH |
| --- | --- | --- | --- |
| H3 | Hold Caps Lock | Either outer raised key | Hold left thumb Up; tap left DoubleDown for a one-shot |
| Escape | Tap Caps Lock | W+F combo | Left ring West (default keymap) |
| Ctrl+a | Ctrl+a | Dedicated upper thumb on either half | Left thumb Knuckle (Ctrl) + A |
| Ctrl/Alt/Cmd/Shift | Physical modifiers | Hold A/R/S/T on left; O/I/E/N on right | Thumbs: left Knuckle Ctrl, right Knuckle Alt, left Nail hold Cmd (tap Tab), left Down Shift |
| Arrows | Physical arrows | Hold outer-left lower thumb for NAV; tap base N/E/U/I positions for left/down/up/right | Hold right thumb Down or left thumb Pad for NAVNAS; right fingers South: index/middle/ring/pinky = Left/Up/Down/Right |
| Modified arrows | Modifier plus arrows | NAV has sticky Ctrl/Alt/Cmd/Shift at base A/R/S/T positions | At most one held key per thumb, so two modifiers plus NAVNAS is out of reach |
| Digits | Number row | Smart NUM on middle-right lower thumb: hold NUM, tap num-word, double-tap sticky NUM | NAVNAS Center keys; shifted symbols on North; 5/6 on the index side keys (inward plain, outward shifted) |
| Function keys | Laptop function row, subject to system Fn settings | Hold middle-left lower thumb for FN | Hold right thumb DoubleDown for FUNC |
| ä/ö/ü/ß | German layout when needed | Firmware leader (S+T), then A/O/U/S | Keybard macros exist; no leader key placed yet |

The local firmware source assigns **Cmd+arrow to the arrow key's hold action**
on NAV (`NAV_LEFT/RIGHT/UP/DOWN` in `config/base.keymap`). Holding the NAV thumb
alone does not add Cmd. Actual hold resolution depends on the configured
hold-tap behavior, and the user reports that observed behavior differs from
the earlier blanket claim. The flashed firmware and emitted events have not
been verified. If an arrow hold emits Cmd while Ctrl+Alt is active, its result
would match OmniWM's H3+Up/Down window-movement bindings; that is a conditional
configuration finding, not an observed collision.

N/E/I/O desktop and pane directions (left/down/up/right) preserve Colemak
physical positions, not letter mnemonics. They are scattered on QWERTY. Arrow bindings retain their directional
meaning on both setups, but D50 adds NAV activation. Letter commands such as
G for Ghostty or T for tab keep their mnemonic across layouts while moving
physically. Alt+digits also costs a NUM layer on D50.

Because Cmd+Alt+arrows and Alt+Shift+arrows need three held thumb keys on the
Svalboard, Rex and Neovim also accept Alt+N/E/I/O and Alt+Shift+N/E/I/O (one
or two modifiers on separate thumbs, no NAVNAS).

Karabiner ignores the ZMK keyboard interface and the Svalboard (vendor 12346,
product 16452), and every rule has a built-in-keyboard condition. Hammerspoon's config explains why
shared global hotkeys live there: remapping the dongle had disrupted ZMK's
modifier-morph reports. Karabiner's Option rule uses `lazy`; its description
alone does not establish that Option symbols are disabled in every macOS app.

## Desktop and application windows

OmniWM has **67 assigned hotkey entries and 102 unassigned entries**. Ranges in
this table group individual assignments. Action IDs disambiguate layout-specific
operations. Hammerspoon's seven shortcuts are listed afterward.

| Shortcut | OmniWM action |
| --- | --- |
| Left Cmd+1–9 | Workspace 1–9 (`switchWorkspace.0`–`.8`) |
| Cmd+Shift+1–9 | Send window to workspace 1–9 |
| H3+Tab | Previous workspace / back-and-forth |
| H3+N/E/I/O | Focus left/down/up/right |
| H4+N/E/I/O | Move left/down/up/right |
| Alt+Tab | Focus previous window |
| Ctrl+Alt+Shift+Up/Down | Move window to workspace up/down |
| Ctrl+Alt+Shift+PageUp/PageDown | Move column to workspace up/down |
| H3+Up/Down | Move window up/down (`moveWindowUp/Down`) |
| H3+M | Focus next monitor |
| Ctrl+Cmd+grave | Focus last monitor |
| H3+F | Toggle fullscreen |
| H3+Left/Right | Move column left/right |
| Ctrl+Alt+Home/End | Move column to first/last |
| H3+T | Toggle column tabbed |
| Ctrl+Alt+1–9 | Focus column 1–9 |
| H3+period/comma | Cycle size forward/backward |
| H4+F | Toggle container full primary span |
| Ctrl+Alt+F | Expand container to available primary span |
| Ctrl+Alt+R | Reset window secondary span |
| H3+minus/equal | Decrease/increase container primary span by 10% |
| H4+minus/equal | Decrease/increase window secondary span by 10% |
| H4+B | Balance sizes |
| Ctrl+Alt+Space | Open command palette |
| H4+R | Raise all floating windows |
| H3+V | Toggle focused window floating |
| Ctrl+Alt+M | Open menu anywhere |
| H3+L | Toggle workspace layout |
| H3+U | Toggle overview |

OmniWM also configures Option mouse move/resize, Option+Shift scrolling, and
four-finger scrolling. Workspace swiping is disabled. These gestures share
modifier ownership with keyboard commands but are separate input events.

| Shortcut | Hammerspoon action |
| --- | --- |
| H3+G | Launch/focus Ghostty |
| H3+D | Launch/focus Discord |
| H3+R | Launch/focus Rex (by bundle ID) |
| H3+W | New Safari window, or launch Safari if absent |
| H3+B | New Firefox window, or launch Firefox if absent |
| H3+C | New Chrome window, or launch Chrome if absent |
| H3+Enter | New Ghostty window, or launch Ghostty if absent |

The exact `Left Command` spelling on workspace focus is preserved above.
Confirm right-Cmd behavior in OmniWM before treating it as interchangeable.

## Terminal passthrough

Ghostty is the fallback terminal and runs no multiplexer. Its only explicit
keybind entries:

| Input | Result |
| --- | --- |
| Alt+Left/Right | Remove Ghostty's bindings so terminal applications (Neovim) receive the keys |

`macos-option-as-alt = left` is set so Right Option still composes text.

Everything else, including Ghostty's own splits and tabs, is its default.

Inherited Ghostty bindings relevant to ownership, verified with
`ghostty +list-keybinds`:

| Shortcut | Ghostty action |
| --- | --- |
| Ctrl+Tab / Ctrl+Shift+Tab | Next/previous Ghostty tab |
| Cmd+T | New Ghostty tab |
| Cmd+1–8 / Cmd+9 | Ghostty tab 1–8 / last tab; overlaps OmniWM's workspace keys |
| Cmd+Shift+[/] | Previous/next Ghostty tab |
| Cmd+[/] | Previous/next Ghostty split |
| Cmd+Alt+arrows | Focus Ghostty split |
| Cmd+Ctrl+arrows | Resize Ghostty split |
| Cmd+Ctrl+equal | Equalize Ghostty splits |
| Cmd+Shift+Enter | Zoom Ghostty split |
| Cmd+Alt+W | Close Ghostty tab |
| Cmd+Alt+Shift+W | Close all Ghostty windows |
| Cmd+Shift+P | Ghostty command palette |

Ghostty's tabs and splits only apply in the fallback; the daily workflow uses
Rex's.

## Rex

Rex is the active multiplexer. [`init.lua`](../home/dot_config/rex/init.lua)
adds chords on top of Rex's built-in shortcuts and overrides none of them.
`rex config check` validates it; `rex keymap` lists what it loaded. Sessions
hold tabs, which hold panes.

Added in `init.lua`:

| Shortcut | Action |
| --- | --- |
| Cmd+Alt+arrows | Focus pane; in Neovim, forwards Alt+arrow to smart-splits (smart-splits-backend-rex), which hands back at an edge |
| Alt+N/E/I/O | The same pane focus (left/down/up/right); in Neovim, forwards Alt+N/E/I/O |
| Alt+Shift+Left/Right; Alt+Shift+N/O | Previous/next tab |
| Alt+Shift+Up/Down; Alt+Shift+I/E | Previous/next session |
| Alt+Shift+s | Project picker in a floating pane (`rex-sessionizer`) |

Rex defaults in use (not reproduced exhaustively):

| Shortcut | Action |
| --- | --- |
| Ctrl+Tab / Ctrl+Shift+Tab; Cmd+Shift+] / [ | Next/previous tab |
| Cmd+T / Cmd+Alt+W | New tab / close tab |
| Cmd+1–9 | Select tab (Right Cmd only; OmniWM owns Left Cmd+digits) |
| Ctrl+Shift+PageUp/PageDown | Move tab |
| Cmd+D / Cmd+Shift+D | Split right / down |
| Cmd+Shift+arrows | Split in that direction |
| Cmd+Alt+Shift+arrows | Move pane |
| Cmd+] / Cmd+[ | Next/previous pane |
| Cmd+Shift+Enter / Cmd+Alt+Enter | Zoom / float pane |
| Cmd+W | Close pane |
| Cmd+K / Cmd+Shift+N | Session picker / new session |
| Cmd+Shift+P | Command palette |
| Cmd+Left/Right, Cmd+Backspace | Send Ctrl+a / Ctrl+e / Ctrl+u |
| Alt+Left/Right | Send Alt+b / Alt+f |

Pane resize is by dragging dividers.

## Shell and fuzzy pickers

Zsh selects Emacs editing mode, then applies these custom bindings:

| Shortcut | Action |
| --- | --- |
| Home (`ESC [ H` or `ESC [ 1 ~`) | Beginning of line |
| End (`ESC [ F` or `ESC [ 4 ~`) | End of line |
| Forward Delete (`ESC [ 3 ~`) | Delete character |
| Ctrl+Left/Right | Backward/forward word |
| Alt+w | Forward word; Colemak neighbor alias for Alt+f |
| Up/Down | History substring search up/down |
| Ctrl+f | Insert `~/bin/rex-sessionizer` plus newline via `bindkey -s` |

Ctrl+f is a string macro, not a ZLE widget that saves/clears the current editing
buffer. Its interaction with a partially typed command deserves checking before
treating it as a context-independent launcher. It replaces Emacs forward-char.

Installed `fzf --zsh` adds Ctrl+t (file picker), Ctrl+r (history), Alt+c
(directory picker), and Tab (fzf completion). Within its history picker,
Ctrl+r toggles sort and Alt+r toggles raw display. Its shared picker options
ignore Ctrl+z. These are integration defaults, not explicit custom bindings.

The Rex sessionizer aliases are commands, not chords: `tms` picker, `tmd` dotfiles,
`tmv` Neovim, `tmw` work root, and `tmp` personal root.

## Neovim

This configuration lives outside chezmoi. Tables cover active explicit mappings;
plugin defaults such as Telescope's internal picker keys and Diffview's buffer
maps are not duplicated. The optional `kickstart/plugins/gitsigns.lua` example
is **not loaded**; the active Gitsigns mappings are in `init.lua`.

| Shortcut | Mode | Action |
| --- | --- | --- |
| Esc | N | Clear search highlight |
| Esc Esc | T | Exit terminal mode |
| Ctrl+h/j/k/l | N | Focus Neovim split left/down/up/right |
| Alt+arrows | N | Split navigation with edge handoff: smart-splits v3 in Rex (Rex sends these for Cmd+Alt+arrows) |
| Alt+n/e/i/o | N | The same, left/down/up/right (Rex forwards these for Alt+N/E/I/O) |
| Ctrl+d/u or PageDown/PageUp | N | Half-page down/up and center |
| Leader cp | N | Copy relative file path |
| Leader q | N | Diagnostics location list (description calls it quickfix) |
| Leader f | N/V | Format buffer asynchronously |
| Backslash | N | Reveal current file in Neo-tree |
| Backslash in Neo-tree filesystem window | N | Close tree |

Search mappings are N unless noted:

| After Leader | Action |
| --- | --- |
| sh / sk / sf | Help / keymaps / files |
| ss | Telescope picker list |
| sw | Grep word/selection (N/V) |
| sg / sd | Live grep / diagnostics |
| sr / so / sc | Resume picker / recent files / commands |
| Space | Buffers |
| / | Fuzzy search current buffer |
| s/ | Live grep open files |
| sn | Find Neovim configuration files |
| gs | Telescope Git status |

LSP mappings require attachment; supported methods gate the Telescope mappings:

| Shortcut | Action |
| --- | --- |
| grn | Rename |
| gra | Code action (N/X) |
| grD | Declaration |
| grr / gri / grd | References / implementation / definition |
| grt | Type definition |
| gO / gW | Document / workspace symbols |
| Leader th | Toggle inlay hints when supported |

Git mappings are N, except hunk stage/reset also support V:

| Shortcut | Action |
| --- | --- |
| ]c / [c | Next/previous change (native diff movement when in diff mode) |
| Leader hs / hr | Stage/reset hunk or visual selection |
| Leader hS / hR | Stage/reset buffer |
| Leader hu | Calls `stage_hunk`; description says undo stage hunk |
| Leader hp / hb | Preview hunk / blame line |
| Leader hd / hD | Diff against index / last commit |
| Leader tb / tD | Toggle line blame / preview hunk inline |
| Leader gg / gb | Fugitive Git / blame |
| Leader gd | Diffview open |
| Leader gf / gh | File / repository history |
| Leader gm | Diffview `main...HEAD` |
| Leader gc | Commit history `main..HEAD` |

Tests and debugging (N):

| Shortcut | Action |
| --- | --- |
| Leader tn / tf / ts | Nearest test / file / suite |
| Leader tl / tv | Last test / visit last test file |
| F5 | Debug start/continue |
| F1 / F2 / F3 | Step into / over / out |
| F7 | Toggle debugger UI |
| Leader b / B | Toggle breakpoint / conditional breakpoint |

`mini.ai` explicitly changes next around/inside text objects to `aa` / `ii`.
`mini.surround` uses its default mappings. Blink completion explicitly selects
the `super-tab` preset. These plugins introduce further contextual bindings;
inspect their installed help and `:verbose map` before reclaiming keys.

## Firmware interactions

The canonical D50 map already inventories all layers, combos, leader sequences,
and physical extras. Keep that as the firmware reference rather than maintaining
a second full copy here. Relevant cross-tool emissions beyond H3 and Ctrl+a:

| Physical origin | Emitted input / result |
| --- | --- |
| NAV base P / F | Cmd+Tab app switcher / Shift+Tab |
| NAV base C / D | Ctrl+Shift+Tab / Ctrl+Tab; Ghostty currently handles these as native tabs |
| NAV arrow held | Cmd+arrow |
| NAV Backspace/Delete held | Alt+Backspace / Alt+Delete |
| Base X+D / X+C / C+D combos | Cmd+X / Cmd+C / Cmd+V |
| Base S+T | Firmware leader; A/O/U/S sequences emit ä/ö/ü/ß |
| Firmware leader USB / BLE | Select output transport |
| Firmware leader RESET / BOOT | Reset / bootloader |
| Base F+P combo | Smart mouse layer |
| Left upper outer thumb | F24; reserved dongle-screen use |
| Right upper inner thumb | KP_DIVIDE; canonical map says purpose unverified in repo |

Svalboard emissions relevant across tools (Keybard layout; the board stores it,
so confirm there):

| Physical origin | Emitted input / result |
| --- | --- |
| Left thumb Up | Held Ctrl+Alt+Cmd (H3, `LCAG(KC_NO)`) |
| Left thumb DoubleDown | Tap: one-shot H3 for the next key. Hold: H4, because Down (Shift) fires with it |
| Right thumb Up | Right Shift |
| Right South keys `H , . /` with H3 or H4 held | Key overrides send `N E I O`: index/middle/ring/pinky = left/down/up/right |
| Macros M0–M6 | Hold Right Alt, type hex `00e4/00f6/00fc/00df`, `00c4/00d6/00dc` (needs Unicode Hex Input); no leader key placed yet |
| Left thumb Nail | Tap Tab, hold Cmd (`LGUI_T`, permissive hold) |
| Right ring East held + left index Center | `SV_OUTPUT_STATUS`: types the multi-line status report with Enter between lines (default keymap trap) |

The dotfiles AGENTS snapshot groups F24/KP_DIVIDE as screen keys; the canonical
D50 map only verifies F24's purpose. Resolve that documentation discrepancy
before reassigning KP_DIVIDE.

## Cleanup decisions

| Priority | Finding | Proposed next step |
| --- | --- | --- |
| 1 | NAV C/D emits Ctrl+(Shift+)Tab, which Rex and Ghostty both treat as next/previous tab | Matches the Rex workflow; confirm before changing either side |
| 1 | Firmware source assigns Cmd+arrow on hold; actual behavior is disputed/unverified | Compare flashed firmware and emitted events before proposing any change |
| 2 | Cmd+digits is claimed by both OmniWM and Ghostty | Preserve desktop ownership if intentional; make the terminal reference explicitly favor Alt+digits |
| 2 | Neovim Alt+arrows and Alt+n/e/i/o only map normal mode | Document normal-mode scope, or deliberately extend mode support |
| 3 | Neovim Leader+t group is called Toggle but includes tests | Separate the group naming or prefixes; preserve existing actions until a choice is made |
| 3 | OmniWM `Hyper` and Hammerspoon `hyper` denote different modifier sets | Use Hyper-3/Hyper-4 consistently in documentation and comments |
| 3 | Ctrl+f uses an injected shell command; Leader+hu and Leader+q descriptions merit verification | Check actual behavior before changing implementation or labels |

The local macOS symbolic-hotkey settings disable Cmd+Shift+3/4 and enable
Ctrl+Cmd+Shift+3/4 plus Alt+Cmd+Shift+5. These do not exactly overlap OmniWM's
Cmd+Shift+digits. The settings do not prove event priority or cover every app's
global registrations. No keypresses were sent to test potentially destructive
or disruptive actions.

Suggested organization: keep settings in the application that owns them, with
this document as the cross-tool index. Within each editable config, use the
same ordering where applicable: focus, create/close, move, resize, pickers,
clipboard, maintenance. Keep plugin-dependent Neovim mappings with their plugin
setup. Preserve generated/application-owned formats such as OmniWM's TOML.

For later changes, verify the whole chain:

`physical key/layer → emitted chord → global interception → Rex binding → shell/editor mode → action`

Check source/deployed diffs first, then use `rex config check`, `rex keymap`,
and `ghostty +list-keybinds`. In an existing shell, `bindkey -M emacs` shows
the effective editing map. In Neovim, Leader sk and `:verbose nmap` / `:verbose
imap` / `:verbose tmap` show effective mappings for the current context.
