<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Stremio</title>
  <desc>Stremio's diamond mark in the theme's colors: a rounded diamond in the main color with a pale play triangle, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <g transform="translate(85 85) scale(14.25)">
      <!-- The diamond; one hard shadow, as Hype's slides. -->
      <path d="M12 0a1.2 1.2 0 0 0-.85.354L.353 11.15c-.47.47-.47 1.227 0 1.697L11.15 23.647a1.2 1.2 0 0 0 1.7 0l10.797-10.8c.47-.47.47-1.226 0-1.696L12.85.354A1.2 1.2 0 0 0 12 0Z" fill="{{ icon_shadow }}" transform="translate(0 .56)"/>
      <path d="M12 0a1.2 1.2 0 0 0-.85.354L.353 11.15c-.47.47-.47 1.227 0 1.697L11.15 23.647a1.2 1.2 0 0 0 1.7 0l10.797-10.8c.47-.47.47-1.226 0-1.696L12.85.354A1.2 1.2 0 0 0 12 0Z" fill="url(#main)"/>
      <!-- The play triangle, pale. -->
      <path d="M9.4 7.6 15.2 12 9.4 16.4Z" fill="{{ icon_paper }}" stroke="{{ icon_paper }}" stroke-width="1.6" stroke-linejoin="round"/>
    </g>
  </g>
</svg>
