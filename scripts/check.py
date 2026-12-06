#!/usr/bin/env python3
"""Validate the distributable theme without requiring a running desktop."""

from pathlib import Path
import sys
import tarfile

ROOT = Path(__file__).resolve().parents[1]
THEME = ROOT / "Configs/.config/hyde/themes/CosmicJellyfish"


def main():
    errors = []
    for name in (
        "hypr.theme", "kitty.theme", "rofi.theme", "waybar.theme", "theme.dcol",
        "kvantum/kvantum.theme", "kvantum/kvconfig.theme",
        "gtk-4.0/gtk.css", "gtk-4.0/gtk-dark.css",
    ):
        path = THEME / name
        if not path.is_file() or not path.stat().st_size:
            errors.append(f"Missing or empty theme file: {name}")
        elif name.endswith(".theme") and not path.read_text().startswith("$HOME/"):
            errors.append(f"Missing HyDE destination header: {name}")

    wallpaper = THEME / "wall.set"
    if not wallpaper.is_symlink():
        errors.append("wall.set must be a relative symlink")
    elif wallpaper.readlink().is_absolute() or not wallpaper.is_file():
        errors.append("wall.set must resolve to an existing relative wallpaper")
    elif not wallpaper.resolve().is_relative_to((THEME / "wallpapers").resolve()):
        errors.append("wall.set must point inside wallpapers/")

    try:
        with tarfile.open(ROOT / "Source/arcs/Gtk_Sweet-Dark.tar.xz") as archive:
            if not any(name.startswith("Sweet-Dark/") for name in archive.getnames()):
                errors.append("GTK archive does not contain Sweet-Dark/")
    except (OSError, tarfile.TarError) as exc:
        errors.append(f"Cannot read GTK archive: {exc}")

    for error in errors:
        print(f"ERROR: {error}", file=sys.stderr)
    if errors:
        return 1
    print("Theme package checks passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
