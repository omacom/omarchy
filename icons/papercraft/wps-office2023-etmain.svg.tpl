<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>WPS Spreadsheets</title>
  <desc>The original WPS glyph above a rolled lower edge and a lighter right fold.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <g id="glyph"><g transform="translate(54 43)"><g transform="translate(0,110) scale(0.1,-0.1)"><path d="M313 1085 c-206 -45 -318 -218 -257 -397 39 -115 138 -176 386 -237 208 -52 238 -68 238 -129 0 -94 -178 -151 -331 -106 -69 20 -118 57 -138 105 -16 39 -16 39 -114 39 -98 0 -98 0 -92 -37 11 -65 63 -159 109 -200 182 -160 515 -161 673 -3 65 64 88 121 87 210 0 88 -22 138 -80 190 -56 48 -124 76 -299 121 -217 55 -259 78 -259 145 0 74 91 120 224 112 100 -6 160 -38 184 -98 16 -40 16 -40 112 -40 97 0 97 0 91 45 -29 208 -275 336 -534 280z"/></g></g></g>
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
