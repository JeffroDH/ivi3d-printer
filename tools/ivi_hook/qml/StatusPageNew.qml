import QtQuick 2.9
import QtQml 2.2
import QtQuick.Window 2.3
import "../qml"

Rectangle {
    id:statusRoot
    visible: false
    width: 800
    height: 480
    color: "#FFFFFF"

    property Component component: null;
    property int timeNum: $globalFunction.leftTimeAllSeconds;
    property int tempNum: 0
    property int workSpeed: 100
    property int workStrength: 0
    // Bridge progress (M73 P/R from the slicer's G-code, pushed by IviHook into the main
    // Window). The stock percent is sent bytes / file size with comments counted only in the
    // size, so it stays low on a file with a config block. Used only while a print runs or is
    // paused and the bridge reports one; otherwise everything below is the stock behaviour.
    property real iviPct: Window.window ? Window.window.iviPct : -1
    property int iviLeftS: Window.window ? Window.window.iviLeftS : -1
    property bool iviActive: iviPct >= 0 && (printStatus === printing || printStatus === pause)
    property string iviLeftText: iviFmtLeft(iviLeftS >= 0 ? iviLeftS : timeNum * (100.0 - iviPct) / 100.0)
    function iviFmtLeft(sec) {
        return (Math.floor(sec / 3600)).toString() + ":" + Math.floor((sec % 3600) / 60).toString() + "'";
    }
    property string leftTimeStr: iviActive ? iviLeftText : $globalFunction.leftTime
    property bool isFanSwitch: $globalFunction.isFanOn
    // rccpack021: restored from rccpack019 / fansync (rccpack020 lost it). The stock app sets isFanOn from the G-code
    // file text ("M106" anywhere = on, S ignored), so a file's "M106 S0" showed the Fan switch ON while the board's fans
    // were off. Read-only: poll the bridge's fan record every 2 s while this page is shown and move the switch to match.
    // No command is sent. A tap holds the poll off for 3 s so the switch does not jump back before the bridge sees the command.
    property double fanClickMs: 0
    property double fanReqMs: 0
    property bool fanBusy: false
    Timer {
        interval: 2000
        repeat: true
        triggeredOnStart: true
        running: statusRoot.visible && fanSwitch.enabled
        onTriggered: fanSync()
    }
    function fanSync() {
        var t = Date.now();
        if (fanBusy && t - fanReqMs < 10000) return;
        var x = new XMLHttpRequest();
        fanBusy = true;
        fanReqMs = t;
        x.onreadystatechange = function() {
            if (x.readyState !== 4) return;
            fanBusy = false;
            if (x.status !== 200 || t < fanClickMs + 3000) return;
            var on;
            try { on = JSON.parse(x.responseText).on; } catch (e) { return; }
            if ((on === true || on === false) && fanSwitch.checked !== on) fanSwitch.checked = on;
        };
        x.open("GET", "http://127.0.0.1:5001/api/fan");
        x.send();
    }
    property bool isPause: printStatus === pause ? true : false
    property real progress: $globalFunction.progress.toFixed(2);
    property string fileName: $globalFunction.SelectedFileName
    property string printerHeadType: "FDM"
    property string diameter: "0.5mm"

    property int headTemperature: $globalFunction.Temperature
    property int headTargetTemperature: $globalFunction.targetTemperature
    property int bedTemperature: $globalFunction.bedTemperature
    property int bedTargetTemperature: $globalFunction.bedTargetTemperature
    property var warningPage : Qt.createComponent("TTextDialog.qml").createObject(statusRoot)

    signal resetBtnClicked();
    signal stopPrintBtnClicked();
    signal statusBackBtnClicked();
    signal homeBtnOutClicked();
    signal closeAllPageFromOutside();
    signal loadGcodeFile();
    signal itemDestroy();

    readonly property int operational: 0
    readonly property int printing: 1
    readonly property int pause: 2
    readonly property int complete: 3
    readonly property int ready: 4
    readonly property int stop: 5
    property int printStatus: $globalFunction.currentStatus

    MouseArea{
        anchors.fill: parent
        onClicked: {}
    }
    Pagehead{
        id:statusHead
        anchors.top: parent.top
        isMidLabelEnabled: false
        rightMenuBtnEnabled: false
        backBtnEnabled: false
        headText: "Status"
        onBackBtnClicked: {
            if(backBtnEnabled)
            {
            }
        }
        onHomeBtnClicked: {
        }
    }

    onWorkSpeedChanged:{
        if(workSpeed === 500)
        {
            $globalFunction.setWorkSpeed(workSpeed);
            wSpeedPlusBtn.enabled = false;
        }
        else if(workSpeed === 0)
        {
            $globalFunction.setWorkSpeed(workSpeed);
            wSpeedMinusBtn.enabled = false;
        }
        else
        {
            wSpeedPlusBtn.enabled = true;
            wSpeedMinusBtn.enabled = true;
        }
    }

    Rectangle{
        id: statusPageBackground
        color: "#FFFFFF"
        width: parent.width
        height: parent.height - statusHead.height
        anchors.top: statusHead.bottom
        anchors.left: parent.left
        clip: true

        MouseArea{
            enabled: true;
            anchors.fill: parent;
            onClicked: {}
            onReleased: {}
            onPressed: {}
       }

        Rectangle{
            id: progressRect
            width: 264
            height: 236
            color: "transparent"
            anchors.top: parent.top
            anchors.topMargin: 26
            anchors.left: parent.left
            QmlCircularProgress{
                id: circleProgress
                width: 218
                height: 216
                iviPct: statusRoot.iviActive ? statusRoot.iviPct : -1
                status: {
                    if($globalFunction.currentStatus === operational || $globalFunction.currentStatus === ready)
                        "Ready"
                    else if($globalFunction.currentStatus === printing)
                        "Printing"
                    else if($globalFunction.currentStatus === pause)
                        "Pausing"
                    else if($globalFunction.currentStatus === complete)
                        "Complete"
                    else if($globalFunction.currentStatus === stop)
                        "Free"
                }
                anchors.top: parent.top
                anchors.topMargin: 0
                anchors.left: parent.left
                anchors.leftMargin: 17
                onProgressChanged: {

                }
            }
        }
        Rectangle{
            id:leftTimeRect
            width: 148
            height: 40
            color: "#FFFFFF"
            radius: 10
            anchors.top: progressRect.bottom
            anchors.topMargin: 4
            anchors.left: parent.left
            anchors.leftMargin: 60
            Image {
                id: leftTimeImg
                source: "../img/leftTimeClock.png"
                anchors.left: parent.left
                anchors.leftMargin: 12
                anchors.verticalCenter: parent.verticalCenter
            }
            Text {
                id: leftTimeTxt
                color: "#333333"
                anchors.left: leftTimeImg.right
                anchors.leftMargin: 6
                anchors.verticalCenter: parent.verticalCenter
                wrapMode: Text.WordWrap
                font.family: "SF Pro Display"
                font.pixelSize: 30
                elide: Text.ElideRight
                text: leftTimeStr
            }
        }
        Rectangle{
            id: fileRect
            enabled: $globalFunction.currentStatus === 0 ? true : false
            width: 506
            height: 55
            radius: 10
            z:1
            color: "#E8E8E8"
            anchors.top: parent.top
            anchors.topMargin: 26
            anchors.left: progressRect.right
            Image
            {
                id: fileImg
                visible: true
                source: "../img/fileico.png"
                anchors.top: parent.top
                anchors.topMargin: 14
                anchors.left: parent.left
                anchors.leftMargin: 30
            }
            Rectangle {
                id: textRct
                width:  342
                height: fileNameTxt.height
                color: "#E8E8E8"
                clip:true
                anchors.left: parent.left
                anchors.leftMargin: 88
                anchors.verticalCenter: parent.verticalCenter
                Text {
                    id: fileNameTxt
                    text: fileName
                    font.family: "SF Pro Display"
                    font.pixelSize: 26
                    SequentialAnimation on x {
                        loops: Animation.Infinite
                        running: fileNameTxt.width > textRct.width ? true : false
                        PropertyAnimation {
                            from:0
                            to: textRct.width - fileNameTxt.width - 100
                            duration:
                            {
                                if(fileNameTxt.width > textRct.width)
                                {
                                    if((fileNameTxt.width - textRct.width) / textRct.width < 0.1)
                                        25000
                                    else if((fileNameTxt.width - textRct.width) / textRct.width === 0.1)
                                        25000 * (fileNameTxt.width - textRct.width) / textRct.width
                                    else if((fileNameTxt.width - textRct.width) / textRct.width <= 0.2)
                                        20000 * (fileNameTxt.width - textRct.width) / textRct.width
                                    else if((fileNameTxt.width - textRct.width) / textRct.width <= 0.5)
                                        15000 * (fileNameTxt.width - textRct.width) / textRct.width
                                    else if((fileNameTxt.width - textRct.width) / textRct.width <= 1)
                                        10000 * (fileNameTxt.width - textRct.width) / textRct.width
                                    else if((fileNameTxt.width - textRct.width) / textRct.width > 1 && (fileNameTxt.width - textRct.width) / textRct.width <= 2)
                                        10000
                                    else if((fileNameTxt.width - textRct.width) / textRct.width > 2 && (fileNameTxt.width - textRct.width) / textRct.width <= 5)
                                        15000
                                    else if((fileNameTxt.width - textRct.width) / textRct.width > 5 && (midtxt.width - textRct.width) / textRct.width <= 10)
                                        20000
                                }
                                else
                                    0
                            }
                        }
                    }
                }
            }
        }
        Rectangle
        {
            id: materialRect
            z:1
            width: 311
            height: 55
            radius: 10
            color: "#E8E8E8"
            anchors.top: fileRect.bottom
            anchors.topMargin: 12
            anchors.left: progressRect.right
            Image
            {
                id: printHeadTypeImg
                visible: true
                source:
                {
                    if(printerHeadType === "CNC")
                    {
                        "../img/CNC.png"
                    }
                    else if(printerHeadType === "FDM")
                    {
                        "../img/FDM.png"
                    }
                    else if(printerHeadType === "Laser")
                    {
                        "../img/Laser.png"
                    }
                    else if(printerHeadType === "N/A")
                    {
                        "../img/NA.png"
                    }
                }
                anchors.left: parent.left
                anchors.leftMargin: 30
                anchors.verticalCenter: parent.verticalCenter
            }
            Text
            {
                id: printHeadTypeTxt
                color: printerHeadType === "N/A" ? "#F4613B" : "#333333"
                anchors.left: parent.left
                anchors.leftMargin: 88
                anchors.verticalCenter: parent.verticalCenter
                wrapMode: Text.WordWrap
                font.family: "SF Pro Display"
                font.pixelSize: 26
                elide: Text.ElideRight
                text: printerHeadType
            }
            Text
            {
                id: diameterTxt
                visible: printerHeadType === "FDM" ? true : false
                color: "#333333"
                anchors.left: parent.left
                anchors.leftMargin: 180
                anchors.verticalCenter: parent.verticalCenter
                font.family: "SF Pro Display"
                font.pixelSize: 26
                text: diameter
            }
        }
        Rectangle
        {
            id: temperatureRect
            z:1
            visible: printerHeadType === "FDM" ? true : false
            width: 311
            height: 140
            radius: 10
            color: "#E8E8E8"
            anchors.top: materialRect.bottom
            anchors.topMargin: 12
            anchors.left: progressRect.right
            Text
            {
                id: actualLabel
                width: 64
                text: "Actual"
                color: "#666666"
                anchors.left: parent.left
                anchors.leftMargin: 127
                anchors.top: parent.top
                anchors.topMargin: 26
                font.family: "SF Pro Display"
                font.pixelSize: 20
                elide: Text.ElideMiddle
            }
            Text
            {
                id: targetLabel
                width: 64
                text: "Target"
                color: "#666666"
                anchors.left: parent.left
                anchors.leftMargin: 227
                anchors.top: parent.top
                anchors.topMargin: 26
                font.family: "SF Pro Display"
                font.pixelSize: 20
                elide: Text.ElideMiddle
            }
            Text
            {
                id: toolTemperatureLabel
                text: "Nozzle"
                color: "#666666"
                anchors.left: parent.left
                anchors.leftMargin: 31
                anchors.top: parent.top
                anchors.topMargin: 59
                font.family: "SF Pro Display"
                font.pixelSize: 20
                elide: Text.ElideRight
            }
            Text
            {
                id: toolTemperatureLeftTxt
                width: 64
                height: 31
                text: headTemperature + "℃"
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                color: "#333333"
                anchors.left: parent.left
                anchors.leftMargin: 126
                anchors.top: parent.top
                anchors.topMargin: 59
                font.family: "SF Pro Display"
                font.pixelSize: 20
                elide: Text.ElideMiddle
            }
            Text
            {
                id: toolTemperatureRightTxt
                width: 64
                height: 31
                text: headTargetTemperature + "℃"
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                color: "#333333"
                anchors.left: parent.left
                anchors.leftMargin: 227
                anchors.top: parent.top
                anchors.topMargin: 59
                font.family: "SF Pro Display"
                font.pixelSize: 20
                elide: Text.ElideMiddle
            }
            Text
            {
                id: bedLabel
                text: "Bed"
                color: "#666666"
                anchors.left: parent.left
                anchors.leftMargin: 31
                anchors.top: parent.top
                anchors.topMargin: 91
                font.family: "SF Pro Display"
                font.pixelSize: 20
                elide: Text.ElideRight
            }
            Text
            {
                id: bedTemperatureLeftTxt
                width: 64
                height: 31
                text: bedTemperature + "℃"
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                color: "#333333"
                anchors.left: parent.left
                anchors.leftMargin: 126
                anchors.top: parent.top
                anchors.topMargin: 91
                font.family: "SF Pro Display"
                font.pixelSize: 20
                elide: Text.ElideMiddle
            }
            Text
            {
                id: bedTemperatureRightTxt
                width: 64
                height: 31
                text: bedTargetTemperature + "℃"
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                color: "#333333"
                anchors.left: parent.left
                anchors.leftMargin: 227
                anchors.top: parent.top
                anchors.topMargin: 91
                font.family: "SF Pro Display"
                font.pixelSize: 20
                elide: Text.ElideMiddle
            }
        }

        Rectangle{
            id: laserAndCNCRect
            visible: (printerHeadType === "Laser" || printerHeadType === "CNC") ? true : false
            width: 311
            height: 140
            radius: 10
            color: "#E8E8E8"
            anchors.top: materialRect.bottom
            anchors.topMargin: 12
            anchors.left: progressRect.right
            Image {
                id: cncOrLaserImg
                visible: true
                anchors.top: parent.top
                anchors.topMargin: 27
                anchors.left: laserAndCNCRect.left
                anchors.leftMargin: 65
                width: sourceSize.width
                height: sourceSize.height
                source:"../img/warning.png"
            }
            Text {
                id: contentFirstTitle
                text: "Safety Warning"
                color: "#333333"
                anchors.top: parent.top
                anchors.topMargin: 27
                anchors.left: laserAndCNCRect.left
                anchors.leftMargin: 103
                font.family: "SF Pro Display"
                font.pixelSize: 20
                font.bold: true
                elide: Text.ElideRight
            }
            Text {
                id: contentFirstContent
                width: 275
                text: printerHeadType === "CNC" ? "CNC bit is sharp, please keep away from it." : "Laser beam is dangerous, please keep away from it."
                color: "#666666"
                anchors.left: parent.left
                anchors.leftMargin: 18
                anchors.top: parent.top
                anchors.topMargin: 64
                font.family: "SF Pro Display"
                font.pixelSize: 20
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                wrapMode: Text.WrapAtWordBoundaryOrAnywhere
                elide: Text.ElideRight
            }
        }

        Text {
            id: headFanTxt
            text: "Fan"
            visible: fanSwitch.enabled
            font.family: "SF Pro Display"
            font.pixelSize: 18
            color: "#333333"
            anchors.top: fanSwitch.top
            anchors.topMargin: 6
            anchors.right: fanSwitch.left
            anchors.rightMargin: 15
        }
        Switch{
            id: fanSwitch
            z: 2
            enabled: printerHeadType === "FDM" ? true : false
            checked: isFanSwitch
            visible: enabled
            checkedColor: checked ? "#193ADD" : "#E7F0FF"
            sitchWidth: 90
            sitchHeight: 40
            anchors.top: fileRect.bottom
            anchors.topMargin: 20
            anchors.right: fileRect.right
            anchors.rightMargin: 10
            onClicked:
            {
                fanClickMs = Date.now();
                if(fanSwitch.checked)
                {
                    $globalFunction.sendSetFanOnCMD();
                }
                else
                {
                    $globalFunction.sendSetFanOffCMD();
                }
            }
        }

        Text {
            id: workSpeedLamaterialAbnormalNoticebel
            visible: true
            text: "Work Speed"
            font.family: "SF Pro Display"
            font.pixelSize: 16
            color: "#666666"
            anchors.bottom: workSpeedTxt.bottom
            anchors.bottomMargin: 2
            anchors.left: wSpeedMinusBtn.left
        }
        Text{
            id:workSpeedTxt
            visible: true
            text: workSpeed + "%"
            font.family: "SF Pro Display"
            font.pixelSize: 24
            color: "#000000"
            anchors.top: parent.top
            anchors.topMargin: printerHeadType === "FDM" ? 182 : 212
            anchors.right: wSpeedPlusBtn.right
            anchors.rightMargin: 22
        }
        ImgBtn{
            id: wSpeedPlusBtn
            enabled: true
            anchors.top: parent.top
            anchors.topMargin: printerHeadType === "FDM" ? 220 : 250
            anchors.right: parent.right
            anchors.rightMargin: 30
            source: enabled ? (onpressed ? "../img/plusPressed.png" : "../img/plusRelease.png") : "../img/plusDisable.png"
            onClicked: {
                workSpeed++;
                $globalFunction.setWorkSpeed(workSpeed);
            }
            onLongPressedTrigger: {
                workSpeed++;
            }
            onRelease: {
                $globalFunction.setWorkSpeed(workSpeed);
            }
        }
        ImgBtn{
            id: wSpeedMinusBtn
            enabled: true
            anchors.top: wSpeedPlusBtn.top
            anchors.right: wSpeedPlusBtn.left
            anchors.rightMargin: 2
            source: enabled ? (onpressed ? "../img/minusPressed.png" : "../img/minusRelease.png") : "../img/minusDisable.png"
            onClicked: {
                workSpeed--;
                $globalFunction.setFeedrate(workSpeed);
            }
            onLongPressedTrigger: {
                workSpeed--;
            }
            onRelease: {
                $globalFunction.setWorkSpeed(workSpeed);
            }
        }

//        1.control/adjust
//        2-1.run/pause/resume
//        2-2.reprint
//        3-1.stop/cancel
//        3-2.complete
        TImgTextBtn2{
            id: controlBtn
            visible: true
            width: 180
            height: 70
            radius: 35
            color: containsPress ? "#3E61EA" : "#193ADD"
            text: (printerHeadType === "FDM" && (printStatus === printing || printStatus === pause)) ? "Adjust" : "Control"
            textColor: "#FFFFFF"
            imageUrl: text === "Adjust" ? "../img/adjust.png" : "../img/controlSwitch.png"
            imageWidth: 30
            imageHeight: 30
            imageItem.anchors.verticalCenter: verticalCenter
            layoutType: layoutImageLeft
            leftImgMargin: 28
            leftTxtMargin: 20
            leftRotation: 0
            anchors.top: leftTimeRect.bottom
            anchors.topMargin: 20
            anchors.left: parent.left
            anchors.leftMargin: 30
            onClicked: {
                var ControlPage;
                if (printerHeadType === "FDM")
                {
                    if(printStatus === printing || printStatus === pause)
                    {
                        ControlPage = Qt.createComponent("ControlPageInPrinting.qml").createObject(statusRoot);
                    }
                    else
                    {
                        ControlPage = Qt.createComponent("ControlTabPageNew.qml").createObject(statusRoot);
                        ControlPage.isPrinting = true;
                    }
                }
                else
                {
                    ControlPage = Qt.createComponent("ControlPageLaserCNC.qml").createObject(statusRoot);
                    ControlPage.isPrinting = true;
                    ControlPage.printerHeadType = printerHeadType;
                    if(printStatus === operational)
                        loadGcodeFile();
                }
                ControlPage.visible = true;
            }
        }

        TImgTextBtn2{
            id: restartBtn
            enabled: (printStatus === complete || printStatus === stop) ? true : false
            visible: restartBtn.enabled
            width: 180
            height: 70
            radius: 35
            btnBorder.width: 1
            btnBorder.color:containsPress ? "#BED1FF" : "#193ADD"
            text: "Reprint"
            textColor: containsPress ? "#BED1FF" : "#193ADD"
            normalUrl: containsPress ? "../img/restartPress.png" : "../img/restart.png"
            imageWidth: 32
            imageHeight: 32
            imageItem.anchors.verticalCenter: verticalCenter
            layoutType: layoutImageLeft
            leftImgMargin: 24
            leftTxtMargin: 13
            leftRotation: 0
            anchors.top: leftTimeRect.bottom
            anchors.topMargin: 20
            anchors.left: controlBtn.right
            anchors.leftMargin: 100
            onClicked:
            {
                workSpeed = 100;
                console.log("restartBtn clicked.");
                $globalFunction.reStartPrinting();
            }
        }

        TImgTextBtn2{
            id: pauseContinueBtn
            enabled: (printStatus !== complete && printStatus !== stop) ? true : false
            visible: pauseContinueBtn.enabled
            width: 180
            height: 70
            radius: 35
            color: containsPress ? "#3E61EA" : "#193ADD"
            text: {
                if(printStatus === operational || printStatus === ready)
                    "RUN"
                else if(printStatus === printing)
                    "Pause"
                else
                    "Resume"
            }
            textColor: "#FFFFFF"
            normalUrl:{
                if(printStatus === operational || printStatus === ready)
                    "../img/run.png"
                else if(printStatus === printing)
                    "../img/pause.png"
                else
                    "../img/resume.png"
            }
            imageWidth: 37
            imageHeight: 37
            imageItem.anchors.verticalCenter: verticalCenter
            layoutType: layoutImageLeft
            leftImgMargin: 30
            leftTxtMargin: 26
            leftRotation: 0
            anchors.top: leftTimeRect.bottom
            anchors.topMargin: 20
            anchors.left: controlBtn.right
            anchors.leftMargin: 100
            onClicked: {
                if (printStatus === printing || printStatus === pause)
                {
                    isPause = !isPause;
                    //先更新当前打印头数据，再作比较
                    $globalFunction.isPause(isPause);
                }
                else
                {
                    var homed = $globalFunction.getGoOrignStatus();
                    if(!homed)
                    {
                        $globalFunction.goOrigin();
                    }
                    $globalFunction.startPrinting();
                }
            }
        }
        TImgTextBtn2{
            id: completeBtn
            enabled: (printStatus === complete) ? true : false
            visible: completeBtn.enabled
            width: 180
            height: 70
            radius: 35
            color: containsPress ? "#3E61EA" : "#193ADD"
            text: "Complete"
            textColor: "#FFFFFF"
            imageUrl: "../img/complete.png"
            imageWidth: 30
            imageHeight: 30
            imageItem.anchors.verticalCenter: verticalCenter
            layoutType: layoutImageLeft
            leftImgMargin: 21
            leftTxtMargin: 15
            leftRotation: 0
            anchors.top: leftTimeRect.bottom
            anchors.topMargin: 20
            anchors.left: pauseContinueBtn.right
            anchors.leftMargin: 100
            onClicked: {
                console.log("completeBtnClicked")
                // rccpack022: at end of file the app has already sent M2411 S3 (twice) and PrintgcodefileFinish()
                // has closed the file, stopped the Sender and put the status at Complete; the firmware is idle after
                // "Finish stop". Stock Complete called stopPrinting() again, which re-sent M108 / M104 S0 / M140 S0
                // and moved the status to "stop", turning this very button into "Cancel" while the page lingered.
                // Complete now only closes this page: no command, no status flip. Heaters are off from the end
                // G-code (and the bridge turns them off after a touchscreen job if a slicer left them on).
                statusRoot.visible = false;
                $globalFunction.setPrintStatus(operational);
                itemDestroy();
                statusRoot.destroy();
            }
        }
        TImgTextBtn2{
            id: stopBtn
            enabled: (printStatus !== complete) ? true : false
            visible: stopBtn.enabled
            width: 180
            height: 70
            radius: 35
            color: containsPress ? "#F8F8F8" : "#FFFFFF"
            btnBorder.width: 1
            btnBorder.color: enabled ? "#F4613B": "#DDDDDD"
            text: {
                if (printStatus === printing || printStatus === pause)
                    "Stop"
                else
                    "Cancel"
            }
            textColor: enabled ? "#F4613B" : "#DDDDDD"
            normalUrl: {
                if(printStatus === printing || printStatus === pause)
                    "../img/stopprint.png"
                else
                    "../img/cancel.png"
            }
            imageWidth: 37
            imageHeight: 37
            imageItem.anchors.verticalCenter: verticalCenter
            layoutType: layoutImageLeft
            leftImgMargin: 28
            leftTxtMargin: 18
            leftRotation: 0
            anchors.top: leftTimeRect.bottom
            anchors.topMargin: 20
            anchors.left: pauseContinueBtn.right
            anchors.leftMargin: 100
            onClicked:
            {
                console.log("test = ", text, printStatus);
                if(text === "Cancel")
                {
                    stopPrintBtnClicked();
                    $globalFunction.setPrintStatus(operational);
                    itemDestroy();
                    statusRoot.destroy();
                }
                else
                {
                    createCancelPrintDlg();
                }
            }
        }
    }
    onPrintStatusChanged:{
        console.log("onPrintStatusChanged:", printStatus);
    }
    function createTemperatureDlg(){
        var TemperatureDlg = Qt.createComponent("TTextDialog.qml").createObject(statusRoot);
        TemperatureDlg.titleText = "Lower Temp";
        TemperatureDlg.contentText = "The current low temperature will slow down the printing speed. It is recommended to reset the target temperature.";
        TemperatureDlg.leftBtntext = "Reset";
        TemperatureDlg.rightBtntext = "Cancel";
        TemperatureDlg.visible = true;
        TemperatureDlg.onLeftBtnClicked.connect(resetBtnClicked);
    }
    function createCancelPrintDlg(){
        var cancelPrintDlg = Qt.createComponent("TTextDialog.qml").createObject(statusRoot);
        cancelPrintDlg.warningMode = true;
        cancelPrintDlg.isWarningImg = true;
        cancelPrintDlg.titleText = "Warning";
        cancelPrintDlg.contentText = "The printer will stop printing and you cannot resume it. But you can reprint it later."
        cancelPrintDlg.leftBtntext = "No";
        cancelPrintDlg.rightBtntext = "Yes";
        cancelPrintDlg.visible = true;
        cancelPrintDlg.rightBtnClicked.connect(cancelPrintBtnPressed);
    }
    //    property var statusMaterialArr: $globalFunction.materialStr.split(' ')
//    function createWarningPage()
//    {
//        warningPage.visible = false;
//        warningPage.warningMode = true;
//        warningPage.leftBtnStyleType = 1;
//        warningPage.rightBtnStyleType = 0;
//        warningPage.oneBtnStyleType = 3;
//        //warningPage.formType = 2;
//    }
    function continuePrint()
    {
        $globalFunction.sendCheckPrinterHeadMessagesCMD();
    }
    function createNotMatchDialog()
    {
        console.log("createNotMatchDialog")
        isPause = true;
        var NotMatchDialog = Qt.createComponent("TTextDialog.qml").createObject(statusRoot);
        NotMatchDialog.warningMode = true;
        NotMatchDialog.isWarningImg = true;
        NotMatchDialog.titleText = "Warning";
        NotMatchDialog.leftBtntext = "Cancel";
        NotMatchDialog.rightBtntext = "OK";
        NotMatchDialog.contentText = "The toolhead is different from the one before pausing. Please replace it with the original toolhead. Click OK when finished. ";
        NotMatchDialog.visible = true;
        NotMatchDialog.rightBtnClicked.connect(continuePrint);
    }

    function createNoticeDialog()
    {
        var NotMatchDialog = Qt.createComponent("TTextDialog.qml").createObject(statusRoot);
        NotMatchDialog.visible = true;
    }

    function cancelPrintBtnPressed()
    {
//        leftTimeStr = "N/A"
        stopPrintBtnClicked();
    }
    onProgressChanged: {
        console.log("onProgressChanged ");
        console.log(progress);
        if(progress > 0)
        {
            tempNum = timeNum * (100.00 - progress) / 100.00;
            $globalFunction.leftTime = (Math.floor(tempNum / (60 * 60))).toString() + ":" + Math.floor((tempNum % (60 * 60) / 60)).toString() + "'" //+(tempNum % (60 * 60) % 60) .toString() + "''";
        }
    }
    onStopPrintBtnClicked: {
        workSpeed = 100;
        console.log("onStopPrintBtnClicked");
        $globalFunction.stopPrinting();
    }
    function getPrintHeadMessages(HeadType,Diameter)
    {
        printerHeadType = HeadType;
        diameter = Diameter;
        console.log(HeadType,Diameter);
    }
    function showDoorOpenNotice()
    {
        var doorOpenNoticeDialog = Qt.createComponent("TTextOneBtnDialog.qml").createObject(statusRoot);
        doorOpenNoticeDialog.warningMode = false;
        doorOpenNoticeDialog.isWarningImg = false;
        doorOpenNoticeDialog.titleText = "Notice";
        doorOpenNoticeDialog.oneBtntext = "OK";
        doorOpenNoticeDialog.contentText = "The door is open, you can resume the work after closing the door."
        doorOpenNoticeDialog.visible = true;
        doorOpenNoticeDialog.oneBtnClicked.connect(doorOpenNoticeDialog.destroy);
    }

    Component.onCompleted: {
        closeAllPageFromOutside.connect(statusHead.homeBtnClicked);
        loadGcodeFile.connect($globalFunction.readyPrintint);
        $globalFunction.setCurrentStatus(operational);
        $globalFunction.setPrintHeadType.connect(getPrintHeadMessages);
        $globalFunction.checkPrintHeadMessages();
        $globalFunction.doorOpenAbnormalNotice.connect(showDoorOpenNotice);
    }
}
