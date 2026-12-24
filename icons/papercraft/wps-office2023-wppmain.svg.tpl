<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>WPS Presentation</title>
  <desc>The original WPS glyph above a rolled lower edge and a lighter right fold.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <g id="glyph"><g transform="translate(50 38)"><g transform="translate(0,120) scale(0.1,-0.1)"><path d="M0 601 l0 -601 100 0 100 0 0 199 0 199 248 4 c248 3 248 3 324 40 91 45 147 103 191 196 29 61 32 76 32 162 0 86 -3 101 -32 162 -44 93 -100 151 -191 196 -76 37 -76 37 -424 40 l-348 3 0 -600z m691 376 c134 -71 145 -254 20 -342 -43 -30 -43 -30 -277 -33 l-234 -3 0 200 0 201 223 0 c215 0 226 -1 268 -23z"/></g></g></g>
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
