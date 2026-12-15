#include <QGuiApplication>
#include <QQmlComponent>
#include <QQmlContext>
#include <QQmlEngine>
#include <QQuickItem>
#include <QQuickWindow>
#include <QFile>
#include <QImage>
#include <QTemporaryDir>
#include <QElapsedTimer>
#include <QTest>
#include "ScreenshotSaver.h"
#if CHECKPOINT_INDEX >= 4
#include "Clock.h"
#endif
#if CHECKPOINT_INDEX >= 6
#include "DisplayController.h"
#endif

// Exercise real QML and C++ helpers; normal runs capture into a temporary folder.
int main(int argc, char **argv)
{
    QGuiApplication app(argc, argv);
    QTemporaryDir temporary;
    const QString sourceDirectory = QStringLiteral(TEST_SOURCE_DIRECTORY);
    const bool capture = app.arguments().contains("--capture");
    const QString outputDirectory = capture ? sourceDirectory + "/screenshots" : temporary.path();
    ScreenshotSaver screenshotSaver(outputDirectory);
#if CHECKPOINT_INDEX >= 4
    Clock clock;
#endif
#if CHECKPOINT_INDEX >= 6
    DisplayController controller;
    qmlRegisterUncreatableType<DisplayController>(
        "SydneyTrainDisplay", 1, 0, "DisplayController", "Provided by application");
#endif
    QQmlEngine engine;
    engine.rootContext()->setContextProperty("screenshotSaver", &screenshotSaver);
    engine.rootContext()->setContextProperty("referencePhotoUrl",
        QUrl::fromLocalFile(sourceDirectory + "/reference/next-stop.jpg"));
    engine.rootContext()->setContextProperty("localFontUrl", QUrl());
#if CHECKPOINT_INDEX >= 4
    engine.rootContext()->setContextProperty("displayClock", &clock);
#endif
#if CHECKPOINT_INDEX >= 6
    engine.rootContext()->setContextProperty("displayController", &controller);
#endif
    QFile source(sourceDirectory + "/Main.qml");
    if (!source.open(QIODevice::ReadOnly))
        return 1;
    QByteArray qml = source.readAll();
#if CHECKPOINT_INDEX >= 6
    qml.prepend("import SydneyTrainDisplay 1.0\n");
#endif
    QQmlComponent component(&engine);
    component.setData(qml, QUrl::fromLocalFile(source.fileName()));
    QScopedPointer<QObject> root(component.create());
    if (!root) {
        qCritical() << component.errors();
        return 2;
    }
    auto window = qobject_cast<QQuickWindow *>(root.data());
    window->requestActivate();
    if (!QTest::qWaitForWindowActive(window, 3000))
        return 3;
    QTest::qWait(150);
    bool passed = true;
    auto check = [&](bool ok, const char *description) {
        qInfo() << (ok ? "PASS" : "FAIL") << description;
        passed &= ok;
    };
    auto key = [&](Qt::Key keyCode) {
        window->requestActivate();
        check(QTest::qWaitForWindowActive(window, 1000), "preview is active before key press");
        QTest::keyClick(window, keyCode);
        QTest::qWait(80);
    };
    auto visible = [&](const char *name) {
        auto item = root->findChild<QQuickItem *>(name);
        return item && item->isVisible();
    };
    auto screenshot = [&] {
        const QString filename = root->property("screenshotFilename").toString();
        key(Qt::Key_S);
        const QImage image(outputDirectory + "/" + filename);
        check(!image.isNull(), "S saved a readable window screenshot");
        if (!image.isNull())
            check(image.width() >= window->width() && image.height() >= window->height(),
                  "screenshot covers the logical preview");
    };
#if CHECKPOINT_INDEX >= 1
    key(Qt::Key_R);
    check(root->property("referenceVisible").toBool(), "R enables reference");
#if CHECKPOINT_INDEX != 1
    key(Qt::Key_R);
#endif
#endif
#if CHECKPOINT_INDEX >= 3
    auto station = root->findChild<QQuickItem *>("stationName");
    for (const QString &name : {"Bondi Junction", "Wolli Creek"}) {
        station->setProperty("text", name);
        QTest::qWait(30);
        check(station->property("contentWidth").toDouble() <= station->width()
              && station->property("contentHeight").toDouble() <= station->height(),
              "long station name fits the rendered main area");
    }
    station->setProperty("text", "Edgecliff");
#endif
#if CHECKPOINT_INDEX >= 4
    auto clockLabel = root->findChild<QObject *>("clockText");
    check(clockLabel->property("text").toString() == "Time now " + clock.timeText(),
          "QML clock reads the C++ clock");
    if (app.arguments().contains("--clock-rollover")) {
        const QString before = clock.timeText();
        QElapsedTimer elapsed;
        elapsed.start();
        while (clock.timeText() == before && elapsed.elapsed() < 65000)
            QTest::qWait(50);
        check(clock.timeText() != before, "system minute rollover reached the C++ property");
        check(clockLabel->property("text").toString() == "Time now " + clock.timeText(),
              "minute rollover reached the QML binding");
        return passed ? 0 : 4;
    }
#endif
#if CHECKPOINT_INDEX >= 5
    auto rows = root->findChild<QObject *>("scrollingRows");
    const double firstY = rows->property("y").toDouble();
    QTest::qWait(200);
    check(rows->property("y").toDouble() < firstY, "station rows move upward");
#endif
#if CHECKPOINT_INDEX >= 6
    const Qt::Key keys[] = {Qt::Key_1, Qt::Key_2, Qt::Key_3, Qt::Key_4, Qt::Key_5};
    for (int state = 0; state < 5; ++state) {
        key(keys[state]);
        check(int(controller.state()) == state, "number key selects its state");
        check(visible("nextStopScreen") == (state < 2), "normal panel visibility");
        check(visible("stoppingViewport") == (state == 0), "stopping-list visibility");
        check(visible("exitConnections") == (state == 1), "connection-panel visibility");
        check(visible("arrivalScreen") == (state == 2), "arrival visibility");
        check(visible("messageScreen") == (state > 2), "message visibility");
        if (state == 1 || state > 2) {
            auto icon = root->findChild<QQuickItem *>(state == 1 ? "busPictogram" : "messageIcon");
            check(icon && icon->isVisible() && icon->property("status").toInt() == 1,
                  "pictogram loaded and visible");
        }
        screenshot();
    }
    key(Qt::Key_Escape);
    check(controller.state() == DisplayController::Arrival,
          "Esc restores the last normal screen after consecutive messages");
    key(Qt::Key_Escape);
    check(controller.state() == DisplayController::Arrival, "Esc leaves a normal screen alone");
    key(Qt::Key_1);
    const double beforeMessage = rows->property("y").toDouble();
    controller.selectState(DisplayController::Announcement);
    QTest::qWait(150);
    check(qAbs(rows->property("y").toDouble() - beforeMessage) < 0.01,
          "scroll pauses while hidden");
    key(Qt::Key_Escape);
    check(controller.state() == DisplayController::NextStop, "Esc restores next stop");
    QTest::qWait(150);
    check(rows->property("y").toDouble() < beforeMessage, "scroll resumes after message");
#else
    screenshot();
#endif
    return passed ? 0 : 4;
}
