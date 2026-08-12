//clientui
import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
Rectangle
{
    width: 300
    height: 350
    border.color: "#a9a9a9"
    radius: 5
    anchors.centerIn: parent
    Connections {
        target: tcpClient
        function onMessageChanged() {
            if (tcpClient.message === "Connected")
                pageloader.source = "ClientHome.qml"   // ← was ChatUi.qml
        }
    }
    Component.onCompleted: {
        if (tcpClient.message === "Connected") {
            pageloader.source = "ClientHome.qml"       // ← was ChatUi.qml
        }
    }
    Item
    {
        width: parent.width
        height: 70

        TextField {
            id: ip
            width: 125
            height: 36
            text:tcpClient ? tcpClient.ipaddress : ""
            anchors.top: parent.top
            anchors.topMargin: 5
            anchors.left: parent.left
            anchors.leftMargin: 10
            color: "black"
            placeholderTextColor: "#808080"
            placeholderText: "Enter IP"

            background: Rectangle {
                radius: 2
                color: "transparent"
                border.color: "blue"
                border.width: 1
            }
        }
        TextField
        {
            id:port
            width: 125
            text: tcpClient ? tcpClient.portNumber : ""
            height: 36
            anchors.top: parent.top
            anchors.topMargin: 5
            anchors.right: parent.right
            anchors.rightMargin: 10
            color: "black"
            placeholderTextColor: "#808080"
            placeholderText: "Enter port"
            background: Rectangle {
                radius: 2
                color: "transparent"
                border.color: "blue"
                border.width: 1
            }
        }
        Button
        {
            text:"Connect"
            anchors.top: ip.bottom
            anchors.topMargin: 10
            anchors.horizontalCenter: parent.horizontalCenter
            enabled: ip.text.trim().length > 0 && port.text.trim().length > 0
            background: Rectangle
            {
                width:70
                height:30
                radius:2
                color: parent.enabled ? "blue" : "#b0b0b0"
            }
            onClicked: {

                tcpClient.ipaddress = ip.text
                tcpClient.portNumber = port.text
                // message.visible = true
                console.log("ip: ",ip.text,"port:",port.text)
                tcpClient.connectToServer()
                // if(tcpClient.message === "Connected")
                // pageloader.source="ChatUi.qml"
            }
        }
    }
}
