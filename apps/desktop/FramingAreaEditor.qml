import QtQuick

// Draws the user-selected maximum camera framing area over the live preview.
// The crop engine constrains its output to 16:9 inside this selected boundary.
Item {
    id: editor
    required property rect viewport
    required property rect area
    required property color stroke
    signal areaSelected(rect bounds)
    property point first
    property point last
    readonly property rect selection: pad.pressed
        ? Qt.rect(Math.min(first.x,last.x),Math.min(first.y,last.y),
                  Math.abs(first.x-last.x),Math.abs(first.y-last.y)) : area
    function sourcePoint(x,y) {
        const col=(x/width-viewport.x)/viewport.width
        const row=(y/height-viewport.y)/viewport.height
        return Qt.point(Math.max(0,Math.min(1,col)),Math.max(0,Math.min(1,row)))
    }
    Rectangle {
        x:(editor.viewport.x+editor.selection.x*editor.viewport.width)*editor.width
        y:(editor.viewport.y+editor.selection.y*editor.viewport.height)*editor.height
        width:editor.selection.width*editor.viewport.width*editor.width
        height:editor.selection.height*editor.viewport.height*editor.height
        color:Qt.alpha(editor.stroke,0.16)
        border.color:editor.stroke
        border.width:2
    }
    MouseArea {
        id:pad
        anchors.fill:parent
        preventStealing:true
        cursorShape:Qt.CrossCursor
        onPressed:mouse=>{ editor.first=editor.sourcePoint(mouse.x,mouse.y); editor.last=editor.first }
        onPositionChanged:mouse=>{
            if (!pressed) return
            const startX=(editor.viewport.x+editor.first.x*editor.viewport.width)*editor.width
            const startY=(editor.viewport.y+editor.first.y*editor.viewport.height)*editor.height
            let dx=mouse.x-startX, dy=mouse.y-startY
            if (Math.abs(dx)>Math.abs(dy)*(16/9)) dy=Math.sign(dy || 1)*Math.abs(dx)*9/16
            else dx=Math.sign(dx || 1)*Math.abs(dy)*16/9
            editor.last=editor.sourcePoint(startX+dx,startY+dy)
        }
        onReleased:mouse=>{
            const startX=(editor.viewport.x+editor.first.x*editor.viewport.width)*editor.width
            const startY=(editor.viewport.y+editor.first.y*editor.viewport.height)*editor.height
            let dx=mouse.x-startX, dy=mouse.y-startY
            if (Math.abs(dx)>Math.abs(dy)*(16/9)) dy=Math.sign(dy || 1)*Math.abs(dx)*9/16
            else dx=Math.sign(dx || 1)*Math.abs(dy)*16/9
            const end=editor.sourcePoint(startX+dx,startY+dy)
            const bounds=Qt.rect(Math.min(editor.first.x,end.x),Math.min(editor.first.y,end.y),
                Math.abs(editor.first.x-end.x),Math.abs(editor.first.y-end.y))
            if(bounds.width>=0.05 && bounds.height>=0.05) editor.areaSelected(bounds)
        }
    }
}
