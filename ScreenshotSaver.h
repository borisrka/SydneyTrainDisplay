#pragma once

#include <QObject>
#include <QDir>
#include <QImage>
#include <QQuickWindow>
#include <QDebug>

// A small QObject makes window capture callable from QML.
class ScreenshotSaver : public QObject
{
    Q_OBJECT
public:
    explicit ScreenshotSaver(const QString &directory = QStringLiteral(SCREENSHOT_DIRECTORY),
                             QObject *parent = nullptr)
        : QObject(parent), m_directory(directory) {}

    Q_INVOKABLE void save(QQuickWindow *window, const QString &filename)
    {
        const QString path = m_directory.filePath(filename);
        if (!m_directory.mkpath(QStringLiteral(".")) || !window->grabWindow().save(path)) {
            qWarning() << "Could not save screenshot:" << path;
            return;
        }
        qInfo() << "Screenshot saved:" << path;
    }

private:
    QDir m_directory;
};
