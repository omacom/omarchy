<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>DroidCam</title>
  <desc>A phone turned into a webcam seen from the front: a phone in the main color with a pale camera lens and a highlighted pupil, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The phone; one hard shadow, as Hype's slides. -->
    <rect x="164" y="62" width="184" height="388" rx="44" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="164" y="62" width="184" height="388" rx="44" fill="url(#main)"/>
    <rect x="226" y="82" width="60" height="10" rx="5" fill="{{ icon_shadow }}" opacity=".35"/>
    <!-- The webcam lens. -->
    <circle cx="256" cy="226" r="70" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <circle cx="256" cy="226" r="70" fill="{{ icon_paper }}"/>
    <circle cx="256" cy="226" r="42" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <circle cx="256" cy="226" r="18" fill="{{ icon_mark }}"/>
    <circle cx="298" cy="140" r="11" fill="{{ icon_mark }}"/>
    <circle cx="214" cy="140" r="7" fill="{{ icon_paper }}" opacity=".75"/>
    <rect x="214" y="386" width="84" height="10" rx="5" fill="{{ icon_shadow }}" opacity=".35"/>
  </g>
</svg>
