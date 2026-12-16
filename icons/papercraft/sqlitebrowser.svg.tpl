<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>DB Browser for SQLite</title>
  <desc>A database seen from the front: a tall cylinder in the main color with pale rims and a highlighted SQL row, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The database cylinder; one hard shadow, as Hype's slides. -->
    <path d="M122 146c0-27 60-48 134-48s134 21 134 48v210c0 27-60 48-134 48s-134-21-134-48Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M122 146c0-27 60-48 134-48s134 21 134 48v210c0 27-60 48-134 48s-134-21-134-48Z" fill="url(#main)"/>
    <ellipse cx="256" cy="146" rx="134" ry="48" fill="{{ icon_main_end }}"/>
    <ellipse cx="256" cy="146" rx="88" ry="26" fill="{{ icon_paper }}"/>
    <!-- The stacked disks. -->
    <path d="M124 214c24 22 75 36 132 36s108-14 132-36M124 286c24 22 75 36 132 36s108-14 132-36" fill="none" stroke="{{ icon_shadow }}" stroke-width="14" opacity=".38"/>
    <!-- A highlighted SQL row. -->
    <rect x="186" y="318" width="140" height="34" rx="17" fill="{{ icon_paper }}"/>
    <rect x="204" y="332" width="58" height="10" rx="5" fill="{{ icon_mark }}"/>
  </g>
</svg>
