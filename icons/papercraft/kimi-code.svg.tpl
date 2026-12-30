<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Kimi Code</title>
  <desc>A domed face with two slanted eyes and a droplet above a terminal prompt.</desc>
  <defs>
    <linearGradient id="dome" x2=".2" y2="1">
      <stop stop-color="{{ icon_main_end }}"/>
      <stop offset="1" stop-color="{{ icon_main }}"/>
    </linearGradient>
    <path id="face" d="M59 304A184 184 0 1 1 419 304Z"/>
    <path id="drop" d="M394 134V104a30 30 0 1 1 30 30Z"/>
    <rect id="terminal" x="46" y="300" width="420" height="138" rx="17"/>
  </defs>
  <use href="#drop" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
  <use href="#drop" fill="{{ icon_main }}"/>
  <use href="#face" fill="url(#dome)"/>
  <use href="#face" fill="{{ icon_contrast }}" opacity=".1"/>
  <g fill="{{ icon_paper }}" transform="rotate(-8 282 201)">
    <rect x="218" y="159" width="47" height="86" rx="23.5"/>
    <rect x="316" y="159" width="42" height="81" rx="21"/>
  </g>
  <use href="#terminal" fill="{{ icon_shadow }}" transform="translate(0 9)"/>
  <use href="#terminal" fill="{{ icon_main }}"/>
  <use href="#terminal" fill="{{ icon_contrast }}" opacity=".56"/>
  <g fill="none" stroke-width="21" stroke-linecap="round" stroke-linejoin="round">
    <path d="M81 340L128 368L81 396" stroke="{{ icon_paper }}"/>
    <path d="M165 399H208" stroke="{{ icon_main_end }}"/>
    <path d="M165 399H208" stroke="{{ icon_paper }}" opacity=".48"/>
  </g>
</svg>
