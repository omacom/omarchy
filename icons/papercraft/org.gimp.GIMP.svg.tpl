<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>GIMP</title>
  <desc>Wilber with a brush in his mouth.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M7 49Q22 48 25 17Q58 48 95 5Q106 83 53 84Q15 85 7 49Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_paper }}" d="M24 47a12 12 0 1 0 24 0a12 12 0 1 0 -24 0ZM48 44a14 14 0 1 0 28 0a14 14 0 1 0 -28 0Z"/>
    <path fill="{{ icon_contrast }}" d="M31 45a7 7 0 1 0 14 0a7 7 0 1 0 -14 0ZM57 41a8 8 0 1 0 16 0a8 8 0 1 0 -16 0ZM1 54a11 11 0 1 0 22 0a11 11 0 1 0 -22 0Z"/>
    <path fill="{{ icon_paper }}" d="M5 50a4 4 0 1 0 8 0a4 4 0 1 0 -8 0ZM36 42a2 2 0 1 0 4 0a2 2 0 1 0 -4 0ZM61 38a3 3 0 1 0 6 0a3 3 0 1 0 -6 0Z"/>
    <path fill="{{ icon_contrast }}" d="M39 69Q53 74 71 60Q60 81 39 69Z"/>
    <path stroke="{{ icon_orange }}" stroke-width="6" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M65 68L89 85"/>
    <path fill="{{ icon_mark }}" d="M83 81Q99 76 99 99Q80 95 83 81Z"/>
  </g>
</svg>
