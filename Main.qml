import QtQuick 2.15
import QtQuick.Controls 2.15

Window {

    //Eigenschaften des Fensters
    id: mainWindow
    width: 640
    height: 480
    visible: true
    title: qsTr("CodeStruct")

    //Variablendeklaration
    property int iAnzahlFunctionObjects: 0
    property var functionObjects: []

    Rectangle {
        id: controlStrip
        width: parent.width
        height: 40
        color: "lightgray"

        Button {
            text: "+"
            x: 3
            y: 3
            width: 33
            height: 33
            background: Rectangle { color: "black"; radius: 7 }

            onClicked: functionObjectCreate.open()
        }
    }

    Rectangle {
        id: globalVars
        y: controlStrip.height
        x: parent.x - 2
        width: parent.width + 4
        height: Math.min(Math.max(parent.height / 5, 120), parent.height - controlStrip.height / 4)

        Rectangle
        {
            id: globalVarTitle
            height: 20
            anchors.fill: parent
            border.width: 2
            border.color: "black"
            Text
            {
                y: 5
                text: "Globale Variablendeklaration"
                font.bold: true
                horizontalAlignment: Text.AlignHCenter
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
        TextEdit
        {
            id: globalVarsInput
            x: 13
            y: 20
            width: globalVars.width
            height: globalVars.height - 20
            anchors.margins: 5
            text: ""
            font.pixelSize: 12
            cursorVisible: true
            focus: true
        }
    }

    Row
    {
        id: functionObject
        x: 0
        y: controlStrip.height + globalVars.height
        width: mainWindow.width
        height: mainWindow.height - controlStrip.height - globalVars.height

        Item {
            id: container
            width: parent.width
            height: parent.height
        }
    }

    Dialog {
        id: functionObjectCreate
        title: "Funktionsname eingeben"
        anchors.centerIn: parent
        modal: true
        standardButtons: Dialog.Ok | Dialog.Cancel

        contentItem: TextField {
            id: nameInput
            placeholderText: "z.B. calculateSum"
            width: parent.width
        }

        onAccepted: {
            if (nameInput.text !== "")
            {
                // Neues Rechteck erzeugen
                let objectFunc = Qt.createQmlObject(`
                    import QtQuick
                    import QtQuick.Controls
                    Rectangle {
                        color: "red"
                        property int uid: ${iAnzahlFunctionObjects}

                        width: functionObject.width / (${iAnzahlFunctionObjects} + 1)
                        height: functionObject.height
                        x: functionObject.width / (${iAnzahlFunctionObjects} + 1) * ${iAnzahlFunctionObjects}

                        Rectangle
                        {
                            height: 20
                            anchors.fill: parent
                            border.width: 2
                            border.color: "black"

                            Text
                            {
                                y: 5
                                text: "${nameInput.text}"
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                        }

                        TextEdit
                        {
                            x: 13
                            y: 20
                            width: globalVars.width
                            height: globalVars.height - 20
                            anchors.margins: 5
                            text: ""
                            font.pixelSize: 12
                            cursorVisible: true
                            focus: true
                        }

                    }
                `, container, "dynamicRect" + iAnzahlFunctionObjects)

                functionObjects.push(objectFunc)
                iAnzahlFunctionObjects++

                // Alle Rechtecke direkt nach Hinzufügen neu verteilen
                for (let j = 0; j < functionObjects.length; j++) {
                    functionObjects[j].width = functionObject.width / functionObjects.length
                    functionObjects[j].x = j * functionObjects[j].width
                    functionObjects[j].height = functionObject.height
                }
            }
        }

    }
    onHeightChanged:
    {
        // Neu verteilen nach Löschen
        for (let j = 0; j < functionObjects.length; j++) {
            functionObjects[j].width = functionObject.width / functionObjects.length
            functionObjects[j].x = j * functionObjects[j].width
            functionObjects[j].height = functionObject.height
        }
    }
    onWidthChanged:
    {
        // Neu verteilen nach Löschen
        for (let j = 0; j < functionObjects.length; j++) {
            functionObjects[j].width = functionObject.width / functionObjects.length
            functionObjects[j].x = j * functionObjects[j].width
            functionObjects[j].height = functionObject.height
        }
    }
}
