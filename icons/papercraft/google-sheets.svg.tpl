<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Google Sheets</title>
  <desc>Google Sheets' logo in the theme's colors: its page in the main color with a pale folded corner and a pale table, with a hard shadow.</desc>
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
        <path d="M5 0h9.500l6.500 6.500v15.500a2 2 0 0 1-2 2h-14a2 2 0 0 1-2-2v-20a2 2 0 0 1 2-2z"/>
      </g>
      <!-- The logo's body. -->
      <path d="M5 0h9.500l6.500 6.500v15.500a2 2 0 0 1-2 2h-14a2 2 0 0 1-2-2v-20a2 2 0 0 1 2-2z" fill="url(#main)"/>
      <!-- Its mark, pale. -->
      <g fill="{{ icon_paper }}">
        <path d="M14.500 0v5a1.500 1.500 0 0 0 1.500 1.500h5z"/>
        <path d="M6.500 10h11v9.500h-11zM8.100 11.600v2.350h3.100v-2.350zM12.800 11.600v2.350h3.100v-2.350zM8.100 15.550v2.350h3.100v-2.350zM12.800 15.550v2.350h3.100v-2.350z"/>
      </g>
    </g>
  </g>
</svg>
