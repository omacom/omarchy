<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Theme Studio</title>
  <desc>A painter's palette seen from the front: a dark board with a thumb hole, dabs of paint in the main color, the accent and the ink, and a brush lying across its corner, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <!-- The board, with its thumb hole cut out; one hard shadow, as Game Vibes' shell. -->
  <path d="M248 62C128 62 38 146 38 260C38 374 126 458 240 458C284 458 304 432 298 400C292 366 312 342 350 342H396C446 342 474 310 474 258C474 146 374 62 248 62ZM216 334A34 34 0 1 1 216 402A34 34 0 1 1 216 334Z" fill-rule="evenodd" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
  <path d="M248 62C128 62 38 146 38 260C38 374 126 458 240 458C284 458 304 432 298 400C292 366 312 342 350 342H396C446 342 474 310 474 258C474 146 374 62 248 62ZM216 334A34 34 0 1 1 216 402A34 34 0 1 1 216 334Z" fill-rule="evenodd" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
  <!-- Dabs of paint. -->
  <circle cx="116" cy="286" r="38" fill="{{ icon_ink }}"/>
  <circle cx="148" cy="184" r="42" fill="{{ icon_mark }}"/>
  <circle cx="254" cy="140" r="46" fill="url(#main)"/>
  <circle cx="376" cy="268" r="36" fill="{{ icon_ink }}" opacity=".55"/>
  <!-- The brush: handle, ferrule, and a tip still wet with the main color. -->
  <g transform="rotate(45 330 200)">
    <rect x="316" y="16" width="28" height="154" rx="14" fill="{{ icon_mark }}" stroke="{{ icon_body }}" stroke-width="8"/>
    <rect x="312" y="150" width="36" height="42" rx="6" fill="{{ icon_ink }}" stroke="{{ icon_body }}" stroke-width="8"/>
    <path d="M312 196H348Q356 236 330 272Q304 236 312 196Z" fill="url(#main)" stroke="{{ icon_body }}" stroke-width="8" stroke-linejoin="round"/>
  </g>
</svg>
