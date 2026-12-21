## Keybind Planning

I regularly switch between these keyboard setups:

- Laptop: built-in keyboard using QWERTY.
- Docked: Hillside Dactyl50 split keyboard running ZMK with Colemak DH.
- Docked: Svalboard (QMK, configured in Keybard) with Colemak DH, currently
  close to the Svalboard default keymap while I learn it.

Keyboard ownership rule: programmable keyboards define their own behaviour in
firmware, identically on any machine. Karabiner only touches the built-in
keyboard. Hammerspoon, OmniWM, Rex, Neovim etc. only decide what a chord does.

When proposing keybindings:

- Consider usability on both layouts, including the physical cost of holding
  modifiers and accessing layers.
- Distinguish bindings chosen for their letter from those chosen for their
  physical position. Explain ergonomic tradeoffs between the setups.
- Plan across ZMK, macOS/global shortcuts, Karabiner, the terminal, the
  multiplexer, and the editor. Even an application-specific request (such as a
  Rex binding) should fit this overall navigation model.
- Trace the physical key/layer → emitted chord → global interception → terminal
  translation → application action before choosing where a change belongs.
- Read the relevant configuration when a proposal depends on exact mappings;
  ask for missing layer or modifier details when they cannot be found locally.

### Keyboard access reference

Physical/emitted source of truth: `~/personal/zmk-config/docs/d50-map.md` (plus
the generated `~/personal/zmk-config/draw/hillside_d50.yaml`). If this section
disagrees with the zmk map, the zmk map wins — update this snapshot.

Snapshot of the local ZMK and Karabiner configuration, checked 2026-09-10:

- Home-row holds on Colemak: `A/R/S/T` → Ctrl/Alt/Cmd/Shift on the left;
  `N/E/I/O` → Shift/Cmd/Alt/Ctrl on the right. These use hold-tap behaviors.
- Left bottom thumbs, outer → inner: outer = tap Space / hold NAV; middle = tap
  Enter / hold FN; inner = unbound. Right bottom thumbs, inner → outer: Space,
  Smart NUM (tap num-word / hold NUM / double-tap sticky NUM), Magic Shift (tap
  sticky Shift / hold Shift).
- NAV puts Left/Down/Up/Right at the base-layer `N/E/U/I` positions. Left-hand
  `A/R/S/T` positions become sticky Ctrl/Alt/Cmd/Shift. Holding a NAV arrow emits
  Cmd+arrow, so tapping and holding are distinct when planning shortcuts.
- Dedicated raised keys on both halves emit Ctrl+Alt+Cmd. Upper thumb keys on
  both halves include one multiplexer-prefix key, Ctrl+a (the other emits F24 / KP_DIVIDE
  for the dongle screen).
- Laptop Caps Lock taps Escape and holds Ctrl+Alt+Cmd through Karabiner.
  Call this three-modifier chord **Hyper-3** here. OmniWM's configured `Hyper`
  includes Shift as well: Ctrl+Alt+Shift+Cmd. Karabiner rules are limited to
  the built-in keyboard, and the D50 and Svalboard devices are ignored.

Svalboard snapshot (default `sval` keymap plus the Keybard changes made on
2026-12-14. The layout lives on the board, not in a repo, so confirm in
Keybard):

- Every modifier is a thumb key, one per direction, so any chord needing three
  held thumb keys is out of reach. Left thumb: Down Shift, Pad Enter/hold
  NAVNAS, Nail Tab/hold Cmd, Knuckle Ctrl, Up held Hyper-3 (`LCAG(KC_NO)`),
  DoubleDown one-shot Hyper-3 (`OSM` Ctrl+Alt+GUI). Right thumb: Down hold
  NAVNAS, Pad Space, Nail Backspace, Knuckle Alt (left Alt), DoubleDown hold
  FUNC, Up Right Shift (Cmd+Shift+letter = left Nail + right Up + letter).
- DoubleDown is Down pushed further, so Down fires with it. Left DoubleDown
  held therefore adds Shift (Hyper-4: OmniWM move); tapped, the one-shot
  applies plain Hyper-3 to the next key (launchers). Right DoubleDown is safe
  because layers stack: FUNC sits above NAVNAS.
- Key overrides (Ctrl+Alt+GUI held, either side, nothing suppressed): the
  right South keys `H , . /` send `N E I O`, so with Hyper-3 (or Hyper-4)
  index/middle/ring/pinky South = left/down/up/right.
- NAVNAS: digits on finger Center keys with shifted symbols on North (5 and 6
  on the index side keys: inward plain, outward shifted); arrows on the right
  fingers' South keys, index/middle/ring/pinky = Left/Up/Down/Right.
