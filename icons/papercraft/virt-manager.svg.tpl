<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Virtual Machine Manager</title>
  <desc>A folded VM monogram.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M0 33H14L24 56L34 33H47L31 69H17ZM36 69L52 33H64L70 48L76 33H86L100 69H87L81 51L74 69H66L58 50L50 69Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_mark }}" d="M52 33H64L78 69H66ZM76 33H87L100 69H87Z"/>
  </g>
</svg>
