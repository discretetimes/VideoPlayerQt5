// src/qml/Footer.qml
import QtQuick 2.15
import QtQuick.Controls 2.15

ToolBar {
    id: toolBar

    // This property will be set from main.qml
    property Actions actions

    // Center the controls in the toolbar
    Row {
        anchors.centerIn: parent
        spacing: 10

        ToolButton {
            action: actions.openAction
            display: AbstractButton.IconOnly
            ToolTip.text: actions.openAction.text
            ToolTip.visible: hovered
        }

        ToolButton {
            action: actions.playAction
        }
        ToolButton {
            action: actions.pauseAction
        }
        ToolButton {
            action: actions.stopAction
        }
    }
}
