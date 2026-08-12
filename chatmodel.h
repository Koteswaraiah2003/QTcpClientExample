#ifndef CHATMODEL_H
#define CHATMODEL_H

#include <QObject>
#include <QAbstractListModel>
#include "ChatMessage.h"
class ChatModel:public QAbstractListModel
{
    Q_OBJECT
    enum Roles{
        SenderRole = Qt::UserRole + 1,
        TextRole,
        TimesRole,
        IsOwnRole,
        IsSystemRole
    };

public:
    ChatModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent) const;
    QVariant data(const QModelIndex &index, int role) const;
    QHash<int, QByteArray> roleNames() const;

    void addMessage(const QString &sender, const QString &text,const QString &timestamp, bool isOwn, bool isSystem = false);
    Q_INVOKABLE void clear();
private:
    QList<ChatMessage> m_message;

};

#endif // CHATMODEL_H
