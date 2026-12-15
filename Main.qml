import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    // TODO(measure): replace the provisional logical LCD canvas dimensions.
    readonly property size canvasSize: Qt.size(1920, 320)
    readonly property size previewSize: Qt.size(1194, 199)
    readonly property string screenshotFilename: "step-02.png"
    readonly property real referenceOpacity: 0.5
    property bool referenceVisible: false

    // TODO(measure): provisional proportions; all coordinates follow the canvas.
    QtObject {
        id: layout
        readonly property real stripX: canvas.width * 0.10
        readonly property real stripWidth: canvas.width * 0.012
        readonly property real dividerX: canvas.width * 0.59
        readonly property real dividerWidth: canvas.width * 0.002
        readonly property real headerHeight: canvas.height * 0.24
        readonly property real gap: canvas.height * 0.02
        readonly property int rowCount: 3
        readonly property real leftContentX: stripX + stripWidth + gap
        readonly property real rightContentX: dividerX + dividerWidth + gap
        readonly property real leftContentWidth: dividerX - gap - leftContentX
        readonly property real rightContentWidth: canvas.width - gap - rightContentX
        readonly property real bodyY: headerHeight + gap
        readonly property real bodyHeight: canvas.height - bodyY - gap
        readonly property real rowHeight: (bodyHeight - (rowCount - 1) * gap) / rowCount
        readonly property color stripGrey: "#888888"
        readonly property color headerGrey: "#aaaaaa"
        readonly property color areaGrey: "#dddddd"
        readonly property color dividerGrey: "#666666"
    }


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

        Rectangle { x: layout.stripX; width: layout.stripWidth; height: parent.height; color: layout.stripGrey }
        Rectangle { x: layout.leftContentX; width: layout.leftContentWidth; height: layout.headerHeight; color: layout.headerGrey }
        Rectangle { x: layout.leftContentX; y: layout.bodyY; width: layout.leftContentWidth; height: layout.bodyHeight; color: layout.areaGrey }
        Rectangle { x: layout.dividerX; width: layout.dividerWidth; height: parent.height; color: layout.dividerGrey }
        Rectangle { x: layout.rightContentX; width: layout.rightContentWidth; height: layout.headerHeight; color: layout.headerGrey }
        Repeater {
            model: layout.rowCount
            Rectangle {
                required property int index
                x: layout.rightContentX
                y: layout.bodyY + index * (layout.rowHeight + layout.gap)
                width: layout.rightContentWidth
                height: layout.rowHeight
                color: layout.areaGrey
            }
        }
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
