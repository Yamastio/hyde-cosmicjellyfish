set shell := ["bash", "-euo", "pipefail", "-c"]

default:
    @just --list

# Import the theme using the installed HyDE tooling.
install:
    bash scripts/theme.sh install

# Check the theme package without changing desktop configuration.
check:
    python3 scripts/check.py
    bash -n scripts/theme.sh

# Export the active desktop configuration into ignored refs/.
gen-all:
    bash scripts/theme.sh export

# Select a bundled wallpaper (requires fzf).
set-wall:
    bash scripts/theme.sh set-wall
