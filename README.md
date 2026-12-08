# Keyboard EN / FA for Ryoku

A clickable keyboard layout widget for **Ryoku QS Bar**, tested on Hyprland.

![Keyboard layout widget](assets/preview-widget.png)

- **Left click** switches to the next configured keyboard layout.
- **Right click** opens **Ryoku Hub → Input**.
- Displays **EN** for English and **FA** for Persian, and updates when you
  switch layouts using a keyboard shortcut.
- Icon and text follow the active theme's **accent / primary** color.
- Receives live keyboard state from Ryoku; no polling or extra background daemon.

## Requirements

Ryoku with QS Bar, Quickshell, `Ryoku.PluginKit`, and the `ryoku` and
`ryoku-shell` commands. The active window-manager provider must support
`keyboardLayoutSwitch`. Tested with Ryoku 1.1.0 and Hyprland 0.57.2.

Configure your keyboard layouts first in **Ryoku Hub → Input**. This widget
cycles your existing layouts; it does not change your keyboard configuration.
For English / Persian, use the `us` and `ir` layouts.

## Install

```bash
ryoku plugin add https://github.com/AmirHosseinKarimi/ryoku-keyboard-layout --bar --yes
```

The widget appears on QS Bar and under **QS Bar Settings → Community** as
**Keyboard EN / FA**. It is an independent community plugin.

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
The widget's left-click behavior was tested against a live Hyprland session:
**EN → FA → EN**. The preview is captured from the running QS Bar.

## License

MIT © 2026 Amir Hossein Karimi.
