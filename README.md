<h1 align="center">
  <img src="logo.svg" alt="dinorice" width="520">
</h1>

<p align="center">
  A GNOME rice for Fedora: macOS-style window buttons, translucent dark title bars,
  a blurred bottom dock and a colorful prompt.
</p>

<p align="center">
  <img alt="Fedora Workstation" src="https://img.shields.io/badge/Fedora-Workstation-FF6B6B?style=flat-square&logo=fedora&logoColor=white">
  <img alt="GNOME 50" src="https://img.shields.io/badge/GNOME-50-FFA502?style=flat-square&logo=gnome&logoColor=white">
  <img alt="Theme: WhiteSur" src="https://img.shields.io/badge/theme-WhiteSur-2ED573?style=flat-square">
  <img alt="Prompt: oh-my-posh" src="https://img.shields.io/badge/prompt-oh--my--posh-1E90FF?style=flat-square">
  <img alt="Editor: Neovim" src="https://img.shields.io/badge/editor-Neovim-A55EEA?style=flat-square&logo=neovim&logoColor=white">
</p>

![dinorice desktop](screenshots/desktop.webp)

<h2><img src="assets/before-after.svg" alt="Before and after" height="40"></h2>

<table>
  <tr>
    <th>Stock Fedora Workstation</th>
    <th>dinorice</th>
  </tr>
  <tr>
    <td><img src="screenshots/before/fedora-39-desktop.webp" alt="Stock Fedora 39 desktop with the Settings app"></td>
    <td><img src="screenshots/desktop.webp" alt="dinorice desktop with the bottom dock"></td>
  </tr>
  <tr>
    <td><img src="screenshots/before/fedora-38-overview.webp" alt="Stock Fedora 38 overview with Firefox and GNOME Terminal"></td>
    <td><img src="screenshots/terminal.webp" alt="Translucent Ptyxis terminal with the oh-my-posh prompt"></td>
  </tr>
</table>

<h2><img src="assets/gallery.svg" alt="Gallery" height="40"></h2>

<table>
  <tr>
    <td width="50%"><img src="screenshots/neovim.webp" alt="Neovide with the snacks file picker"></td>
    <td width="50%"><img src="screenshots/ecosia.webp" alt="Ecosia browser with a teal title bar"></td>
  </tr>
  <tr>
    <td><b>Neovim</b> in Neovide, translucent, with the file picker open.
      Config: <a href="https://github.com/fatratra-png/nvim-config">nvim-config</a>. File names are blurred.</td>
    <td><b>Ecosia</b> with the system title bar, tinted to match its active tab. Tab titles are blurred.</td>
  </tr>
</table>

<h2><img src="assets/what-you-need.svg" alt="What you need" height="40"></h2>

Install these first, then run the installer.

### Themes

