// src/qml/Header.qml
import QtQuick 2.15
import QtQuick.Controls 2.15

MenuBar {
    // This property will be set from main.qml
    property Actions actions

    Menu {
        title: qsTr("&File")
        
        // CORRECTED:
        // Use MenuItem components and link them to the actions
        MenuItem {
            action: actions.openAction
        }
        MenuItem {
            action: actions.exitAction
        }
    }

    Menu {
        title: qsTr("&Playback")
        
        // CORRECTED:
        // Use MenuItem components and link them to the actions
        MenuItem {
            action: actions.playAction
        }
        MenuItem {
            action: actions.pauseAction
        }
        MenuItem {
            action: actions.stopAction
        }
    }
}

