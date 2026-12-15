import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    // TODO(measure): replace the provisional logical LCD canvas dimensions.
    readonly property size canvasSize: Qt.size(1920, 320)
    readonly property size previewSize: Qt.size(1194, 199)
    readonly property string screenshotFilename: "step-00.png"

    width: previewSize.width
    height: previewSize.height
    minimumWidth: width
    maximumWidth: width
    minimumHeight: height
    maximumHeight: height
    title: ""
    color: "black"
    visible: true

    Rectangle {
        id: canvas
        width: window.canvasSize.width
        height: window.canvasSize.height
        color: "white"
        anchors.centerIn: parent
        scale: Math.min(window.width / width, window.height / height)

    }

    Shortcut {
        sequence: "S"
        onActivated: screenshotSaver.save(window, window.screenshotFilename)
    }
}
