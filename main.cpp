#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QUrl>
#include "ScreenshotSaver.h"
#include "Clock.h"
#include "DisplayController.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    ScreenshotSaver screenshotSaver;
    Clock clock;
    DisplayController displayController;
    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("screenshotSaver", &screenshotSaver);
    engine.rootContext()->setContextProperty("referencePhotoUrl", QUrl::fromLocalFile(QStringLiteral(REFERENCE_PHOTO)));
    const QString localFontPath = QStringLiteral(NEW_FRANK_FONT_FILE);
    engine.rootContext()->setContextProperty("localFontUrl", localFontPath.isEmpty() ? QUrl() : QUrl::fromLocalFile(localFontPath));
    engine.rootContext()->setContextProperty("displayClock", &clock);
    engine.rootContext()->setContextProperty("displayController", &displayController);
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed, &app,
                     [] { QCoreApplication::exit(-1); }, Qt::QueuedConnection);
    engine.loadFromModule("SydneyTrainDisplay", "Main");
    return app.exec();
}
