<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Foliate</title>
  <desc>An open book seen from the front: a cover in the main color behind two pale pages of text that curve down to the spine, and a ribbon bookmark in the highlight hanging from the top, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The cover; one hard shadow, as Hype's slides. -->
    <path d="M72 136Q72 116 92 116H232Q256 116 256 128Q256 116 280 116H420Q440 116 440 136V384Q440 404 420 404H284Q264 404 256 416Q248 404 228 404H92Q72 404 72 384Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M72 136Q72 116 92 116H232Q256 116 256 128Q256 116 280 116H420Q440 116 440 136V384Q440 404 420 404H284Q264 404 256 416Q248 404 228 404H92Q72 404 72 384Z" fill="url(#main)"/>
    <!-- The pages, dipping into the spine. -->
    <g fill="{{ icon_shadow }}" opacity=".45">
      <path d="M96 116Q176 100 248 124V396Q176 372 96 384Z" transform="translate(0 6)"/>
      <path d="M416 116Q336 100 264 124V396Q336 372 416 384Z" transform="translate(0 6)"/>
    </g>
    <g fill="{{ icon_paper }}">
      <path d="M96 116Q176 100 248 124V396Q176 372 96 384Z"/>
      <path d="M416 116Q336 100 264 124V396Q336 372 416 384Z"/>
    </g>
    <!-- Lines of text on each page. -->
    <g fill="{{ icon_ink }}">
      <rect x="124" y="156" width="96" height="14" rx="7"/>
      <rect x="124" y="188" width="96" height="14" rx="7" opacity=".55"/>
      <rect x="124" y="220" width="80" height="14" rx="7" opacity=".55"/>
      <rect x="124" y="252" width="96" height="14" rx="7" opacity=".55"/>
      <rect x="124" y="284" width="96" height="14" rx="7" opacity=".55"/>
      <rect x="124" y="316" width="64" height="14" rx="7" opacity=".55"/>
      <rect x="292" y="156" width="60" height="14" rx="7" opacity=".55"/>
      <rect x="292" y="188" width="56" height="14" rx="7" opacity=".55"/>
      <rect x="292" y="220" width="60" height="14" rx="7" opacity=".55"/>
      <rect x="292" y="252" width="44" height="14" rx="7" opacity=".55"/>
      <rect x="292" y="284" width="96" height="14" rx="7" opacity=".55"/>
      <rect x="292" y="316" width="80" height="14" rx="7" opacity=".55"/>
    </g>
    <!-- The bookmark, hanging over the right page. -->
    <path d="M368 92H400V300L384 284L368 300Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M368 92H400V300L384 284L368 300Z" fill="{{ icon_mark }}"/>
  </g>
</svg>
