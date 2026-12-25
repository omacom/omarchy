<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>WPS Writer</title>
  <desc>The original WPS glyph above a rolled lower edge and a lighter right fold.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <g id="glyph"><g transform="translate(38 49)"><g transform="translate(0,94) scale(0.1,-0.1)"><path d="M2 928 c3 -7 56 -219 119 -471 l114 -457 116 0 117 0 25 108 c14 59 42 182 63 274 22 93 41 168 44 168 3 0 36 -124 74 -275 l68 -275 119 0 c66 0 119 3 119 8 0 8 198 886 206 915 5 15 -4 17 -89 17 l-94 0 -74 -370 c-46 -232 -77 -364 -81 -353 -4 10 -39 151 -78 313 -39 162 -75 312 -81 333 -10 37 -10 37 -93 37 -84 0 -84 0 -94 -42 -6 -24 -41 -182 -78 -352 -37 -170 -69 -305 -71 -300 -4 13 -163 723 -163 729 0 3 -43 5 -96 5 -73 0 -95 -3 -92 -12z"/></g></g></g>
    <rect id="sheet" width="256" height="256" rx="33"/>
    <path id="roll" d="M0 196H223C242 196 256 208 256 226Q256 256 223 256H33Q0 256 0 223Z"/>
  </defs>
  <g transform="translate(52 48) scale(1.59375)">
    <use href="#sheet" fill="{{ icon_shadow }}" transform="translate(0 6)"/>
    <use href="#sheet" fill="url(#main)"/>
    <use href="#sheet" fill="{{ icon_contrast }}" opacity=".255"/>
    <path d="M196 0H223Q256 0 256 33V226H196Z" fill="{{ icon_paper }}" opacity=".25"/>
    <use href="#roll" fill="{{ icon_main }}"/>
    <use href="#roll" fill="{{ icon_contrast }}" opacity=".4"/>
    <path d="M196 196H223C242 196 256 208 256 226S242 256 226 256S196 243 196 226Z" fill="{{ icon_main }}" opacity=".75"/>
    <use href="#glyph" fill="{{ icon_paper }}" transform="translate(98 98) scale(1.055) translate(-98 -98)"/>
  </g>
</svg>
