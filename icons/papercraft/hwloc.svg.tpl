<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Hardware Locality</title>
  <desc>A hardware topology tree seen from the front: a processor in the main color branching down to three pale and highlighted cores, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The processor; one hard shadow, as Hype's slides. -->
    <rect x="190" y="78" width="132" height="102" rx="20" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="190" y="78" width="132" height="102" rx="20" fill="url(#main)"/>
    <rect x="218" y="102" width="76" height="54" rx="10" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <g fill="{{ icon_paper }}">
      <rect x="206" y="68" width="12" height="14" rx="4"/>
      <rect x="232" y="68" width="12" height="14" rx="4"/>
      <rect x="258" y="68" width="12" height="14" rx="4"/>
      <rect x="284" y="68" width="12" height="14" rx="4"/>
      <rect x="310" y="68" width="12" height="14" rx="4"/>
    </g>
    <!-- Topology links. -->
    <path d="M256 180V258M118 258H394M118 258V310M256 258V310M394 258V310" fill="none" stroke="{{ icon_ink }}" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"/>
    <!-- The cores. -->
    <g transform="translate(0 6)" fill="{{ icon_shadow }}">
      <rect x="72" y="316" width="92" height="78" rx="18"/>
      <rect x="210" y="316" width="92" height="78" rx="18"/>
      <rect x="348" y="316" width="92" height="78" rx="18"/>
    </g>
    <rect x="72" y="316" width="92" height="78" rx="18" fill="{{ icon_paper }}"/>
    <rect x="210" y="316" width="92" height="78" rx="18" fill="{{ icon_mark }}"/>
    <rect x="348" y="316" width="92" height="78" rx="18" fill="{{ icon_paper }}"/>
    <g fill="{{ icon_ink }}">
      <rect x="96" y="342" width="44" height="12" rx="6"/>
      <rect x="350" y="342" width="44" height="12" rx="6"/>
    </g>
    <rect x="234" y="342" width="44" height="12" rx="6" fill="{{ icon_shadow }}" opacity=".35"/>
  </g>
</svg>
