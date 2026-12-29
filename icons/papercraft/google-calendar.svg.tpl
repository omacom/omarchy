<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Google Calendar</title>
  <desc>Google Calendar's logo in the theme's colors: its square frame in the main color around a pale page reading 31, with a hard shadow.</desc>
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
        <path d="M3.500 1h17a2.500 2.500 0 0 1 2.500 2.500v17a2.500 2.500 0 0 1-2.500 2.500h-17a2.500 2.500 0 0 1-2.500-2.500v-17a2.500 2.500 0 0 1 2.500-2.500z"/>
      </g>
      <!-- The logo's body. -->
      <path d="M3.500 1h17a2.500 2.500 0 0 1 2.500 2.500v17a2.500 2.500 0 0 1-2.500 2.500h-17a2.500 2.500 0 0 1-2.500-2.500v-17a2.500 2.500 0 0 1 2.500-2.500z" fill="url(#main)"/>
      <!-- Its mark, pale. -->
      <g fill="{{ icon_paper }}">
        <path d="M5.200 5.200h13.600v13.600h-13.600z"/>
      </g>
      <!-- What is written on it. -->
      <path d="M7.500 8.700h3.700l-2 2.700a2.050 2.050 0 1 1-1.900 2.900M14.300 9.700l1.900-1.200v7.200" fill="none" stroke="{{ icon_main }}" stroke-width="1.700" stroke-linecap="round" stroke-linejoin="round"/>
    </g>
  </g>
</svg>
