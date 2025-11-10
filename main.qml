import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Dialogs 1.3
import QtMultimedia 5.15
// import Qt.labs.platform 1.1  // For native MenuBar (optional, fallback to QtQuick.Controls)

ApplicationWindow {
    id: window
    width: 800
    height: 600
    visible: true
    title: "QML Video Player with QAction (Menu)"

    // Use Qt.labs.platform for native-looking menu on desktop
    menuBar: MenuBar {
        Menu {
            title: qsTr("&File")

            Action {
                text: qsTr("&Open Video...")
                shortcut: StandardKey.Open
                onTriggered: fileDialog.open()
            }

            Action {
                text: qsTr("E&xit")
                shortcut: StandardKey.Quit
                onTriggered: Qt.quit()
            }
        }

        Menu {
            title: qsTr("&Playback")
            Action {
                text: qsTr("&Play")
                enabled: mediaPlayer.source != ""
                onTriggered: mediaPlayer.play()
            }
            Action {
                text: qsTr("&Pause")
                enabled: mediaPlayer.playbackState === MediaPlayer.PlayingState
                onTriggered: mediaPlayer.pause()
            }
            Action {
                text: qsTr("&Stop")
                enabled: mediaPlayer.playbackState !== MediaPlayer.StoppedState
                onTriggered: mediaPlayer.stop()
            }
        }
    }

    // Native file dialog (recommended for desktop)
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

    // MediaPlayer + VideoOutput
    MediaPlayer {
        id: mediaPlayer
        autoPlay: false
        onError: {
            console.error("MediaPlayer Error:", errorString)
            notification.text = "Error: " + errorString
        }
    }

    VideoOutput {
        id: videoOutput
        anchors.fill: parent
        source: mediaPlayer
    }

    // Simple notification overlay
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

    // Fallback: Show message if no video loaded
    Rectangle {
        anchors.fill: parent
        color: "#20000000"
        visible: mediaPlayer.source == ""

        Text {
            anchors.centerIn: parent
            text: "No video loaded\nUse File → Open Video..."
            color: "white"
            font.pixelSize: 24
            horizontalAlignment: Text.AlignHCenter
        }
    }

    // Optional: Mouse control for play/pause
    MouseArea {
        anchors.fill: parent
        enabled: mediaPlayer.source != ""
        onClicked: {
            if (mediaPlayer.playbackState === MediaPlayer.PlayingState)
                mediaPlayer.pause()
            else
                mediaPlayer.play()
        }
    }
}

