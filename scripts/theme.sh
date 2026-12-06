#!/usr/bin/env bash
# Local maintenance commands for the CosmicJellyfish HyDE package.
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
theme=CosmicJellyfish
theme_dir="$root/Configs/.config/hyde/themes/$theme"
config_home=${XDG_CONFIG_HOME:-$HOME/.config}
cache_home=${XDG_CACHE_HOME:-$HOME/.cache}

export_file() {
    local source=$1 destination=$2 header=${3:-}
    if [[ ! -f "$source" ]]; then
        printf 'Skipping missing file: %s\n' "$source" >&2
        return
    fi
    mkdir -p -- "$(dirname -- "$destination")"
    { if [[ -n "$header" ]]; then printf '%s\n' "$header"; fi
      cat -- "$source"
    } > "$destination"
}

case "${1:-}" in
    install)
        python3 "$root/scripts/check.py"
        if command -v Hyde >/dev/null 2>&1; then
            env FORCE_THEME_UPDATE=true Hyde theme import "$theme" "$root"
        elif command -v hydectl >/dev/null 2>&1; then
            hydectl theme import --name "$theme" --url "$root"
        elif [[ -x "$HOME/HyDE/Scripts/themepatcher.sh" ]]; then
            "$HOME/HyDE/Scripts/themepatcher.sh" "$theme" "$root"
        else
            printf 'HyDE importer not found. Install HyDE first.\n' >&2
            exit 1
        fi
        # Some local importers omit Configs; copy only after successful import.
        mkdir -p -- "$config_home/hyde/themes/$theme"
        cp -a -- "$theme_dir/." "$config_home/hyde/themes/$theme/"
        ;;
    set-wall)
        command -v fzf >/dev/null 2>&1 || { echo 'fzf is required.' >&2; exit 1; }
        selected=$(find "$theme_dir/wallpapers" -maxdepth 1 -type f \
            \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) \
            -printf '%f\0' | sort -z | fzf --read0 --print0 | tr -d '\0')
        [[ -n "$selected" ]] || exit 1
        ln -sfn -- "wallpapers/$selected" "$theme_dir/wall.set"
        ;;
    export)
        refs="$root/refs"
        export_file "$cache_home/hyde/wall.dcol" "$refs/theme.dcol"
        export_file "$config_home/hypr/themes/theme.conf" "$refs/hypr.theme" '$HOME/.config/hypr/themes/theme.conf|> $HOME/.config/hypr/themes/colors.conf'
        export_file "$config_home/waybar/theme.css" "$refs/waybar.theme" '$HOME/.config/waybar/theme.css|${scrDir}/wbarconfgen.sh'
        export_file "$config_home/rofi/theme.rasi" "$refs/rofi.theme" '$HOME/.config/rofi/theme.rasi'
        export_file "$config_home/kitty/theme.conf" "$refs/kitty.theme" '$HOME/.config/kitty/theme.conf|killall -SIGUSR1 kitty'
        export_file "$config_home/Kvantum/wallbash/wallbash.svg" "$refs/kvantum/kvantum.theme" '$HOME/.config/Kvantum/wallbash/wallbash.svg'
        export_file "$config_home/Kvantum/wallbash/wallbash.kvconfig" "$refs/kvantum/kvconfig.theme" '$HOME/.config/Kvantum/wallbash/wallbash.kvconfig'
        for css in "$HOME/.themes/Wallbash-Gtk/gtk-4.0/"*.css; do
            [[ -f "$css" ]] || continue
            export_file "$css" "$refs/gtk-4.0/$(basename -- "$css")"
        done
        printf 'Exported available configuration to %s\n' "$refs"
        ;;
    *)
        printf 'Usage: bash scripts/theme.sh {install|set-wall|export}\n' >&2
        exit 2
        ;;
esac
