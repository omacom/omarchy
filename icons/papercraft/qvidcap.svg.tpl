<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Qt V4L2 video capture utility</title>
  <desc>A capture viewer seen from the front: a dark window with a pale video frame holding a camera lens in the main color, and a highlighted record button, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The window; one hard shadow, as Hype's slides. -->
    <rect x="72" y="92" width="368" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="72" y="92" width="368" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- The video frame. -->
    <rect x="96" y="118" width="320" height="222" rx="14" fill="{{ icon_paper }}"/>
    <!-- Viewfinder corners. -->
    <g fill="none" stroke="{{ icon_main }}" stroke-width="15" stroke-linecap="round" stroke-linejoin="round">
      <path d="M134 186v-32h32M378 186v-32h-32M134 276v30h32M378 276v30h-32"/>
    </g>
    <!-- The camera lens. -->
    <circle cx="256" cy="229" r="62" fill="{{ icon_shadow }}" transform="translate(0 6)"/>
    <circle cx="256" cy="229" r="62" fill="url(#main)"/>
    <circle cx="256" cy="229" r="34" fill="{{ icon_body }}"/>
    <circle cx="256" cy="229" r="16" fill="{{ icon_mark }}"/>
    <!-- Record controls. -->
    <circle cx="156" cy="376" r="18" fill="{{ icon_red }}"/>
    <rect x="196" y="365" width="130" height="22" rx="11" fill="{{ icon_edge }}"/>
    <rect x="354" y="365" width="42" height="22" rx="11" fill="{{ icon_paper }}"/>
  </g>
</svg>
