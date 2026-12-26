import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland

SessionLock {
  lockOnLaunch: true
  unlockOnDestroy: true

  Rectangle {
    anchors.fill: parent
    color: "#000000"

    Column {
      anchors.centerIn: parent
      spacing: 20

      Text {
        text: Qt.formatTime(new Date(), "HH:mm")
        font.pixelSize: 96
        color: "white"
        anchors.horizontalCenter: parent.horizontalCenter
      }

      TextField {
        id: passwordField
        width: 300
        height: 50
        echoMode: TextInput.Password
        placeholderText: "Password"
        font.pixelSize: 24
        color: "white"
        background: Rectangle {
          color: "#222222"
          border.color: "#444444"
          radius: 8
        }
        anchors.horizontalCenter: parent.horizontalCenter
        focus: true

        Keys.onReturnPressed: {
          // Здесь проверка пароля через PAM или вызов внешней команды
          if (text === "ваш_пароль") {
            SessionLock.unlock()
          } else {
            text = ""
          }
        }
      }
    }
  }
}