<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Photocrowd</title>
  <desc>Photocrowd's ring of dots in the highlight color on a rounded tile in the main color, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The tile; one hard shadow, as Hype's slides. -->
    <rect x="86" y="86" width="340" height="340" rx="72" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="86" y="86" width="340" height="340" rx="72" fill="url(#main)"/>
    <!-- The ring of dots. -->
    <g fill="{{ icon_paper }}">
      <circle cx="256" cy="154" r="16"/>
      <circle cx="307" cy="168" r="16"/>
      <circle cx="343" cy="205" r="16"/>
      <circle cx="358" cy="256" r="16"/>
      <circle cx="343" cy="307" r="16"/>
      <circle cx="307" cy="343" r="16"/>
      <circle cx="256" cy="358" r="16"/>
      <circle cx="205" cy="343" r="16"/>
      <circle cx="169" cy="307" r="16"/>
      <circle cx="154" cy="256" r="16"/>
      <circle cx="169" cy="205" r="16"/>
      <circle cx="205" cy="168" r="16"/>
    </g>
    <circle cx="256" cy="256" r="24" fill="{{ icon_mark }}"/>
  </g>
</svg>
