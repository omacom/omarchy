<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>LosslessCut</title>
  <desc>A striped clapperboard on a disc.</desc>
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
    <path fill="{{ icon_body }}" d="M18 41L79 25L82 38L21 54H81V82H20Z"/>
    <path stroke="url(#main)" stroke-width="4" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M22 57H79V63H22ZM28 41L36 47M44 37L52 43M60 33L68 39"/>
    <path fill="{{ icon_mark }}" d="M34 69H69V76H34Z"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
