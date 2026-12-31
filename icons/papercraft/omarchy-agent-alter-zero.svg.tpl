<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Alter Zero</title>
  <desc>Alter Zero's mark in a terminal window, as Herdr's ram, with hard shadows.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="logo" d="M1.5 10.688H2.812V5.438H4.125V8.062H8.062V5.438H9.375V8.062H14.625V5.438H15.938V8.062H19.875V5.438H21.188V10.688H22.5V13.312H19.875V15.938H18.562V18.562H17.25V15.938H15.938V18.562H14.625V15.938H9.375V18.562H8.062V15.938H6.75V18.562H5.438V15.938H4.125V13.312H1.5ZM5.438 10.688V13.312H8.062V10.688ZM15.938 10.688V13.312H18.562V10.688Z"/>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The window; one hard shadow, as Hype's slides. -->
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <g transform="translate(124 124) scale(11)">
      <use href="#logo" fill="{{ icon_shadow }}" transform="translate(0 0.7273)"/>
      <use href="#logo" fill="url(#main)"/>
    </g>
  </g>
</svg>
