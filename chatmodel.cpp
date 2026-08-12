#include "chatmodel.h"

ChatModel::ChatModel(QObject *parent):QAbstractListModel(parent) {}


int ChatModel::rowCount(const QModelIndex &parent) const
{
    if(parent.isValid())
        return 0;
    return m_message.size();
}

QVariant ChatModel::data(const QModelIndex &index, int role) const
{
    if(!index.isValid() || index.row() < 0 || index.row() >= m_message.size())
        return QVariant();
    const ChatMessage &msg = m_message.at(index.row());
    switch(role)
    {
    case SenderRole:return msg.sender;
    case TimesRole:return msg.timestamp;
    case IsSystemRole:return msg.isSystem;
    case IsOwnRole:return msg.isOwn;
    case TextRole:return msg.text;
    default: return QVariant();
    }
}

QHash<int, QByteArray> ChatModel::roleNames() const
{
    return{
        {SenderRole,"sender"},
        {TextRole,"text"},
        {IsSystemRole,"issystem"},
        {IsOwnRole,"isown"},
        {TimesRole,"time"}

    };
}



void ChatModel::addMessage(const QString &sender, const QString &text, const QString &timestamp, bool isOwn, bool isSystem)
{
    beginInsertRows(QModelIndex(), m_message.size(),m_message.size());
    m_message.append({sender,text,timestamp,isOwn,isSystem});
    endInsertRows();
}



void ChatModel::clear()
{
    beginResetModel();
    m_message.clear();
    endResetModel();
}

