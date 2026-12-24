<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>WPS Mind Map</title>
  <desc>The original WPS glyph above a rolled lower edge and a lighter right fold.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <g id="glyph"><g transform="translate(39 39)"><g transform="translate(0,118) scale(0.1,-0.1)"><path d="M575 1080 l-100 -100 253 0 252 0 0 -60 c0 -60 0 -60 -85 -60 l-85 0 0 -100 0 -100 185 0 185 0 0 260 0 260 -253 0 -252 0 -100 -100z M0 590 l0 -270 330 0 330 0 0 270 0 270 -330 0 -330 0 0 -270z m460 0 l0 -70 -130 0 -130 0 0 70 0 70 130 0 130 0 0 -70z M810 420 l0 -100 85 0 c85 0 85 0 85 -60 l0 -60 -252 0 -253 0 100 -100 100 -100 252 0 253 0 0 260 0 260 -185 0 -185 0 0 -100z"/></g></g></g>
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
