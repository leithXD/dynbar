import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import qs.Core

Item {
    id: root

    property bool opened
    property int radius: height / 2
    property int maxHeight: 100
    property int spacing: 5
    required property string currentState
    required property var model

    signal updateValue() // use this to change smth  after activate()

    function activate(i) {
        const current = model[i];
        model.splice(i, 1);
        model.push(currentState);
        currentState = current;
        opened = false;
        root.modelChanged();
        root.updateValue();
    }

    states: [
        State {
            name: "opened"
            when: root.opened

            PropertyChanges {
                target: mainBox
                bottomRightRadius: root.height / 4
                bottomLeftRadius: root.height / 4
            }

            PropertyChanges {
                target: selectionRect
                height: root.maxHeight - spacing
                y: mainBox.height + root.spacing
                topRightRadius: root.height / 4
                topLeftRadius: root.height / 4
            }

        },
        State {
            name: "closed"
            when: !root.opened

            PropertyChanges {
                target: selectionRect
                y: 0
            }

        }
    ]

    ClippingRectangle {
        id: selectionRect

        radius: 20
        topRightRadius: radius
        topLeftRadius: radius
        height: root.height
        width: root.width
        color: Colors.md3.surface_container_high

        Loader {
            active: root.opened

            sourceComponent: Item {
                width: root.width
                height: root.maxHeight - root.spacing

                ListView {
                    id: list

                    anchors.fill: parent
                    anchors.margins: 5
                    model: root.model
                    spacing: 2
                    boundsBehavior: Flickable.StopAtBounds
                    acceptedButtons: Qt.NoButton

                    delegate: Rectangle {
                        id: entry

                        property bool hovered
                        required property var modelData
                        required property var index

                        width: list.width
                        height: mainBox.height
                        radius: 10
                        color: Colors.md3.surface_container_high
                        states: [
                            State {
                                name: "hovered"
                                when: hovered

                                PropertyChanges {
                                    target: entry
                                    color: Colors.md3.surface_container_highest
                                }

                            }
                        ]

                        Text {
                            anchors.centerIn: parent
                            text: modelData
                            color: Colors.md3.on_surface
                            font: Typography.bodyMedium
                        }

                        MouseArea {
                            id: entryArea

                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: {
                                hovered = true;
                            }
                            onExited: {
                                hovered = false;
                            }
                            onClicked: {
                                root.activate(index);
                            }
                        }

                        Behavior on color {
                            ColorAnimation {
                                duration: 200
                                easing.type: Easing.InOutCubic
                            }

                        }

                    }

                }

            }

        }

        Anim on height {
        }

        Anim on y {
        }

    }

    Rectangle {
        id: mainBox

        anchors.fill: parent
        radius: root.radius
        color: Colors.md3.primary

        Text {
            anchors.centerIn: parent
            text: root.currentState
            color: Colors.md3.on_primary
            font: Typography.bodyMedium
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                root.opened = !root.opened;
            }
        }

        Anim on bottomRightRadius {
            state: "standard"
        }

        Anim on bottomLeftRadius {
            state: "standard"
        }

    }

}
