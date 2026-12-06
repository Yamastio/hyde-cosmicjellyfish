# CosmicJellyfish

A dark, space-inspired theme for [HyDE](https://github.com/HyDE-Project/HyDE),
with neon cyan and pink accents, gradient borders, and an astronaut jellyfish wallpaper.

![CosmicJellyfish desktop](screenshots/desktop.png)

## Features

- Hyprland configuration with gradient borders, rounded corners, shadows, and blur.
- Coordinated Rofi and Waybar colors.
- Bundled Sweet-Dark GTK archive, GTK 4 overrides, and Kvantum configuration.
- Catppuccin Mocha-based Kitty palette.
- Portable wallpaper selection through a relative `wall.set` symlink.

## Requirements

- Linux with an existing HyDE/Hyprland installation.
- A HyDE importer: `Hyde`, `hydectl`, or `~/HyDE/Scripts/themepatcher.sh`.
- Bash, Git, Python **3.9+**, and standard GNU command-line utilities.
- Papirus-Dark icons installed separately; Sweet-Dark is bundled in `Source/arcs/`.
- Optional: [just](https://github.com/casey/just) for task shortcuts and
  [fzf](https://github.com/junegunn/fzf) for interactive wallpaper selection.

## Installation

Clone the repository and run the local installer as your regular desktop user:

```bash
git clone https://github.com/yamastio/hyde-cosmicjellyfish.git
cd hyde-cosmicjellyfish
bash scripts/theme.sh install
```

With `just` installed, the last command can be replaced by `just install`.
The installer validates the package, selects the first available importer in the
order listed above, and copies the theme files after a successful import. Import
errors stop installation and are reported by the selected tool.

Select **CosmicJellyfish** using your HyDE theme selector after importing.
This repository is a theme package; HyDE provides the desktop components and
theme-switching integration.

## Color palette

| Role | Color |
| --- | --- |
| Background | `#14181e` |
| Foreground | `#e0e5eb` |
| Active / cyan accent | `#00d9ff` |
| Hover / pink accent | `#ff006e` |
| Inactive border | `#293c52` |

These are the primary Hyprland, Rofi, and Waybar accents. Kitty, GTK, and Kvantum
also include their own application-specific palettes.

## Screenshots

| Launcher | Terminal |
| --- | --- |
| ![Rofi launcher](screenshots/rofi.png) | ![Kitty terminal](screenshots/kitty.png) |

| Tiling layout | GTK applications |
| --- | --- |
| ![Tiling layout](screenshots/tileview.png) | ![GTK applications](screenshots/gtkview.png) |

![Waybar](screenshots/waybar.png)

## Repository layout

```text
Configs/.config/hyde/themes/CosmicJellyfish/
├── gtk-4.0/           GTK 4 color overrides
├── kvantum/           Qt theme files
├── wallpapers/        Bundled wallpaper
├── *.theme            HyDE application templates
├── theme.dcol         Wallbash color definitions
└── wall.set           Relative link to the default wallpaper
Source/arcs/           GTK theme archive consumed by HyDE
screenshots/           README previews
scripts/               Installation, export, and validation utilities
justfile               Optional task shortcuts
restore_cfg.lst        HyDE restore manifest
LICENSE                MIT license for original project contributions
```

`Configs/`, `Source/`, and `restore_cfg.lst` follow the HyDE theme package layout.
Generated reference files go into ignored `refs/`.

## Development

Validate package files, template headers, the wallpaper link, and the GTK archive:

```bash
python3 scripts/check.py
bash -n scripts/theme.sh
# Or run both checks:
just check
```

Export available configuration from your current desktop for reference:

```bash
bash scripts/theme.sh export
# Equivalent: just gen-all
```

The export includes GTK 4 CSS when available and reports missing optional files.
Review files in `refs/` before copying changes into the packaged theme. Configuration
and cache reads respect `XDG_CONFIG_HOME` and `XDG_CACHE_HOME`.

To change the wallpaper, add an image to the theme's `wallpapers/` directory, then:

```bash
bash scripts/theme.sh set-wall
# Equivalent: just set-wall
```

The selector requires `fzf` and creates a relative symlink so the package remains
portable. Keep the first line of each `.theme` template: it tells HyDE where to
apply that file and, where applicable, which reload command to run.

## Troubleshooting

- **Importer not found:** install HyDE and ensure `Hyde` or `hydectl` is on `PATH`,
  or that the legacy theme patcher exists at the path listed in Requirements.
- **Import fails:** inspect the importer's output and confirm that your installed
  HyDE version supports its theme-import command.
- **Wallpaper missing:** run `python3 scripts/check.py`; `wall.set` must resolve
  to a bundled image, not an absolute path from another machine.
- **Icons missing:** install Papirus-Dark through your distribution's package manager.
- **Changes do not appear:** re-import the theme and select it again in HyDE.

## Credits and license

- Theme author: [Yamastio](https://github.com/yamastio).
- Desktop integration: [HyDE Project](https://github.com/HyDE-Project/HyDE).
- GTK theme: [Sweet by EliverLara](https://github.com/EliverLara/Sweet).
- Kitty palette: [Catppuccin](https://github.com/catppuccin/kitty), with upstream
  attribution retained in `kitty.theme`.
- Bundled wallpaper: Cosmic Astronaut Jellyfish; original source and license are
  not documented in this repository.

Original project contributions are licensed under the [MIT License](LICENSE).
Bundled third-party themes and artwork remain subject to their respective licenses;
the project MIT license does not replace those terms.
