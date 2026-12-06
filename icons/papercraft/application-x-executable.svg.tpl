<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Application</title>
  <desc>A generic application window seen from the front: a dark frame with a titlebar in the main color and window buttons in the highlight, with hard shadows.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The window; one hard shadow, as Terminal and Agent. -->
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- Titlebar band. -->
    <path d="M77.5 114Q77.5 93.5 98 93.5H414Q434.5 93.5 434.5 114V162H77.5Z" fill="{{ icon_shadow }}" transform="translate(0 6)"/>
    <path d="M77.5 114Q77.5 93.5 98 93.5H414Q434.5 93.5 434.5 114V162H77.5Z" fill="url(#main)"/>
    <!-- Window buttons on the right, as Omarchy's titlebars. -->
    <circle cx="362" cy="128" r="11" fill="{{ icon_body }}" opacity=".75"/>
    <circle cx="398" cy="128" r="11" fill="{{ icon_mark }}"/>
    <!-- Centered app mark inside the window. -->
    <rect x="196" y="226" width="120" height="120" rx="22" fill="{{ icon_shadow }}" transform="translate(0 6)"/>
    <rect x="196" y="226" width="120" height="120" rx="22" fill="none" stroke="{{ icon_edge }}" stroke-width="18"/>
    <rect x="234" y="264" width="44" height="44" rx="10" fill="{{ icon_mark }}"/>
  </g>
</svg>
