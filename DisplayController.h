#pragma once

#include <QObject>
#include <QtQml/qqmlregistration.h>

// Keyboard and future control-panel commands use this same C++ object.
class DisplayController : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("The application supplies displayController")
    Q_PROPERTY(State state READ state NOTIFY stateChanged)

public:
    enum State { NextStop, ExitFor, Arrival, Announcement, Unavailable };
    Q_ENUM(State)

    explicit DisplayController(QObject *parent = nullptr) : QObject(parent) {}

    State state() const { return m_state; }

    Q_INVOKABLE void selectState(State state)
    {
        if (m_state == state)
            return;
        // Temporary messages remember the most recently selected normal screen.
        if (state == NextStop || state == ExitFor || state == Arrival)
            m_returnState = state;
        m_state = state;
        emit stateChanged();
    }

    Q_INVOKABLE void dismissMessage()
    {
        if (m_state == Announcement || m_state == Unavailable)
            selectState(m_returnState);
    }

signals:
    void stateChanged();

private:
    State m_state = NextStop;
    State m_returnState = NextStop;
};
