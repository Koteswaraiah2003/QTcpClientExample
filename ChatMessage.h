#ifndef CHATMESSAGE_H
#define CHATMESSAGE_H
class ChatMessage{
public:
    QString sender;
    QString text;
    QString timestamp;
    bool isOwn;
    bool isSystem;
};
#endif // CHATMESSAGE_H
