<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Google Meet</title>
  <desc>Google Meet's logo in the theme's colors: its video camera in the main color with a pale middle, with a hard shadow.</desc>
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
        <path d="M2 4h13.500a2 2 0 0 1 2 2v3.200l4.900-4a1 1 0 0 1 1.600.8v12a1 1 0 0 1-1.600.8l-4.900-4v3.200a2 2 0 0 1-2 2h-13.500a2 2 0 0 1-2-2v-12a2 2 0 0 1 2-2z"/>
      </g>
      <!-- The logo's body. -->
      <path d="M2 4h13.500a2 2 0 0 1 2 2v3.200l4.900-4a1 1 0 0 1 1.600.8v12a1 1 0 0 1-1.600.8l-4.900-4v3.200a2 2 0 0 1-2 2h-13.500a2 2 0 0 1-2-2v-12a2 2 0 0 1 2-2z" fill="url(#main)"/>
      <!-- Its mark, pale. -->
      <g fill="{{ icon_paper }}">
        <path d="M4.300 8.300h8.900v7.400h-8.900z"/>
      </g>
    </g>
  </g>
</svg>
