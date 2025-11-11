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

        // Open File button
        ToolButton {
            action: actions.openAction
            display: AbstractButton.IconOnly
            icon.source: "icons/folder-videos.svg"  // Updated path
            ToolTip.text: actions.openAction.text
            ToolTip.visible: hovered
        }

        // Play button
        ToolButton {
            action: actions.playAction
            display: AbstractButton.IconOnly
            icon.source: "icons/media-playback-start.svg"  // Updated path
            ToolTip.text: actions.playAction.text
            ToolTip.visible: hovered
        }

        // Pause button
        ToolButton {
            action: actions.pauseAction
            display: AbstractButton.IconOnly
            icon.source: "icons/media-playback-pause.svg"  // Updated path
            ToolTip.text: actions.pauseAction.text
            ToolTip.visible: hovered
        }

        // Stop button
        ToolButton {
            action: actions.stopAction
            display: AbstractButton.IconOnly
            icon.source: "icons/media-playback-stop.svg"  // Updated path
            ToolTip.text: actions.stopAction.text
            ToolTip.visible: hovered
        }
        
        // Exit button
        ToolButton {
            action: actions.exitAction
            display: AbstractButton.TextOnly
            ToolTip.text: actions.exitAction.text
            ToolTip.visible: hovered
        }
    }
}

