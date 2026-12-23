<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Browser</title>
  <desc>A globe seen from the front: a disc in the main color with meridians and parallels, a highlight band at its equator, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The globe; one hard shadow, as Hype's slides. -->
    <circle cx="256" cy="256" r="168" fill="{{ icon_shadow }}" transform="translate(0 10)"/>
    <circle cx="256" cy="256" r="168" fill="url(#main)"/>
    <!-- The equator, in the highlight, ending on the globe's edge. -->
    <path d="M88.8 240H423.2A168 168 0 0 1 423.2 272H88.8A168 168 0 0 1 88.8 240Z" fill="{{ icon_mark }}"/>
    <!-- Meridians and parallels. -->
    <g fill="{{ icon_shadow }}" opacity=".35">
      <ellipse cx="256" cy="256" rx="72" ry="161" fill="none" stroke="{{ icon_shadow }}" stroke-width="14"/>
      <path d="M249 88.2H263V423.8H249ZM112.3 169H399.7A168 168 0 0 1 407.3 183H104.7A168 168 0 0 1 112.3 169ZM104.7 329H407.3A168 168 0 0 1 399.7 343H112.3A168 168 0 0 1 104.7 329Z"/>
    </g>
  </g>
</svg>
