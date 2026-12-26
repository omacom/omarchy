<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Disk Usage Analyzer</title>
  <desc>Disk usage shown as a striped pie chart.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M0 50a50 50 0 1 0 100 0a50 50 0 1 0 -100 0Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_mark }}" d="M50 0A50 50 0 0 0 4.2 70H24L50 50Z"/>
    <path fill="{{ icon_paper }}" d="M50 50H100A50 50 0 0 1 4.2 70H24Z"/>
    <path fill="{{ icon_contrast }}" d="M14 70H27L57 99Q44 100 42 99ZM39 61H53L82 88L74 94ZM69 61H83L95 73L89 81Z"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
