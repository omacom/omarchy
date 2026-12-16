<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Strata</title>
  <desc>Strata's layered S mark in the theme's colors: a dark tile with the angular ribbons in the main color and highlighted facets, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The tile; one hard shadow, as Hype's slides. -->
    <rect x="76" y="76" width="360" height="360" rx="80" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="76" width="360" height="360" rx="80" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="4"/>
    <g transform="translate(256 256) scale(1.5) translate(-142 -142)">
      <g transform="translate(28.4 26) scale(0.8)">
        <path d="M38 82 142 22 174 40 70 100v24l104 62-32 18L38 142Z" fill="url(#main)"/>
        <path d="M142 88l104 60v60l-104 60-32-18 104-60v-24l-104-60Z" fill="{{ icon_main_end }}"/>
        <path d="M174 74l32-18 40 23v36l-72-41Z" fill="{{ icon_mark }}"/>
        <path d="M38 176l72 42-32 18-40-23Z" fill="{{ icon_paper }}"/>
      </g>
    </g>
  </g>
</svg>
