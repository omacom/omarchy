<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Podcaster</title>
  <desc>Podcaster's broadcast mark in the theme's colors: a disc with radiating arcs, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(0 10)" fill="none" stroke="{{ icon_shadow }}" stroke-width="34" stroke-linecap="round">
    <path d="M256 108a148 148 0 0 1 105 253"/>
    <path d="M256 108a148 148 0 0 0-105 253"/>
    <path d="M256 36a220 220 0 0 1 156 376" opacity="0.55"/>
    <path d="M256 36a220 220 0 0 0-156 376" opacity="0.55"/>
  </g>
  <circle cx="256" cy="266" r="52" fill="{{ icon_shadow }}"/>
  <g fill="none" stroke="url(#main)" stroke-width="34" stroke-linecap="round">
    <path d="M256 108a148 148 0 0 1 105 253"/>
    <path d="M256 108a148 148 0 0 0-105 253"/>
    <path d="M256 36a220 220 0 0 1 156 376" opacity="0.55"/>
    <path d="M256 36a220 220 0 0 0-156 376" opacity="0.55"/>
  </g>
  <circle cx="256" cy="256" r="52" fill="url(#main)"/>
</svg>
