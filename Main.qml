import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    readonly property string screenshotFilename: displayController.state === DisplayController.Arrival
        ? "step-05.png" : "step-05-" + (displayController.state + 1) + ".png"

    // Logical units are independent of screen pixel density.
    // TODO(measure): replace with the measured LCD canvas dimensions.
    readonly property size canvasSize: Qt.size(1920, 320)
    readonly property size previewSize: Qt.size(1194, 199)
    readonly property real referenceOpacity: 0.5
    property bool referenceVisible: false
    readonly property string currentStationName: "Edgecliff"
    readonly property list<string> stoppingStations: ["Edgecliff", "Kings Cross", "Martin Place"]

    FontLoader {
        id: standInFont
        source: "fonts/DejaVuSans.ttf"
    }

    FontLoader {
        id: localFont
        source: localFontUrl // Optional commercial font stays outside the repo.
    }

    // All appearance choices live here. TODO(measure): exact sizes and colours.
    QtObject {
        id: layout
        readonly property string fontFamily: localFont.status === FontLoader.Ready
                                              ? localFont.name : standInFont.name
        readonly property color lineColour: "#005AA3" // T4 line colour supplied by Boris.
        readonly property color headerColour: "#46505A" // Blue confirmed; TODO(measure): exact hex.
        readonly property color textColour: "#4C4C4E" // Body-text hex supplied by Boris.
        readonly property color headerTextColour: "white"
        readonly property real stripX: canvas.width * 0.012
        readonly property real stripWidth: canvas.width * 0.012
        readonly property real dividerX: canvas.width * 0.56
        readonly property real dividerWidth: canvas.width * 0.001
        readonly property real smallStripWidth: stripWidth * 0.45
        readonly property real headerHeight: canvas.height * 0.21
        readonly property real headerLineGap: canvas.width * 0.004 // TODO(measure): white clearance beside strips.
        readonly property real padding: canvas.width * 0.015
        readonly property real headerFontSize: headerHeight * 0.60
        readonly property real arrivalFontSize: canvas.height * 0.55
        readonly property real messageFontSize: canvas.height * 0.30
        readonly property real messageIconSize: canvas.height * 0.60 // TODO(measure): reference pictogram size.
        readonly property real messageTextX: padding + messageIconSize + padding
        readonly property real nameFontSize: canvas.height * 0.38
        readonly property real rowFontSize: canvas.height * 0.22
        readonly property real connectionIconSize: canvas.height * 0.18 // TODO(measure): Exit for icon size.
        readonly property real connectionIconGap: canvas.width * 0.009 // TODO(measure): icon spacing.
        readonly property real minimumFontSize: canvas.height * 0.035
        readonly property real markerDiameter: canvas.height * 0.14
        readonly property real dotDiameter: canvas.height * 0.065
        readonly property real markerBorder: canvas.height * 0.012
        readonly property real clockFraction: 0.53
        readonly property int rowCount: 3
        readonly property int scrollMsPerRow: 1500 // TODO(measure): approximate from reference clip.
        readonly property real bodyHeight: canvas.height - headerHeight
        readonly property real rowHeight: bodyHeight / rowCount
        readonly property real nameHeight: bodyHeight * 0.65
        readonly property real leftContentX: stripX + stripWidth + padding
        readonly property real leftContentWidth: dividerX - padding - leftContentX
        readonly property real rightContentX: dividerX + smallStripWidth + padding
        readonly property real rightContentWidth: canvas.width - padding - rightContentX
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

        // Centre the item; scaling occurs about its centre.
        anchors.centerIn: parent
        scale: Math.min(window.width / width, window.height / height)

        Item {
            id: nextStopScreen
            objectName: "nextStopScreen"
            anchors.fill: parent
            visible: displayController.state === DisplayController.NextStop
                     || displayController.state === DisplayController.ExitFor

            // Separate backgrounds leave white clearance around the line strips.
            Rectangle {
                x: layout.stripX + layout.stripWidth + layout.headerLineGap
                width: layout.dividerX - layout.headerLineGap - x
                height: layout.headerHeight
                color: layout.headerColour
            }

            Rectangle {
                x: layout.dividerX + layout.dividerWidth + layout.smallStripWidth + layout.headerLineGap
                width: parent.width - x
                height: layout.headerHeight
                color: layout.headerColour
            }

            Rectangle {
                x: layout.stripX
                width: layout.stripWidth
                height: parent.height
                color: layout.lineColour
            }

            Text {
                x: layout.leftContentX
                width: layout.leftContentWidth
                height: layout.headerHeight
                text: "Next stop"
                color: layout.headerTextColour
                font.family: layout.fontFamily
                font.pixelSize: layout.headerFontSize
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                id: stationName
                objectName: "stationName"
                x: layout.leftContentX
                y: layout.headerHeight
                width: layout.leftContentWidth
                height: layout.nameHeight
                text: window.currentStationName
                color: layout.textColour
                font.family: layout.fontFamily
                font.pixelSize: layout.nameFontSize
                minimumPixelSize: layout.minimumFontSize
                fontSizeMode: Text.Fit
                verticalAlignment: Text.AlignVCenter
            }

            Rectangle {
                width: layout.markerDiameter
                height: width
                radius: width / 2
                x: layout.stripX + (layout.stripWidth - width) / 2
                y: stationName.y + (stationName.height - height) / 2
                color: "white"
                border.color: layout.lineColour
                border.width: layout.markerBorder
            }

            Rectangle {
                visible: displayController.state === DisplayController.NextStop
                x: layout.dividerX
                width: layout.dividerWidth
                height: parent.height
                color: layout.lineColour
            }

            Rectangle {
                visible: displayController.state === DisplayController.NextStop
                x: layout.dividerX + layout.dividerWidth
                width: layout.smallStripWidth
                height: parent.height
                color: layout.lineColour
            }

            Text {
                x: layout.rightContentX
                width: layout.rightContentWidth * (1 - layout.clockFraction)
                height: layout.headerHeight
                text: displayController.state === DisplayController.ExitFor ? "Exit for" : "Stopping at"
                color: layout.headerTextColour
                font.family: layout.fontFamily
                font.pixelSize: layout.headerFontSize
                minimumPixelSize: layout.minimumFontSize
                fontSizeMode: Text.Fit
                verticalAlignment: Text.AlignVCenter
            }

            Text {
                x: layout.rightContentX + layout.rightContentWidth * (1 - layout.clockFraction)
                width: layout.rightContentWidth * layout.clockFraction
                height: layout.headerHeight
                objectName: "clockText"
                text: "Time now " + displayClock.timeText
                color: layout.headerTextColour
                font.family: layout.fontFamily
                font.pixelSize: layout.headerFontSize
                minimumPixelSize: layout.minimumFontSize
                fontSizeMode: Text.Fit
                horizontalAlignment: Text.AlignRight
                verticalAlignment: Text.AlignVCenter
            }

            Item {
                id: stoppingViewport
                objectName: "stoppingViewport"
                visible: displayController.state === DisplayController.NextStop
                // Include the dots' left edges inside the clipped viewport.
                x: layout.dividerX - layout.dotDiameter / 2
                y: layout.headerHeight
                width: canvas.width - x
                height: layout.bodyHeight
                clip: true

                Item {
                    id: scrollingRows
                    objectName: "scrollingRows"
                    width: parent.width
                    height: stoppingStations.length * layout.rowHeight

                    NumberAnimation on y {
                        objectName: "stationScroll"
                        from: 0
                        to: -scrollingRows.height
                        duration: stoppingStations.length * layout.scrollMsPerRow
                        loops: Animation.Infinite
                        paused: !stoppingViewport.visible
                        easing.type: Easing.Linear
                    }

                    // Extra rows repeat the start, hiding the animation's reset.
                    Repeater {
                        model: stoppingStations.length + layout.rowCount
                        Item {
                            required property int index
                            x: layout.dotDiameter / 2
                            y: index * layout.rowHeight
                            width: canvas.width - layout.dividerX
                            height: layout.rowHeight

                            Rectangle {
                                width: layout.dotDiameter
                                height: width
                                radius: width / 2
                                x: layout.dividerWidth + (layout.smallStripWidth - width) / 2
                                anchors.verticalCenter: parent.verticalCenter
                                color: "white"
                                border.color: layout.lineColour
                                border.width: layout.markerBorder
                            }

                            Text {
                                x: layout.rightContentX - layout.dividerX
                                width: layout.rightContentWidth
                                height: parent.height
                                text: stoppingStations[index % stoppingStations.length]
                                color: layout.textColour
                                font.family: layout.fontFamily
                                font.pixelSize: layout.rowFontSize
                                minimumPixelSize: layout.minimumFontSize
                                fontSizeMode: Text.Fit
                                verticalAlignment: Text.AlignVCenter
                            }
                        }
                    }
                }
            }

            Row {
                objectName: "exitConnections"
                visible: displayController.state === DisplayController.ExitFor
                x: layout.rightContentX
                y: layout.headerHeight + (layout.rowHeight - height) / 2
                height: layout.connectionIconSize
                spacing: layout.connectionIconGap
                // TODO: confirm Edgecliff connections before adding journey data.
                Image {
                    objectName: "trainIcon"
                    width: layout.connectionIconSize
                    height: width
                    source: "assets/icons/sydney_trains.png"
                    fillMode: Image.PreserveAspectFit
                    Accessible.name: "Train"
                }
                Image {
                    objectName: "busIcon"
                    width: layout.connectionIconSize
                    height: width
                    source: "assets/icons/sydney_buses.png"
                    fillMode: Image.PreserveAspectFit
                    Accessible.name: "Bus"
                }
                Image {
                    objectName: "busPictogram"
                    width: layout.connectionIconSize
                    height: width
                    source: "assets/icons/bus-pictogram.svg"
                    fillMode: Image.PreserveAspectFit
                    Accessible.name: "Bus connection"
                }
            }
        }

        Text {
            objectName: "arrivalScreen"
            visible: displayController.state === DisplayController.Arrival
            x: layout.padding
            width: canvas.width - layout.padding * 2
            height: canvas.height
            text: window.currentStationName
            color: layout.textColour
            font.family: layout.fontFamily
            font.pixelSize: layout.arrivalFontSize
            minimumPixelSize: layout.minimumFontSize
            fontSizeMode: Text.Fit
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }

        Image {
            objectName: "messageIcon"
            visible: messageScreen.visible
            x: layout.padding
            anchors.verticalCenter: parent.verticalCenter
            width: layout.messageIconSize
            height: width
            source: displayController.state === DisplayController.Announcement
                    ? "assets/icons/announcement.svg"
                    : "assets/icons/information-unavailable.svg"
            fillMode: Image.PreserveAspectFit
            Accessible.name: displayController.state === DisplayController.Announcement
                             ? "Announcement" : "Information unavailable"
        }

        Text {
            id: messageScreen
            objectName: "messageScreen"
            visible: displayController.state === DisplayController.Announcement
                     || displayController.state === DisplayController.Unavailable
            x: layout.messageTextX
            width: canvas.width - x - layout.padding
            height: canvas.height
            text: displayController.state === DisplayController.Announcement
                  ? "Announcement in\nprogress"
                  : "Information not available.\nVisit transportnsw.info"
            color: layout.textColour
            font.family: layout.fontFamily
            font.pixelSize: layout.messageFontSize
            minimumPixelSize: layout.minimumFontSize
            fontSizeMode: Text.Fit
            verticalAlignment: Text.AlignVCenter
        }

        Image {
            // This child inherits the canvas scale, so the overlay stays aligned.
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

    // Direct commands: a later control panel can call the same C++ methods.
    Shortcut {
        sequence: "1"
        autoRepeat: false
        onActivated: displayController.selectState(DisplayController.NextStop)
    }
    Shortcut {
        sequence: "2"
        autoRepeat: false
        onActivated: displayController.selectState(DisplayController.ExitFor)
    }
    Shortcut {
        sequence: "3"
        autoRepeat: false
        onActivated: displayController.selectState(DisplayController.Arrival)
    }

    Shortcut {
        sequence: "4"
        autoRepeat: false
        onActivated: displayController.selectState(DisplayController.Announcement)
    }
    Shortcut {
        sequence: "5"
        autoRepeat: false
        onActivated: displayController.selectState(DisplayController.Unavailable)
    }
    Shortcut {
        sequence: "Escape"
        autoRepeat: false
        onActivated: displayController.dismissMessage()
    }
}
