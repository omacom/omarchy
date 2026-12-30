<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Zotero</title>
  <desc>Three index tabs and a short fourth tab behind a Z page with a turned corner.</desc>
  <defs>
    <linearGradient id="tint" x2=".35" y2="1">
      <stop stop-color="{{ icon_main }}" stop-opacity=".09"/>
      <stop offset="1" stop-color="{{ icon_main }}" stop-opacity=".23"/>
    </linearGradient>
    <rect id="back" x="62" y="65" width="388" height="390" rx="32"/>
    <path id="page" d="M94 65H418Q450 65 450 97V337Q436 349 407 349H393Q366 349 366 374V389Q366 420 354 433H94Q62 433 62 401V97Q62 65 94 65Z"/>
    <path id="letter" transform="translate(122 350) scale(.1 -.1)" d="M360 2075 l0 -245 545 0 c300 0 545 -2 545 -5 0 -2 -277 -347 -615 -765 -338 -418 -615 -763 -615 -767 0 -5 30 -72 67 -150 l67 -143 974 0 974 0 l0 500 -605 0 c-333 0 -605 2 -605 5 0 3 268 341 596 751 327 410 600 754 606 764 10 15 0 42 -57 159 l-69 141 -903 0 -903 0 0 -245z"/>
  </defs>
  <use href="#back" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
  <rect x="137" y="28" width="120" height="58" rx="5" fill="{{ icon_main }}"/>
  <rect x="32" y="237" width="50" height="119" rx="5" fill="{{ icon_main }}"/>
  <rect x="430" y="141" width="58" height="118" rx="5" fill="{{ icon_main }}"/>
  <rect x="430" y="263" width="44" height="58" rx="4" fill="{{ icon_main_end }}"/>
  <use href="#back" fill="{{ icon_ink }}"/>
  <use href="#back" fill="{{ icon_paper }}" opacity=".54"/>
  <path d="M354 446L450 349V333H354Z" fill="{{ icon_shadow }}" opacity=".24"/>
  <use href="#page" fill="{{ icon_paper }}"/>
  <use href="#page" fill="url(#tint)" stroke="{{ icon_ink }}" stroke-width="5" stroke-opacity=".55"/>
  <use href="#letter" fill="{{ icon_shadow }}" transform="translate(0 5)" opacity=".24"/>
  <use href="#letter" fill="{{ icon_main }}"/>
  <use href="#letter" fill="{{ icon_shadow }}" opacity=".35"/>
  <path d="M354 433Q366 420 366 389V374Q366 349 393 349H407Q436 349 450 337Z" fill="{{ icon_main_end }}"/>
</svg>
