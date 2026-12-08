pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Io

Item {
    id: svc
    property var pluginApi
    property string layout: ""
    property bool switchable: false
    property int seen: -1
    readonly property string socketPath: (Quickshell.env("XDG_RUNTIME_DIR") || "/tmp") + "/ryoku-shell.sock"

    readonly property string label: {
        const value = layout.toLowerCase();
        if (value.indexOf("english") !== -1 || value === "us") return "EN";
        if (value.indexOf("persian") !== -1 || value.indexOf("farsi") !== -1
                || value === "ir" || value === "fa") return "FA";
        const match = layout.match(/\(([^)]+)\)/);
        return match ? match[1].toUpperCase() : layout.toUpperCase();
    }

    function apply(line) {
        let frame;
        try { frame = JSON.parse(line); } catch (e) { return; }
        if (!frame || typeof frame !== "object" || Array.isArray(frame)) return;
        if (frame.caps && typeof frame.caps.keyboardLayoutSwitch === "boolean")
            switchable = frame.caps.keyboardLayoutSwitch;
        const stamp = frame.versions ? frame.versions.keyboard : undefined;
        if (typeof stamp === "number") {
            if (stamp <= seen) return;
            seen = stamp;
        }
        if (typeof frame.keyboardLayout === "string") layout = frame.keyboardLayout;
    }

    function cycle() {
        if (switchable && !cycleProcess.running) cycleProcess.running = true;
    }

    function openSettings() {
        Quickshell.execDetached(["ryoku-shell", "hub", "open", "input"]);
    }

    Process {
        id: cycleProcess
        command: ["ryoku", "wm", "act", "keyboard.cycleLayout"]
    }

    Socket {
        id: subscription
        path: svc.socketPath
        parser: SplitParser { onRead: line => svc.apply(line) }
        Component.onCompleted: connected = true
        onConnectionStateChanged: {
            if (connected) {
                svc.seen = -1;
                write("subscribe wm\n");
                flush();
            } else {
                svc.switchable = false;
                svc.layout = "";
                retry.restart();
            }
        }
    }

    Timer {
        id: retry
        interval: 2000
        onTriggered: subscription.connected = true
    }
}
