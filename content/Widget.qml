pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import Ryoku.PluginKit.Singletons

Item {
    id: root
    property var pluginApi
    property var screen
    property bool active: false
    property string density: "glyph"
    property real s: 1
    property real widthBudget: 220
    readonly property var service: pluginApi ? pluginApi.mainInstance : null

    implicitWidth: Math.min(row.implicitWidth + 18 * s, widthBudget > 0 ? widthBudget : 220)
    implicitHeight: 28 * s

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 4 * root.s
        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: "keyboard"
            font.family: "Material Symbols Rounded"
            font.pixelSize: 15 * root.s
            color: Theme.accent
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: root.service && root.service.label ? root.service.label : "…"
            color: Theme.accent
            font.family: Theme.mono
            font.pixelSize: 12 * root.s
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        enabled: !!root.service && root.service.switchable
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        onClicked: mouse => {
            if (mouse.button === Qt.LeftButton) root.service.cycle();
            else root.service.openSettings();
        }
    }

    ToolTip {
        visible: mouseArea.containsMouse
        delay: 500
        text: "Left click: switch keyboard layout\nRight click: keyboard settings"
    }
}
