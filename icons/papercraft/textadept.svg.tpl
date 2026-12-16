<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Textadept</title>
  <desc>Textadept's planet-and-orbit mark in the theme's colors: a tilted oval in the main color holding a pale t, an orbit line and a highlighted satellite dot, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The oval; one hard shadow, as Hype's slides. -->
    <g transform="translate(0 8)">
      <ellipse cx="256" cy="256" rx="156" ry="106" transform="rotate(-17 256 256)" fill="{{ icon_shadow }}"/>
    </g>
    <ellipse cx="256" cy="256" rx="156" ry="106" transform="rotate(-17 256 256)" fill="url(#main)"/>
    <!-- The t. -->
    <path d="M254 176V304Q254 340 294 330" fill="none" stroke="{{ icon_paper }}" stroke-width="28" stroke-linecap="round"/>
    <path d="M212 224H300" fill="none" stroke="{{ icon_paper }}" stroke-width="24" stroke-linecap="round"/>
    <!-- The orbit and satellite. -->
    <g transform="rotate(22 256 256)">
      <ellipse cx="256" cy="256" rx="204" ry="72" fill="none" stroke="{{ icon_mark }}" stroke-width="12"/>
      <circle cx="78" cy="192" r="22" fill="{{ icon_red }}"/>
    </g>
  </g>
</svg>
