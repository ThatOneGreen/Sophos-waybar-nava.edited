# dotfiles

Hyprland dotfiles featuring Waybar, SwayNC, and Cava.

Forked from [DerAnsari/hyprland-dots](https://github.com/DerAnsari/hyprland-dots) (Sophos Hyprland rice).

## Features

- **Waybar** — custom modules with toggleable Cava visualizer in the centre
- **SwayNC** — notification center with quick-action buttons
- **Workspaces** — 1-9 and 0 (workspace 10), window-follow on move
- **Cava** — audio visualizer that replaces the active window title on click
- **Power profile, clipboard menu, bluetooth status**

## Structure

```
config/
├── waybar/
│   ├── config               # Waybar layout and modules
│   ├── style.css            # Styling
│   └── scripts/
│       ├── cava_wrapper.sh   # Cava output formatter
│       ├── cava_toggle.sh    # Toggles Cava on/off
│       ├── centre_module.sh  # Shows window title or Cava
│       └── window_title.sh   # Gets focused window title
├── swaync/
│   └── config.json          # Notification center config
└── hypr/
    └── bind.conf            # Keybindings
```

## Usage

1. Copy `config/` contents to `~/.config/`
2. Restart Waybar and SwayNC:
   ```
   pkill waybar && waybar &
   swaync-client --reload-config
   ```
3. `Super + 1-0` to switch workspaces
4. `Super + Shift + 1-0` to move window and follow
5. Click the centre module (window title) to toggle Cava visualizer
6. First button in SwayNC panel also toggles Cava

## Dependencies

- `waybar`, `swaync`, `hyprland`
- `cava` (for the audio visualizer)
- `jq` (for window title)
- `pulseaudio`/`pipewire` (for audio)
