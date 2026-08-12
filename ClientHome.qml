import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
Rectangle
{
    id: mainrect
    width: 350
    height: 350
    border.color: "#a9a9a9"
    radius: 5
    anchors.centerIn: parent

    Connections {
        target: tcpClient
        function onMessageChanged() {
            if (tcpClient.message === "Disconnected")
                pageloader.source = "ClientChat.qml"
        }
    }

    Item
    {
        width: parent.width
        height: 70
        RowLayout
        {
            id: header
            anchors.left: parent.left
            anchors.leftMargin: 10
            anchors.top: parent.top
            anchors.topMargin: 5
            spacing: 5
            ColumnLayout
            {
                Label { text: "Ip Address"; color: "black" }
                Text { text: tcpClient ? tcpClient.ipaddress : "0.0.0.0" }
            }
            ColumnLayout
            {
                Label { text: "Port"; color: "black" }
                Text { text: tcpClient ? tcpClient.portNumber : "0000" }
            }
            Rectangle
            {
                height: 30
                width: 80
                border.color: "blue"
                Text
                {
                    anchors.centerIn: parent
                    text: tcpClient ? tcpClient.message : ""
                }
            }
            Button
            {
                text: "Chat"
                enabled: tcpClient.message === "Connected"
                background: Rectangle
                {
                    width: 40
                    height: 30
                    radius: 2
                    color: parent.enabled ? "blue" : "#b0b0b0"
                }
                onClicked: pageloader.source = "ChatUi.qml"
            }
            Button
            {
                text:"Disconnect"
                background: Rectangle
                {
                    width: 50
                    height: 30
                    radius: 2
                    color:"blue"
                }
                onClicked: tcpClient.disconnectFromServer()
            }
        }
        Rectangle
        {
            width: mainrect.width
            height: 2
            anchors.top: header.bottom
            anchors.topMargin: 1
            color: "#a9a9a9"
        }
    }
}
