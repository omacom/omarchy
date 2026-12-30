<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>WPS OFD</title>
  <desc>The original WPS glyph above a rolled lower edge and a lighter right fold.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <g id="glyph"><g transform="translate(36 37)"><g transform="translate(0,123) scale(0.1,-0.1)"><path d="M460 1210 c-96 -35 -177 -119 -205 -212 -8 -29 -15 -90 -15 -140 l0 -88 -120 0 -120 0 0 -100 0 -100 120 0 120 0 0 -285 0 -285 100 0 100 0 0 285 0 285 110 0 110 0 0 100 0 100 -62 0 c-98 0 -158 50 -158 130 0 80 60 130 158 130 l62 0 0 100 0 100 -72 0 c-47 -1 -93 -8 -128 -20z M820 1131 l0 -101 60 0 c72 0 113 -19 140 -63 38 -61 18 -140 -43 -177 -23 -14 -50 -20 -94 -20 l-63 0 0 -101 0 -101 88 4 c143 7 250 76 305 196 34 73 31 198 -6 273 -57 118 -157 180 -299 187 l-88 4 0 -101z"/></g></g></g>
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
