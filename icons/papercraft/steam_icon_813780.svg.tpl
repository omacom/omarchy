<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Age of Empires II: Definitive Edition</title>
  <desc>A knight's helmet seen from the front: a helm in the main color with a pale ridge, a dark eye slit and cheek vents, a highlight plume sweeping left, and a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The plume sweeping left, with its hard shadow. -->
    <path d="M252 122C198 66 120 68 72 128C102 124 122 134 136 150C118 146 102 148 90 158C118 150 146 162 170 186C190 152 224 132 256 134Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M252 122C198 66 120 68 72 128C102 124 122 134 136 150C118 146 102 148 90 158C118 150 146 162 170 186C190 152 224 132 256 134Z" fill="{{ icon_mark }}"/>
    <path d="M224 130C182 102 136 102 108 126C142 126 164 140 182 160C194 144 208 134 224 130Z" fill="{{ icon_paper }}" opacity=".7"/>
    <!-- The helm; one hard shadow, as Hype's slides. -->
    <path d="M256 100C192 100 152 144 152 210V302C152 328 140 344 122 362C156 392 202 414 256 414C310 414 356 392 390 362C372 344 360 328 360 302V210C360 144 320 100 256 100Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M256 100C192 100 152 144 152 210V302C152 328 140 344 122 362C156 392 202 414 256 414C310 414 356 392 390 362C372 344 360 328 360 302V210C360 144 320 100 256 100Z" fill="url(#main)"/>
    <!-- The brow ridge, eye slit and vents. -->
    <rect x="242" y="140" width="28" height="106" rx="14" fill="{{ icon_main_end }}"/>
    <rect x="184" y="242" width="144" height="28" rx="14" fill="{{ icon_shadow }}"/>
    <rect x="184" y="242" width="144" height="10" rx="5" fill="{{ icon_paper }}" opacity=".4"/>
    <g fill="{{ icon_shadow }}" opacity=".7">
      <rect x="188" y="318" width="12" height="24" rx="6"/>
      <rect x="216" y="330" width="12" height="28" rx="6"/>
      <rect x="312" y="318" width="12" height="24" rx="6"/>
      <rect x="284" y="330" width="12" height="28" rx="6"/>
    </g>
  </g>
</svg>
