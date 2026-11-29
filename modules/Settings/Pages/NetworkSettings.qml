import QtQuick
import QtQuick.Layouts
import qs.Components
import qs.Core
import qs.Services

Item {
    id: root

    anchors.fill: parent

    ColumnLayout {
        id: column

        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        Row {
            spacing: 10

            Rectangle {
                width: column.width / 2 - column.spacing / 2
                height: 130
                radius: 20
                color: Colors.layer(Colors.md3.surface_container_high)

                Item {
                    anchors.fill: parent
                    anchors.margins: 20

                    Text {
                        // i should prob bind to the button and react on the wifiName after 
                        property string name: ConnectionService.wifiName
                        text: name
                        font: Typography.displaySmall
                        color: Colors.md3.on_surface
                        onNameChanged: {
                            if (name === "") {
                                opacity = 0
                            } else {
                                opacity = 1
                                text = name
                            }
                        }

                        Anim on opacity {}
                    }

                    ClippingShape {
                        id: shapeButton

                        property bool connected

                        height: parent.height
                        width: height
                        shape: shapeButton.connected ? 2 : 3
                        anchors.right: parent.right
                        color: shapeButton.connected ? Colors.layer(Colors.md3.primary) : Colors.layer(Colors.md3.surface)
                        Component.onCompleted: {
                            shapeButton.connected = ConnectionService.wifiConnected;
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                shapeButton.connected = !shapeButton.connected;
                                ConnectionService.toggleWifi();
                            }
                        }

                        MaterialIcon {
                            id: wifiIcon

                            anchors.centerIn: parent
                            name: shapeButton?.connected ? "wifi" : "wifi_off"
                            size: 48
                            color: shapeButton.connected ? Colors.md3.on_primary : Colors.md3.on_surface

                            Behavior on color {
                                ColorAnimation {
                                    duration: 200
                                }

                            }

                        }

                        Behavior on color {
                            ColorAnimation {
                                duration: 300
                                easing.type: Easing.InOutCubic
                            }

                        }

                    }

                }

            }

            Rectangle {
                width: column.width / 2 - column.spacing / 2
                height: 130
                radius: 20
                color: Colors.layer(Colors.md3.surface_container_high)

                Item {
                    anchors.fill: parent
                    anchors.margins: 20

                    Text {
                        text: "Leiths Headset"
                        font: Typography.titleMedium
                        color: Colors.md3.on_surface
                    }

                }

            }

        }

        Rectangle {
            width: parent.width
            Layout.fillHeight: true
            radius: 20
            color: Colors.layer(Colors.md3.surface_container_high)
        }

    }

}
