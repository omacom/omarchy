<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512" shape-rendering="crispEdges">
  <title>Application</title>
  <desc>A generic application window in pixels: a dark frame with a titlebar in the main color and buttons and mark in the highlight.</desc>
  <!-- A 16 by 16 grid of 28 unit pixels. Each color is one path of rectangles,
       with a hairline stroke of its own so no seam shows between neighbors. -->
  <path fill="{{ icon_main }}" stroke="{{ icon_main }}" d="M60 88h308v28h-308zM396 88h28v28h-28z"/>
  <path fill="{{ icon_mark }}" stroke="{{ icon_mark }}" d="M368 88h28v28h-28zM424 88h28v28h-28zM228 256h56v56h-56z"/>
  <path fill="{{ icon_body }}" stroke="{{ icon_body }}" d="M60 116h392v84h-392zM60 200h112v168h-112zM340 200h112v168h-112zM200 228h112v28h-112zM200 256h28v56h-28zM284 256h28v56h-28zM200 312h112v28h-112zM60 368h392v56h-392z"/>
  <path fill="{{ icon_edge }}" stroke="{{ icon_edge }}" d="M32 60h448v28h-448zM32 88h28v364h-28zM452 88h28v364h-28zM172 200h168v28h-168zM172 228h28v112h-28zM312 228h28v112h-28zM172 340h168v28h-168zM60 424h392v28h-392z"/>
</svg>
