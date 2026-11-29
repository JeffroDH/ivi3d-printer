import QtQuick 2.9

Canvas {
    property color arcColor: "#193ADD"
    property color arcBackgroundColor: "#DDDDDD"
    property int arcWidth: 8
    // iviPct >= 0: the bridge's M73 percent replaces the stock sent-bytes percent
    property real iviPct: -1
    property int progress: (iviPct >= 0 ? iviPct : $globalFunction.progress) * 3.6
    property real radius: 104
    property bool anticlockwise: false
    property alias interval: timer.interval
    property string status: "Free"

    id: canvas
    width: 2*radius + arcWidth
    height: 2*radius + arcWidth

    Text{
        anchors.top: parent.top
        anchors.topMargin: 50
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: 72
        font.family: "SF Pro Display";
        color: "#193ADD"
        text: status === "Free" ? "0%" : (iviPct >= 0 ? Math.floor(iviPct + 0.0001) : Math.floor((parent.progress / 3.6))) + "%"
    }
    Text{
        anchors.top: parent.top
        anchors.topMargin: 136
        anchors.horizontalCenter: parent.horizontalCenter
        font.pixelSize: 22
        font.family: "SF Pro Display";
        color: "#666666"
        text: status
    }
    Timer{
        id: timer
        running: false
        repeat: true
        interval: 5
        onTriggered:{
            parent.progress++;
            if (parent.progress > 360){
                onStop();
                return;
            }
            parent.requestPaint();
        }
    }

    function isRunning(){
        return(timer.running)
    }

    function onStart(){
        progress = 0;
        var ctx = getContext("2d");
        ctx.clearRect(0,0,width,height);
        timer.running = true;
    }

    function onStop(){
        timer.running = false;
    }

    onPaint: {
        var ctx = getContext("2d")
        ctx.clearRect(0,0,width,height)
        ctx.beginPath()
        ctx.strokeStyle = arcBackgroundColor
        ctx.lineWidth = arcWidth
        ctx.arc(width/2,height/2,radius,0,Math.PI*2,anticlockwise)
        ctx.stroke()

        var r = progress*Math.PI/180
        ctx.beginPath()
        ctx.strokeStyle = arcColor
        ctx.lineWidth = arcWidth

        ctx.arc(width/2,height/2,radius,0-90*Math.PI/180,r-90*Math.PI/180,anticlockwise)
        ctx.stroke()
    }
    onProgressChanged: requestPaint();
}
