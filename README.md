# Keyboard Layout for Ryoku

A keyboard layout widget for **Ryoku QS Bar** that switches between your
**primary (main)** and **secondary** keyboard layouts. Tested on Hyprland.

![Keyboard layout widget](assets/preview-widget.png)

- **Left click** switches between your primary and secondary keyboard layouts.
- **Right click** opens **Ryoku Hub → Input**.
- Displays the active keyboard layout and updates when you switch layouts
  using a keyboard shortcut.
- Icon and text follow the active theme's **accent / primary** color.
- Receives live keyboard state from Ryoku; no polling or extra background daemon.

## Requirements

Ryoku with QS Bar, Quickshell, `Ryoku.PluginKit`, and the `ryoku` and
`ryoku-shell` commands. The active window-manager provider must support
`keyboardLayoutSwitch`. Tested with Ryoku 1.1.0 and Hyprland 0.57.2.

Configure your primary and secondary keyboard layouts first in
**Ryoku Hub → Input**. The widget uses the layouts you have configured.
For example, English and Persian (`us` and `ir`) are one possible pair;
the plugin is not limited to those languages.

With two configured layouts, each click switches to the other layout.
If you configure more than two, each click advances to the next layout in
the configured order. The widget does not change your keyboard configuration.

## Install

```bash
ryoku plugin add https://github.com/AmirHosseinKarimi/ryoku-keyboard-layout --bar --yes
```

The widget appears on QS Bar and under **QS Bar Settings → Community** as
**Keyboard Layout**. It is an independent community plugin.

To replace the built-in layout indicator without showing it twice:

```bash
ryoku-shell bar move click-layout --section right --before layout
ryoku-shell bar hide layout
```

## Uninstall

```bash
ryoku plugin remove click-layout
ryoku-shell bar show layout
```

## Permissions and behavior

The service reads keyboard state and the `keyboardLayoutSwitch` capability
from the local Ryoku daemon's `subscribe wm` socket topic. On explicit clicks,
it runs these commands with argument arrays:

```text
ryoku wm act keyboard.cycleLayout
ryoku-shell hub open input
```

The plugin has no network access, privileged commands, or file writes. It
does not call compositor-specific IPC. Left click deliberately switches the
layout directly, rather than opening a plugin panel.

## Development

```bash
git clone https://github.com/AmirHosseinKarimi/ryoku-keyboard-layout.git click-layout
cd click-layout
ryoku plugin validate .
ryoku plugin add . --bar --yes
```

`service/Main.qml` owns keyboard state and actions; `content/Widget.qml` is the
bar view. Plugin ID: `click-layout`. Version: **0.1.1**.

Validated with the Ryoku plugin validator (zero blocking findings or warnings).
Switching between a configured primary and secondary layout was tested against
a live Hyprland session. The preview is captured from the running QS Bar.

## License

MIT © 2026 Amir Hossein Karimi.
