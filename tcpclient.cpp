#include "tcpclient.h"

TcpClient::TcpClient(QObject *parent)
    : QObject{parent}
{
    connect(&m_socket, &QTcpSocket::connected,this, &TcpClient::onConnected);
    connect(&m_socket, &QTcpSocket::disconnected, this, &TcpClient::onDisconnected);
    connect(&m_socket, &QTcpSocket::readyRead,this, &TcpClient::onReadyRead);
    connect(&m_socket,&QTcpSocket::errorOccurred,this,&TcpClient::onErrorOccurred);
}

void TcpClient::sendMessage(const QString &message)
{
    const QString trimmedMessage = message.trimmed();
    if (trimmedMessage.isEmpty())
        return;

    m_socket.write((message+'\n').toUtf8());
    m_socket.flush();
    m_chatModel.addMessage("Client", trimmedMessage, currentTimestamp(), true);

}

void TcpClient::connectToServer()
{
    m_socket.connectToHost(m_ipAddress, m_port.toUShort());
}

void TcpClient::onConnected()
{
    qDebug() << "Connected to Server";
    setMessage("Connected");
    sendMessage("hello server");
}

void TcpClient::onReadyRead()
{
    QByteArray incoming = m_socket.readAll();
    qDebug() << incoming;
    m_buffer += incoming;

    while (m_buffer.contains('\n')) {
        int idx = m_buffer.indexOf('\n');
        QByteArray line = m_buffer.left(idx);
        m_buffer.remove(0, idx + 1);
        const QString clientText = QString::fromUtf8(line).trimmed();
        if (clientText.isEmpty())
            continue;
        qDebug() << "Server Received:" << clientText;
        m_chatModel.addMessage("Server", clientText, currentTimestamp(), false);
    }
}

void TcpClient::onDisconnected()
{
    qDebug() << "Disconnected from server";
    setMessage("Disconnected");
}
void TcpClient::onErrorOccurred(QAbstractSocket::SocketError)
{
    qDebug() << "Error :" << m_socket.errorString();
    setMessage("Disconnected");
}

void TcpClient::disconnectFromServer()
{
    m_socket.disconnectFromHost();
}

ChatModel *TcpClient::chatModel()
{
    return &m_chatModel;
}

void TcpClient::setMessage(QString newMessage)
{
    if(m_message != newMessage)
    {
        m_message = newMessage;
        emit messageChanged();
    }
}

void TcpClient::setipaddress(QString newip)
{
    if (m_ipAddress != newip) {
        m_ipAddress = newip;
        emit ipaddressChanged();
    }
}

void TcpClient::setPortNumber(QString newPort)
{
    if(m_port != newPort)
    {
        m_port = newPort;
        emit portNumberChanged();
    }
}

QString TcpClient::getipaddress()
{
    return m_ipAddress;
}

QString TcpClient::getPortNumber()
{
    return m_port;
}

QString TcpClient::getMessage()
{
    return m_message;
}

QString TcpClient::currentTimestamp() const
{
    return QDateTime::currentDateTime().toString("hh:mm:ss");

}
