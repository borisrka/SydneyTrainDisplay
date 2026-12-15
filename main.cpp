#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QUrl>
#include "ScreenshotSaver.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    ScreenshotSaver screenshotSaver;
    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("screenshotSaver", &screenshotSaver);
    engine.rootContext()->setContextProperty("referencePhotoUrl", QUrl::fromLocalFile(QStringLiteral(REFERENCE_PHOTO)));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed, &app,
                     [] { QCoreApplication::exit(-1); }, Qt::QueuedConnection);
    engine.loadFromModule("SydneyTrainDisplay", "Main");
    return app.exec();
}
