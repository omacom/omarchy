<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Google Drive</title>
  <desc>Google Drive's logo in the theme's colors: its triangle of three bars in the main color over a pale center, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The logo's own drawing, on its 24 unit square. -->
    <g transform="translate(88 88) scale(14)">
      <!-- Its silhouette, as one hard shadow, as Hype's slides. -->
      <g fill="{{ icon_shadow }}" transform="translate(0 .6)">
        <path d="M8.250 1.500h7.500L24 15.500 19.750 23H4.250L0 15.700z"/>
      </g>
      <!-- What the logo leaves open, pale. -->
      <g fill="{{ icon_paper }}">
        <path d="M8.250 1.500h7.500L24 15.500 19.750 23H4.250L0 15.700z"/>
      </g>
      <!-- The logo's body. -->
      <path d="M8.250 1.500h7.500L24 15.500h-7.500zM7.100 3.300l3.750 6.500L3.750 22.300 0 15.700zM8.500 16.600H23.500l-3.750 6.400H4.850z" fill="url(#main)"/>
    </g>
  </g>
</svg>