| Part | Name | Get it from |
| --- | --- | --- |
| GTK theme | WhiteSur-Dark | [vinceliuice/WhiteSur-gtk-theme](https://github.com/vinceliuice/WhiteSur-gtk-theme): run `./install.sh -c dark -l` (`-l` themes GTK 4 / libadwaita apps too) |
| Icons | WhiteSur-dark | [vinceliuice/WhiteSur-icon-theme](https://github.com/vinceliuice/WhiteSur-icon-theme) |
| Cursors | WhiteSur-cursors | [vinceliuice/WhiteSur-cursors](https://github.com/vinceliuice/WhiteSur-cursors) |

### Fonts

| Used for | Font | Get it from |
| --- | --- | --- |
| Window titles | JetBrains Mono Bold 11 | [jetbrains.com/lp/mono](https://www.jetbrains.com/lp/mono/) |
| Neovim and the prompt icons | JetBrainsMono Nerd Font | [nerdfonts.com](https://www.nerdfonts.com/font-downloads) |
| Interface and terminal | Monospace (your system default) | already installed |

### Extensions

Install them from [extensions.gnome.org](https://extensions.gnome.org) or with the
Extension Manager app. The installer turns on the ones it finds and loads their settings.

| Extension | What it does here |
| --- | --- |
| [Dash to Panel](https://github.com/home-sweet-gnome/dash-to-panel) | The dock at the bottom of the screen |
| [Blur my Shell](https://github.com/aunetx/blur-my-shell) | Blurs the panel, overview and app folders |
| [Just Perfection](https://gitlab.gnome.org/jrahmatzadeh/just-perfection) | Hides the shell elements you don't need |
| [Tint my Shell](https://github.com/pakovm-git/tinted-shell) | Tints the shell to match the wallpaper |
| [User Themes](https://gitlab.gnome.org/GNOME/gnome-shell-extensions) | Lets GNOME Shell load a theme |
| [Apps Menu](https://gitlab.gnome.org/GNOME/gnome-shell-extensions) | An application menu |
| [Desktop Widgets](https://gitlab.com/AndrewZaech/azclock) | Clock widget on the desktop |
| [Caffeine](https://github.com/eonpatapon/gnome-shell-extension-caffeine) | Keeps the screen awake on demand |
| [Color Picker](https://github.com/tuberry/color-picker) | Picks a color anywhere on screen |
| [Gnome Clipboard](https://github.com/foss-desk/gnome-clipboard) | Clipboard history |
| [OSD Volume Number](https://github.com/Deminder/osd-volume-number) | Shows the volume level as a number |
| [Screenshort-cut](https://github.com/pauloimon/gnome-screenshort-cut-extension) | A screenshot button in the panel |

### Apps

- [Ptyxis](https://gitlab.gnome.org/chergert/ptyxis), the default terminal on recent Fedora releases.
- [oh-my-posh](https://ohmyposh.dev) for the prompt.
- Optional: [Neovide](https://neovide.dev) in `~/.local/bin`, for Neovim in its own window. <kbd>Super</kbd> + <kbd>N</kbd> opens it.

<h2><img src="assets/install.svg" alt="Install" height="40"></h2>

```sh
git clone https://github.com/fatratra-png/dinorice
cd dinorice
./install.sh
```

The installer saves your current GNOME settings to `~/.dinorice-backup-<date>/` first. Then it:

- loads the desktop, extension, Ptyxis and keyboard shortcut settings (`gnome/`);
- adds `gtk-4.0/dinorice.css` to your GTK 4 config for the title bars;
- installs the Neovide and Alacritty launchers, which run them through XWayland so GNOME draws their themed title bar;
- adds the Flatpak overrides that let Flatpak apps use the GTK theme;
- copies the prompt to `~/.config/oh-my-posh/`.

Finish with the two steps it prints: add the oh-my-posh line to `~/.bashrc`, then log out and back in.

To restore your old settings: `dconf load /org/gnome/desktop/ < ~/.dinorice-backup-<date>/_org_gnome_desktop_.ini`
(same for the other files in that folder).

<h2><img src="assets/colors.svg" alt="Colors" height="40"></h2>

<img src="assets/palette.svg" alt="Palette: #FF6B6B, #FFA502, #FECA57, #2ED573, #1E90FF, #A55EEA, #102A27, #000000" width="100%">

| Color | Where |
| --- | --- |
| `#FF6B6B` `#FFA502` `#FECA57` `#2ED573` `#1E90FF` `#A55EEA` | Prompt segments: user, path, git, run time, clock, arrow |
| `#102A27` at 85% | Title bars drawn by GNOME (Neovide, Alacritty, Ecosia) |
| `#000000` at 60% | Ptyxis header bar, with the terminal at 85% opacity |
| Yellow | GNOME accent color |

<h2><img src="assets/shortcuts.svg" alt="Keyboard shortcuts" height="40"></h2>

| Keys | Opens |
| --- | --- |
| <kbd>Super</kbd> + <kbd>T</kbd> | Terminal (Ptyxis) |
| <kbd>Super</kbd> + <kbd>N</kbd> | Neovim (Neovide) |
| <kbd>Super</kbd> + <kbd>B</kbd> | Ecosia |
| <kbd>Super</kbd> + <kbd>D</kbd> | Files |
| <kbd>Super</kbd> + <kbd>C</kbd> | VS Code |
| <kbd>Super</kbd> + <kbd>Z</kbd> | Zed |
| <kbd>Super</kbd> + <kbd>I</kbd> | IntelliJ IDEA |

<h2><img src="assets/notes.svg" alt="Notes" height="40"></h2>

- The wallpaper is not included.
- Ecosia only gets the themed title bar if you turn on *Use system title bar and borders* in its settings.
  The included Flatpak override starts it through XWayland, which that needs.
- Dash to Panel stores its layout per monitor. On a different screen it falls back to its defaults, so you may need to set the dock to the bottom again.
- Apps run through XWayland can look slightly blurry with fractional scaling (125%, 150%).

<h2><img src="assets/credits.svg" alt="Credits" height="40"></h2>

"Before" screenshots by the Fedora Project, from Wikimedia Commons:
[Fedora Workstation 39 Desktop](https://commons.wikimedia.org/wiki/File:Fedora_Workstation_39_Desktop_English.png) (GPL) and
[Fedora Workstation 38 Desktop](https://commons.wikimedia.org/wiki/File:Fedora_Workstation_38_Desktop_English.png) (CC BY-SA 4.0).
