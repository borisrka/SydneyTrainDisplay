import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    // TODO(measure): replace the provisional logical LCD canvas dimensions.
    readonly property size canvasSize: Qt.size(1920, 320)
    readonly property size previewSize: Qt.size(1194, 199)
    readonly property string screenshotFilename: "step-01.png"
    readonly property real referenceOpacity: 0.5
    property bool referenceVisible: false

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

        Image {
            anchors.fill: parent
            source: referencePhotoUrl
            fillMode: Image.Stretch
            opacity: window.referenceOpacity
            visible: window.referenceVisible
        }
    }

    Shortcut {
        sequence: "R"
        onActivated: window.referenceVisible = !window.referenceVisible
    }

    Shortcut {
        sequence: "S"
        onActivated: screenshotSaver.save(window, window.screenshotFilename)
    }
}
