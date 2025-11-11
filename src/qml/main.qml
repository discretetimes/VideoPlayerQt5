// src/qml/main.qml
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Dialogs 1.3
import QtMultimedia 5.15

import QtQml 2.15

ApplicationWindow {
    id: window
    width: 800
    height: 600
    visible: true
    title: "QML Video Player (Refactored)"

    // --- Core Non-Visual Components ---

    MediaPlayer {
        id: mediaPlayer
        autoPlay: false
        onError: {
            console.error("MediaPlayer Error:", errorString)
            notification.text = "Error: " + errorString
        }
    }

    // Instantiate the single source of truth for actions
    Actions {
        id: playerActions
        mediaPlayer: mediaPlayer // Pass the player to the actions
        onOpenFile: fileDialog.open() // Connect signal to dialog
    }

    // --- Visual Components ---

    // Use the new Header component
    // Open files and control in the footer
    // menuBar: Header {
    //    actions: playerActions // Pass the actions to the header
    // }

    // Use the new Footer component
    footer: Footer {
        actions: playerActions // Pass the *same* actions to the footer
    }

    VideoOutput {
        id: videoOutput
        anchors.fill: parent
        source: mediaPlayer
    }

    // --- Dialogs and Overlays ---

    FileDialog {
        id: fileDialog
        title: "Select a video file"
        folder: StandardPaths.standardLocations(StandardPaths.MoviesLocation)[0]
        nameFilters: [
            "Video files (*.mp4 *.avi *.mkv *.mov *.wmv *.flv *.webm)",
            "All files (*.*)"
        ]
        onAccepted: {
            console.log("Opening:", fileDialog.fileUrl)
            mediaPlayer.source = fileDialog.fileUrl
            mediaPlayer.play()
        }
    }

    // Notification overlay
    Rectangle {
        id: notification
        property alias text: label.text
        anchors.centerIn: parent
        width: label.width + 40
        height: label.height + 20
        color: "#aa000000"
        radius: 10
        visible: text !== ""

        Text {
            id: label
            color: "white"
            font.pixelSize: 16
            anchors.centerIn: parent
        }

        Timer {
            interval: 3000
            running: notification.text !== ""
            onTriggered: notification.text = ""
        }
    }

    // Fallback "No video" message
    Rectangle {
        anchors.fill: parent
        color: "#20000000"
        visible: mediaPlayer.source == ""

        Text {
            anchors.centerIn: parent
            text: "No video loaded\nUse Open File button..."
            color: "white"
            font.pixelSize: 24
            horizontalAlignment: Text.AlignHCenter
        }
    }

    // Optional: Mouse control for play/pause
    // Note: Now anchored to videoOutput to avoid footer
    MouseArea {
        anchors.fill: videoOutput // Changed from 'parent'
        enabled: mediaPlayer.source != ""
        onClicked: {
            if (mediaPlayer.playbackState === MediaPlayer.PlayingState)
                mediaPlayer.pause()
            else
                mediaPlayer.play()
        }
    }
}
