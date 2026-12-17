#!/usr/bin/env bash
# dinorice installer: applies the GNOME settings, GTK overrides, launchers and prompt.
# Install the themes, fonts and extensions listed in the README first.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
backup="$HOME/.dinorice-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup"

for dir in /org/gnome/desktop/ /org/gnome/shell/extensions/ /org/gnome/Ptyxis/ /org/gnome/settings-daemon/plugins/media-keys/; do
  dconf dump "$dir" > "$backup/$(echo "$dir" | tr / _).ini"
done
echo "Current GNOME settings saved to $backup"

dconf load /org/gnome/desktop/ < "$here/gnome/desktop.ini"
dconf load /org/gnome/shell/extensions/ < "$here/gnome/extensions.ini"
dconf load /org/gnome/Ptyxis/ < "$here/gnome/ptyxis.ini"
sed "s|@HOME@|$HOME|g" "$here/gnome/keybindings.ini" | dconf load /org/gnome/settings-daemon/plugins/media-keys/

while read -r uuid; do
  gnome-extensions enable "$uuid" 2>/dev/null || echo "Not installed, skipped: $uuid"
done < "$here/gnome/extensions.txt"

gtk="$HOME/.config/gtk-4.0"
mkdir -p "$gtk"
cp "$here/gtk-4.0/dinorice.css" "$gtk/"
grep -qs "@import 'dinorice.css';" "$gtk/gtk.css" || echo "@import 'dinorice.css';" >> "$gtk/gtk.css"

apps="$HOME/.local/share/applications"
mkdir -p "$apps"
for f in "$here"/applications/*.desktop; do
  sed "s|@HOME@|$HOME|g" "$f" > "$apps/$(basename "$f")"
done

if command -v flatpak > /dev/null; then
  overrides="$HOME/.local/share/flatpak/overrides"
  mkdir -p "$overrides"
  for f in "$here"/flatpak/*; do
    [ -e "$overrides/$(basename "$f")" ] && cp "$overrides/$(basename "$f")" "$backup/"
    cp "$f" "$overrides/"
  done
fi

mkdir -p "$HOME/.config/oh-my-posh"
cp "$here/oh-my-posh/dinorice.omp.json" "$HOME/.config/oh-my-posh/"

cat <<'EOF'
Done. Two manual steps:
  1. Add this line to ~/.bashrc for the prompt:
     eval "$(oh-my-posh init bash --config ~/.config/oh-my-posh/dinorice.omp.json)"
  2. Log out and back in so GNOME Shell reloads the extensions and title bars.
EOF
