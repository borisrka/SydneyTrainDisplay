#pragma once

#include <QObject>
#include <QTime>
#include <QTimer>

class Clock : public QObject
{
    Q_OBJECT
    // NOTIFY tells QML when to re-evaluate bindings that read timeText.
    Q_PROPERTY(QString timeText READ timeText NOTIFY timeTextChanged)

public:
    explicit Clock(QObject *parent = nullptr)
        : QObject(parent), m_timeText(QTime::currentTime().toString("HH:mm"))
    {
        connect(&m_timer, &QTimer::timeout, this, [this] {
            const QString now = QTime::currentTime().toString("HH:mm");
            if (now != m_timeText) {
                m_timeText = now;
                emit timeTextChanged();
            }
        });
        m_timer.start(refreshIntervalMs);
    }

    QString timeText() const { return m_timeText; }

signals:
    void timeTextChanged();

private:
    // Check the system clock every second; display only hours and minutes.
    static constexpr int refreshIntervalMs = 1000;
    QTimer m_timer;
    QString m_timeText;
};
