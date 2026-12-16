<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>MarkText</title>
  <desc>MarkText's angular M mark in the highlight color inside a round tile in the main color, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The round tile; one hard shadow, as Hype's slides. -->
    <circle cx="256" cy="256" r="170" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <circle cx="256" cy="256" r="170" fill="url(#main)"/>
    <!-- The angular M. -->
    <path d="M150 352V152L256 242L362 152V352H316V222L256 274L196 222V352Z" fill="{{ icon_paper }}"/>
  </g>
</svg>
