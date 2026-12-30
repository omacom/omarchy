<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>WPS PDF</title>
  <desc>The original WPS glyph above a rolled lower edge and a lighter right fold.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <g id="glyph"><g transform="translate(34 36)"><g transform="translate(0,124) scale(0.1,-0.1)"><path d="M500 971 l0 -269 -118 -3 c-109 -4 -122 -6 -184 -37 -77 -38 -130 -92 -167 -171 -37 -81 -37 -201 0 -282 37 -79 90 -133 167 -171 66 -33 66 -33 284 -36 l218 -3 0 250 0 251 129 0 c196 0 295 39 376 150 151 206 56 496 -186 571 -52 16 -94 19 -290 19 l-229 0 0 -269z m490 46 c117 -62 117 -232 0 -294 -38 -20 -57 -23 -167 -23 l-123 0 0 170 0 170 123 0 c110 0 129 -3 167 -23z m-490 -667 l0 -150 -91 0 c-146 0 -204 43 -204 150 0 108 57 149 203 150 l92 0 0 -150z"/></g></g></g>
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
