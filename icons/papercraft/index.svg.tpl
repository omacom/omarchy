<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Index</title>
  <desc>Index's curved chili pepper in the highlight color on a rounded tile in the main color, with a hard shadow.</desc>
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
    <!-- The chili pepper. -->
    <g transform="translate(86 86) scale(.664) translate(0 512) scale(0.1 -0.1)">
      <path fill="{{ icon_paper }}" d="M3403 3888 c-39 -10 -78 -55 -113 -133 -48 -103 -89 -247 -90 -311 0
-62 -16 -76 -91 -81 -241 -16 -359 -162 -359 -443 0 -219 -29 -435 -75 -555
-9 -22 -18 -48 -22 -59 -13 -40 -91 -185 -138 -256 -106 -161 -321 -344 -513
-436 -157 -76 -355 -124 -509 -124 -50 0 -94 -4 -97 -9 -14 -21 265 -134 394
-160 185 -37 222 -41 354 -41 151 0 325 27 451 70 203 69 390 185 546 340 172
171 250 289 360 545 21 49 48 145 82 295 29 122 42 319 27 407 -28 170 -104
298 -220 368 -45 27 -60 42 -60 59 0 27 56 186 70 200 6 6 10 15 10 21 0 6 25
57 56 113 45 82 54 107 49 131 -11 51 -54 74 -112 59z m-303 -1003 c46 -24 55
-49 53 -156 -6 -279 -143 -596 -359 -828 -113 -121 -311 -271 -412 -311 -69
-27 -53 4 45 88 147 127 285 302 368 468 30 62 55 118 55 126 0 8 4 18 8 24
26 28 68 241 77 379 8 139 21 183 59 206 38 23 67 24 106 4z"/>
    </g>
  </g>
</svg>
