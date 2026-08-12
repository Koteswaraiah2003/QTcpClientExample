
//ChatUi
import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
Rectangle
{
    id:mainrect
    width: 300
    height: 350
    border.color: "#a9a9a9"
    radius: 5
    anchors.centerIn: parent

    Item {
        id: headerItem
        width: parent.width
        height: 70
        RowLayout
        {
            id:header
            anchors.left: parent.left
            anchors.leftMargin: 10
            anchors.top: parent.top
            anchors.topMargin: 5
            spacing: 25
            ColumnLayout
            {
                Label
                {
                    text: "Ip Address"
                    color: "black"
                }
                Text
                {
                    text: tcpClient ? tcpClient.ipaddress : "0.0.0.0"
                }
            }
            ColumnLayout
            {
                Label {
                    text: "Port"
                    color: "black"
                }
                Text {
                    text: tcpClient ? tcpClient.portNumber : "0000"
                }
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
        }
        Rectangle
        {
            id:straightline
            width: mainrect.width
            height: 2
            anchors.top: header.bottom
            anchors.topMargin: 1
            color: "#a9a9a9"
        }
    }
    ListView
    {
        id: chatList
        width: parent.width

        anchors.top: headerItem.bottom
        anchors.topMargin: 5

        anchors.bottom: inputRow.top
        anchors.bottomMargin: 5
        anchors.leftMargin: 8
        anchors.rightMargin: 8
        clip: true
        spacing: 6
        model: tcpClient ? tcpClient.chatModel : null
        onCountChanged: Qt.callLater(chatList.positionViewAtEnd)
        delegate: Rectangle
        {
            width: chatList.width
            height: bubble.height + 4
            // color:"blue"
            Rectangle
            {
                id: bubble
                radius: 8
                color: issystem ? "#e0e0e0" : (isown ? "#2979ff" : "#e5e5ea")
                width: Math.min(chatList.width * 0.75, Math.max(msgText.implicitWidth, senderText.visible ? senderText.implicitWidth : 0) + 20)
                height: msgText.implicitHeight + (senderText.visible ? senderText.implicitHeight : 0) + 16
                anchors.horizontalCenter: issystem ? parent.horizontalCenter : undefined
                anchors.right: (!issystem && isown) ? parent.right : undefined
                anchors.left: (!issystem && !isown) ? parent.left :undefined

                anchors.rightMargin: 2
                anchors.leftMargin: 2

                Column
                {
                    anchors.fill: parent
                    anchors.margins: 8
                    spacing: 2

                    Text
                    {
                        id: senderText
                        visible: !issystem
                        text: sender
                        font.pixelSize: 10
                        color: isown ? "#dfe9ff" : "#555555"
                    }
                    Text
                    {
                        id: msgText
                        text: issystem ? (sender + " — " + model.text) : model.text
                        wrapMode: Text.Wrap
                        width: bubble.width - 16
                        color: issystem ? "#666666" : (isown ? "white" : "black")
                        font.italic: issystem
                        font.pixelSize: issystem ? 11 : 13
                    }
                }
            }
        }
    }
    RowLayout
    {
        id: inputRow
        width: parent.width
        height: 50
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        anchors.bottomMargin: 5
        spacing: 8
        TextField
        {
            id:messagefield
            Layout.fillWidth: true
            Layout.preferredHeight: 36
            color: "black"
            placeholderTextColor: "#808080"
            placeholderText: "Type Message"
            background: Rectangle {
                radius: 2
                color: "transparent"
                border.color: "blue"
                border.width: 1
            }
        }
        Button
        {
            id:send
            text:"Send"
            enabled: messagefield.text.trim().length > 0
            background: Rectangle
            {
                implicitWidth: 50
                implicitHeight: 30
                radius:2
                color: parent.enabled ? "blue" : "#b0b0b0"
            }
            onClicked:
            {
                tcpClient.sendMessage(messagefield.text)
                messagefield.clear()
            }
        }
        Button
        {
            id:back
            text:"Back"
            background: Rectangle
            {
                implicitWidth: 50
                implicitHeight: 30
                radius:2
                color: parent.enabled ? "blue" : "#b0b0b0"
            }
            onClicked:
            {
                pageloader.source = "ClientHome.qml"
            }
        }
    }
}
