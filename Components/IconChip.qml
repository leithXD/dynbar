import QtQuick
import Quickshell
import qs.Components
import qs.Core
import qs.Services

Item {
    id: root

    required property string icon
    property string visibleIcon
    property string color: "white"
    property int padding: 20
    property bool init: true

    signal clicked()

    onIconChanged: {
        if (init) {
            visibleIcon = icon;
            init = false;
            return ;
        }
        switchIcons.restart();
    }
    implicitWidth: padding + materialIcon.width
    implicitHeight: 30

    Rectangle {
        anchors.centerIn: parent
        width: root.implicitWidth
        height: 30
        radius: 15
        color: Colors.layer(Colors.md3.inverse_on_surface, 2)

        MaterialIcon {
            id: materialIcon

            anchors.centerIn: parent
            name: root.visibleIcon
            color: root.color
            size: 20
        }

        MouseArea {
            anchors.fill: parent
            onClicked: root.clicked()
        }

    }

    SequentialAnimation {
        id: switchIcons

        ParallelAnimation {
            NumberAnimation {
                target: materialIcon
                properties: "scale"
                to: 0.6
                duration: 200
                easing.type: Easing.InOutCubic
            }

            NumberAnimation {
                target: materialIcon
                properties: "opacity"
                to: 0
                duration: 200
                easing.type: Easing.InOutCubic
            }

        }

        ScriptAction {
            script: {
                root.visibleIcon = root.icon;
            }
        }

        ParallelAnimation {
            NumberAnimation {
                target: materialIcon
                properties: "scale"
                to: 1
                duration: 200
                easing.type: Easing.InOutCubic
            }

            NumberAnimation {
                target: materialIcon
                properties: "opacity"
                to: 1
                duration: 200
                easing.type: Easing.InOutCubic
            }

        }

    }

}
