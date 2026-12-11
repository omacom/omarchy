<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Music</title>
  <desc>A record in pixels on a dark tile with a hard shadow: a disc in ordered dither in the main color, most full at the bottom left, with a red center mark.</desc>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The tile; one hard shadow, as the terminals. -->
    <rect x="84" y="84" width="344" height="344" rx="26" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="84" y="84" width="344" height="344" rx="26" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- The record: a 16 by 16 grid of 20 unit pixels. Each color is one path of
         rectangles, with a hairline stroke of its own so no seam shows between neighbors. -->
    <g shape-rendering="crispEdges">
      <path fill="{{ icon_main }}" stroke="{{ icon_main }}" d="M196 116h20v20h-20zM236 116h20v20h-20zM276 116h20v20h-20zM156 136h40v20h-40zM216 136h20v20h-20zM256 136h20v20h-20zM296 136h20v20h-20zM336 136h20v20h-20zM156 156h20v20h-20zM196 156h20v20h-20zM236 156h20v20h-20zM276 156h20v20h-20zM316 156h20v20h-20zM136 176h100v20h-100zM256 176h60v20h-60zM336 176h20v20h-20zM116 196h20v20h-20zM156 196h20v20h-20zM196 196h20v20h-20zM236 196h20v20h-20zM276 196h20v20h-20zM316 196h20v20h-20zM356 196h20v20h-20zM116 216h80v20h-80zM296 216h20v20h-20zM336 216h20v20h-20zM376 216h20v20h-20zM116 236h20v20h-20zM156 236h20v20h-20zM196 236h20v20h-20zM316 236h20v20h-20zM356 236h20v20h-20zM116 256h100v20h-100zM296 256h20v20h-20zM336 256h60v20h-60zM116 276h20v20h-20zM156 276h60v20h-60zM316 276h20v20h-20zM356 276h20v20h-20zM116 296h160v20h-160zM296 296h60v20h-60zM376 296h20v20h-20zM136 316h40v20h-40zM196 316h20v20h-20zM236 316h20v20h-20zM276 316h20v20h-20zM316 316h20v20h-20zM356 316h20v20h-20zM136 336h240v20h-240zM156 356h60v20h-60zM236 356h60v20h-60zM316 356h20v20h-20zM196 376h120v20h-120z"/>
      <path fill="{{ icon_red }}" stroke="{{ icon_red }}" d="M236 236h40v40h-40z"/>
    </g>
  </g>
</svg>
