import QtQuick
import Quickshell
import Quickshell.Wayland
import QtQuick.Layouts

ShellRoot {

    PanelWindow {
        id: bar

        anchors {
            top: true
            left: true
            right: true
        }

        height: 36

        color: "#1e1e2e"

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 15
            anchors.rightMargin: 15

            // LEFT: Workspaces
            Row {
                spacing: 8

                Repeater {
                    model: 5

                    Rectangle {
                        width: 28
                        height: 24
                        radius: 6

                        color: index === 0
                            ? "#89b4fa"
                            : "#313244"

                        Text {
                            anchors.centerIn: parent

                            text: index + 1

                            color: "#cdd6f4"
                            font.pixelSize: 13
                            font.family: "JetBrainsMono Nerd Font"
                        }
                    }
                }
            }


            // Spacer
            Item {
                Layout.fillWidth: true
            }


            // CENTER: Date + Time
            Text {
                id: clock

                color: "#cdd6f4"

                font.pixelSize: 14
                font.family: "JetBrainsMono Nerd Font"
                font.weight: Font.Medium

                Layout.alignment: Qt.AlignCenter

                Timer {
                    interval: 1000
                    running: true
                    repeat: true

                    onTriggered: {
                        clock.text =
                            Qt.formatDateTime(
                                new Date(),
                                "ddd d MMM • HH:mm"
                            )
                    }
                }

                Component.onCompleted: {
                    text =
                        Qt.formatDateTime(
                            new Date(),
                            "ddd d MMM • HH:mm"
                        )
                }
            }


            // Spacer
            Item {
                Layout.fillWidth: true
            }


            // RIGHT: System status
            Row {
                spacing: 12

                Text {
                    text: "󰍛 CPU"
                    color: "#cdd6f4"
                    font.family: "JetBrainsMono Nerd Font"
                }

                Text {
                    text: "󰁹 Battery"
                    color: "#cdd6f4"
                    font.family: "JetBrainsMono Nerd Font"
                }

                Text {
                    text: "󰖩 WiFi"
                    color: "#cdd6f4"
                    font.family: "JetBrainsMono Nerd Font"
                }

                Text {
                    text: "󰂯 BT"
                    color: "#cdd6f4"
                    font.family: "JetBrainsMono Nerd Font"
                }

                Text {
                    text: "󰤨 Network"
                    color: "#cdd6f4"
                    font.family: "JetBrainsMono Nerd Font"
                }
            }
        }
    }
}