- Umlauts: Keybard macros M0–M6 hold Right Alt and type the hex code (needs
  macOS's Unicode Hex Input and Right Option reaching macOS). The leader key
  that reaches them is not placed yet (left Up went to Hyper-3).
- Default trap: holding right ring East (BOARD_CONFIG) and pressing left index
  Center types the multi-line status report, Enter included.

### Current navigation ethos and map

This is a working plan, open to revision. Use it as the starting point for
consistent muscle memory across tools. Propose departures with their tradeoffs
and affected layers, and update this reference when the plan changes. The map
records configured intent; confirm deployed settings when diagnosing behavior.

The organizing idea is scope: text movement within a pane, focus between panes,
tabs within a terminal session, sessions for projects, and desktop windows and
workspaces above those. Prefer consistent directional actions across tools.

| Scope / intent | Current chord | Handler / meaning |
| --- | --- | --- |
| Shell text movement | Ctrl+Left/Right | Zsh backward/forward word |
| Terminal pane / editor split focus | Cmd+Alt+arrows; Alt+N/E/I/O | Rex's default chord; in a Neovim pane Rex forwards Alt+arrow (or Alt+N/E/I/O) and smart-splits hands back at an edge (smart-splits-backend-rex) |
| Terminal tab focus | Ctrl+Tab / Ctrl+Shift+Tab; Alt+Shift+Left/Right; Alt+Shift+N/O | Rex next/previous tab (default, and an added alias); Cmd+1–9 reaches Rex only with Right Cmd because OmniWM takes Left Cmd+digits |
| Terminal session focus | Alt+Shift+Up/Down; Alt+Shift+I/E; Cmd+K picker | Rex previous/next session (added) and session switcher (default) |
| Project / session picker | Ctrl+f at shell; Alt+Shift+s in Rex | Project picker (`rex-sessionizer`), floating in Rex |
| Terminal pane resize | Drag dividers | Rex has no default resize chord and none is added |
| Desktop window focus | Hyper-3+N/E/I/O | OmniWM left/down/up/right; Alt+Tab focuses the previous window |
| Desktop window move | Hyper-3+Shift+N/E/I/O; Hyper-3+arrows | OmniWM moves in the corresponding direction; Hyper-3+Left/Right moves the column, Up/Down the window (the Svalboard form: no Shift on the Hyper-3 thumb) |
| Desktop workspace focus / move | Cmd+1–9 / Cmd+Shift+1–9 | OmniWM switches workspace / sends the window there |
| Desktop monitor focus | Hyper-3+M | OmniWM focuses the next monitor |
| New terminal window | Hyper-3+Enter | Hammerspoon opens a Ghostty window, launching Ghostty if needed |
| Menu-bar icons drawer | Hyper-3+H | OmniWM Hidden Bar drawer (the OmniWM workspace bar is disabled; the macOS menu bar is used as is) |

Alt means macOS Option. Ghostty sends only Left Option as Alt (`macos-option-as-alt = left`); Right Option stays macOS Option for the Svalboard umlaut macros. Desktop
shortcuts can intercept application bindings (for example Cmd+digits), so check
global ownership before assigning a chord inside an application. The desktop,
Rex, Neovim and IdeaVim directions are `N/E/I/O` (left/down/up/right, the
Colemak home row like vim's hjkl); the D50's NAV arrows stay on `N/E/U/I`
positions. These letters are scattered on QWERTY; retain that tradeoff in
planning.

### Where to verify a proposed change

- Physical/emitted keymap map: `~/personal/zmk-config/docs/d50-map.md` (canonical;
  generated view in `draw/hillside_d50.yaml`). The firmware sources below are
  source mappings, not proof of what is currently flashed.
- Firmware: `~/personal/zmk-config/config/base.keymap` for shared layers and
  behaviors, and `config/hillside_d50.keymap` in that checkout for physical thumb
  and extra-key assignments.
- Svalboard: the snapshot above and Keybard (the layout is stored on the
  board). Firmware source for the default keymap and behaviour:
  `~/personal/svalboard-repos/qmk/keyboards/svalboard/` (`keymaps/sval/keymap.c`).
- Global remapping and desktop navigation:
  `home/dot_config/private_karabiner/karabiner.json` and
  `home/dot_config/omniwm/private_settings.luau`; also check relevant macOS/app global
  shortcuts when assessing collisions.
- Terminal and shell: `home/dot_config/rex/init.lua`, `home/dot_zshrc`, and
  `home/dot_config/ghostty/config` (fallback terminal, no multiplexer). The
  current repo workflow is Rex, which adds a few chords on top of its built-in
  shortcuts and overrides none. Its defaults aren't documented; `rex keymap`
  lists only the config file's bindings, and the app's resolved keymap is cached
  in `~/Library/Caches/com.superlogical.rex/Keymap/`.
- Editor split handoff: `~/.config/nvim/lua/custom/plugins/splits.lua`, managed
  outside this repo; it uses smart-splits.nvim v3 with only the Rex backend
  (plain split movement outside Rex). Rex's
  `init.lua` loads the Rex half of the backend from Neovim's vim.pack directory.

When a ZMK binding changes, check whether the workflow table above moves with
it. When a handler binding changes, check the physical origin in the zmk map
before editing. Update both docs when the cross-tool contract changes.
