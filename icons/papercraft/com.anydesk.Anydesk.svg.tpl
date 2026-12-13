<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>AnyDesk</title>
  <desc>AnyDesk's logo in the theme's colors: its two nested chevrons in the main color, with a hard shadow.</desc>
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
        <path d="M8.322 3.677L0 12l8.322 8.323L16.645 12z"/>
        <path d="M15.693 3.687l-1.849 1.85l6.49 6.456l-6.49 6.49l1.85 1.817L24 11.993Z"/>
      </g>
      <!-- What the logo leaves open, pale. -->
      <g fill="{{ icon_paper }}">
        <path d="M8.322 3.677L0 12l8.322 8.323L16.645 12z"/>
        <path d="M15.693 3.687l-1.849 1.85l6.49 6.456l-6.49 6.49l1.85 1.817L24 11.993Z"/>
      </g>
      <!-- The logo itself. -->
      <path d="M8.322 3.677L0 12l8.322 8.323L16.645 12zm7.371.01l-1.849 1.85 6.49 6.456-6.49 6.49 1.85 1.817L24 11.993Z" fill="url(#main)"/>
    </g>
  </g>
</svg>
