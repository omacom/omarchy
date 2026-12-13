import QtQuick

// Fixed wiring diagram. A moving pulse is present only on a positively metered, live branch.
Canvas {
    id: diagram
    property var metrics: ({})
    property bool sampled: false
    readonly property var activeSignals: ["production", "import", "export", "charge", "discharge", "load"]
    readonly property bool hasFlow: sampled && activeSignals.some(key => isFlowing(key))
    property int phase: 0

    function isFlowing(key) {
        const signal = metrics[key]
        return sampled && !!signal && signal.live === true && typeof signal.value === "number" && signal.value > 0
    }
    onMetricsChanged: requestPaint()
    onSampledChanged: requestPaint()
    onVisibleChanged: if (visible) requestPaint()
    onWidthChanged: requestPaint()
    onHeightChanged: requestPaint()
    Timer {
        interval: 167
        repeat: true
        running: diagram.visible && diagram.hasFlow
        onTriggered: {
            diagram.phase = (diagram.phase + 1) % 18
            diagram.requestPaint()
        }
    }

    onPaint: {
        const c = getContext("2d")
        c.reset()
        c.clearRect(0, 0, width, height)
        c.scale(width / 885, height / 354)
        const muted = "#8a8298", track = "#524b60", grid = "#343044", white = "#f3e6d3"
        const pv = "#ffce9a", utility = "#8caee1", battery = "#b8a9ef", house = "#ffab57"
        function text(label, x, y, sz, color, align) {
            c.save()
            c.translate(x,y)
            c.scale(0.82,1)
            c.font = "bold " + sz + 'px "Liberation Sans"'
            c.fillStyle = color
            c.textAlign = align || "left"
            c.fillText(label,0,0)
            c.restore()
        }
        function line(points, color, weight) {
            c.beginPath()
            c.moveTo(points[0][0],points[0][1])
            for (let i=1; i<points.length; i++) c.lineTo(points[i][0],points[i][1])
            c.strokeStyle = color
            c.lineWidth = weight
            c.lineJoin = "round"
            c.lineCap = "round"
            c.stroke()
        }
        function ring(x,y,r,color,weight) {
            c.beginPath()
            c.arc(x,y,r,0,Math.PI*2)
            c.strokeStyle=color
            c.lineWidth=weight
            c.stroke()
        }
        function fill(x,y,w,h,color) {
            c.fillStyle=color
            c.fillRect(x,y,w,h)
        }
        function path(key, points, color) {
            line(points, track, 3)
            if (!diagram.isFlowing(key)) return
            line(points, color, 2)
            // Move by path length, preserving direction through each junction.
            const lengths=[]
            let total=0
            for (let i=1; i<points.length; i++) {
                const dx=points[i][0]-points[i-1][0], dy=points[i][1]-points[i-1][1]
                lengths.push(Math.sqrt(dx*dx+dy*dy))
                total+=lengths[i-1]
            }
            for (const offset of [0, 0.5]) {
                let at=(diagram.phase/18+offset)%1*total
                for (let i=0; i<lengths.length; i++) {
                    if (at<=lengths[i]) {
                        const t=at/lengths[i]
                        const x=points[i][0]+(points[i+1][0]-points[i][0])*t
                        const y=points[i][1]+(points[i+1][1]-points[i][1])*t
                        c.fillStyle=white
                        c.beginPath()
                        c.arc(x,y,4,0,Math.PI*2)
                        c.fill()
                        break
                    }
                    at-=lengths[i]
                }
            }
        }
        function measure(key, unit) {
            const sensor=diagram.metrics[key]
            if (!sensor || typeof sensor.value!=="number") return "—"
            const reading = key === "soc" ? sensor.value.toFixed(0) : Number(sensor.value.toFixed(1)).toString()
            return reading + unit + (diagram.sampled && sensor.live ? "" : "  ·  STALE")
        }
        function stationHeader(x,y,label,color) {
            fill(x,y-13,11,12,color)
            text(label,x+19,y,21,color)
            fill(x,y+8,197,1,grid)
        }
        function field(x,y,label,key,unit) {
            text(label,x,y,15,muted)
            text(measure(key,unit),x+73,y,18,white)
        }

        // Three separately measured sources/destinations join an EPS distribution bus.
        path("production",[[185,71],[268,71],[344,145],[391,145]],pv)
        path("import",[[185,241],[260,241],[324,180],[389,180]],utility)
        path("export",[[389,193],[331,193],[266,254],[185,254]],utility)
        path("charge",[[490,145],[541,145],[608,78],[687,78]],battery)
        path("discharge",[[687,65],[601,65],[534,132],[490,132]],battery)
        path("load",[[490,180],[544,180],[617,249],[687,249]],house)

        // Central bus with a fixed schematic symbol, independent of the measured branches.
        ring(440,162,54,grid,2)
        ring(440,162,46,"#b5a2bf",4)
        ring(440,162,35,track,1)
        for (let i=-2;i<=2;i++) {
            const w=48-Math.abs(i)*8
            fill(440-w/2,160+i*9,w,4,i===0 ? pv : "#9a87a5")
        }
        text("EPS BUS",440,247,22,pv,"center")

        stationHeader(4,24,"SOLAR ARRAY",pv)
        line([[20,67],[95,67],[86,91],[11,91],[20,67]],pv,2)
        for (let i=1;i<=3;i++) line([[20+i*18,68],[11+i*18,90]],pv,1)
        line([[16,79],[90,79]],pv,1)
        line([[50,92],[47,103],[68,103]],pv,2)
        field(4,131,"OUTPUT","production"," W")

        stationHeader(4,199,"UTILITY GRID",utility)
        line([[25,271],[49,217],[74,271]],utility,2)
        line([[29,242],[68,242],[49,225],[31,242],[64,259],[36,259],[62,242]],utility,1.5)
        line([[20,231],[78,231]],utility,2)
        field(4,298,"IMPORT","import"," W")
        field(4,321,"EXPORT","export"," W")

        stationHeader(687,24,"BATTERY BANK",battery)
        line([[711,48],[774,48],[774,85],[711,85],[711,48]],battery,2)
        fill(775,57,6,18,battery)
        const soc=diagram.metrics.soc
        if (soc && typeof soc.value==="number") {
            const w=54*Math.min(100,Math.max(0,soc.value))/100
            fill(715,53,w,27,diagram.sampled && soc.live ? battery : muted)
        }
        text(measure("soc","%"),710,106,18,white)
        field(687,131,"CHARGE","charge"," W")
        field(687,154,"SUPPLY","discharge"," W")

        stationHeader(687,199,"HOUSE LOAD",house)
        line([[702,245],[741,217],[780,245]],house,3)
        line([[712,238],[712,268],[769,268],[769,238]],house,2)
        line([[736,268],[736,249],[748,249],[748,268]],house,2)
        field(687,298,"DEMAND","load"," W")
        fill(4,332,877,1,grid)
        const signals = Object.values(diagram.metrics).filter(sensor => sensor && typeof sensor.value === "number")
        const live = signals.filter(sensor => diagram.sampled && sensor.live)
        if (!signals.length)
            text("HOME ASSISTANT   /   NO SOLAR TELEMETRY",4,352,15,muted)
        else if (!live.length)
            text("HOME ASSISTANT   /   LAST RECORDED VALUES",4,352,15,muted)
        else
            text("HOME ASSISTANT   /   MEASURED ENERGY FLOW",4,352,15,muted)
        text("LIVE CHANNELS   " + live.length + " / " + signals.length,880,352,15,muted,"right")
    }
}
