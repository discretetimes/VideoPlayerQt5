// src/qml/Actions.qml
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtMultimedia 5.15

// A non-visual item to hold all application-wide actions
Item {
    id: root

    // We need the mediaPlayer to control its state and check its status
    property MediaPlayer mediaPlayer
    
    // This signal will be used to tell main.qml to open the dialog
    signal openFile()

    // CORRECTED: Removed 'readonly' keyword
    property Action openAction: Action {
        text: qsTr("&Open Video...")
        shortcut: StandardKey.Open
        onTriggered: root.openFile() // Emit the signal
    }

    // CORRECTED: Removed 'readonly' keyword
    property Action exitAction: Action {
        text: qsTr("E&xit")
        shortcut: StandardKey.Quit
        onTriggered: Qt.quit()
    }

    // CORRECTED: Removed 'readonly' keyword
    property Action playAction: Action {
        text: qsTr("&Play")
        enabled: mediaPlayer.source != "" && mediaPlayer.playbackState !== MediaPlayer.PlayingState
        onTriggered: mediaPlayer.play()
    }

    // CORRECTED: Removed 'readonly' keyword
    property Action pauseAction: Action {
        text: qsTr("&Pause")
        enabled: mediaPlayer.playbackState === MediaPlayer.PlayingState
        onTriggered: mediaPlayer.pause()
    }

    // CORRECTED: Removed 'readonly' keyword
    property Action stopAction: Action {
        text: qsTr("&Stop")
        enabled: mediaPlayer.playbackState !== MediaPlayer.StoppedState
        onTriggered: mediaPlayer.stop()
    }
}
