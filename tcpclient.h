#ifndef TCPCLIENT_H
#define TCPCLIENT_H

#include <QObject>
#include <QTcpSocket>
#include <QTcpServer>
#include <QDateTime>

#include "chatmodel.h"
class TcpClient : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString ipaddress READ getipaddress WRITE setipaddress NOTIFY ipaddressChanged)
    Q_PROPERTY(QString portNumber READ getPortNumber WRITE setPortNumber NOTIFY portNumberChanged)
    Q_PROPERTY(QString message READ getMessage WRITE setMessage NOTIFY messageChanged)
    Q_PROPERTY(ChatModel* chatModel READ chatModel CONSTANT)

public:
    explicit TcpClient(QObject *parent = nullptr);
    Q_INVOKABLE void sendMessage(const QString &message);
    Q_INVOKABLE void connectToServer();
    Q_INVOKABLE void disconnectFromServer();

    void setipaddress(QString newip);
    void setPortNumber(QString newPort);
    QString getipaddress();
    QString getPortNumber();
    void setMessage(QString newMessage);
    QString getMessage();
    ChatModel* chatModel();

    QString currentTimestamp() const;




signals:
    void ipaddressChanged();
    void portNumberChanged();
    void messageChanged();

private slots:
    void onConnected();
    void onReadyRead();
    void onDisconnected();
    void onErrorOccurred(QAbstractSocket::SocketError socketError);
private:
    QTcpSocket m_socket;
    QByteArray m_buffer;
    ChatModel m_chatModel;
    QString m_ipAddress="",m_port="",m_message;
};

#endif // TCPCLIENT_H
