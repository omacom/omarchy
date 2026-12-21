<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>AnyDesk floating mark</title>
  <desc>AnyDesk's two-part mark alone in the theme colors, each piece with a hard shadow.</desc>
  <defs><linearGradient id="main" x1="0" y1="0" x2="1" y2="1"><stop stop-color="{{ icon_main }}"/><stop offset="1" stop-color="{{ icon_main_end }}"/></linearGradient></defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The diamond and its hard shadow. -->
    <g transform="translate(256 256) scale(9) translate(-24 -24)">
      <path d="M19.185 12.135 31.43 24.38 19.185 36.625 6.94 24.38Z" fill="{{ icon_shadow }}" transform="translate(0 1)"/>
      <path d="M19.185 12.135 31.43 24.38 19.185 36.625 6.94 24.38Z" fill="url(#main)"/>
      <!-- The forward chevron and its hard shadow. -->
      <path d="m28.8 13.13-2.4 2.41 8.45 8.45-8.45 8.45 2.4 2.41 10.86-10.86Z" fill="{{ icon_shadow }}" transform="translate(0 1)"/>
      <path d="m28.8 13.13-2.4 2.41 8.45 8.45-8.45 8.45 2.4 2.41 10.86-10.86Z" fill="{{ icon_paper }}"/>
    </g>
  </g>
</svg>
