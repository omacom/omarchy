# Fontovi

Omarchy prema zadanim postavkama koristi JetBrainsMono Nerd Font i kao terminalski i kao sistemski font, osim kod instalacije na pojednostavljenom kineskom, koja započinje s Maple Mono CN (vidi dolje).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

To možete promijeniti putem izbornika _Izgled > Font_ u Omarchy izborniku (`Super + Space`). Time se postavlja monospace font posvuda: u terminalu, na traci i svugdje drugdje gdje se traži.

Ostale popularne programerske fontove možete instalirati putem _Instaliraj > Stil > Font_ u Omarchy izborniku: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN udaljeni su samo jedan klik, u svojim Nerd Font verzijama kako bi glifovi na traci i u terminalu i dalje radili. Instaliranjem jednog od njih cijeli se sustav prebacuje na njega, a u bilo kojem trenutku možete se vratiti natrag pod _Izgled > Font_.

## Kineski, japanski i korejski

Kineski, japanski i korejski dijele mnoge znakove, ali neke od njih crtaju drukčije, pa isti znak jednom čitatelju izgleda ispravno, a drugome strano. Odabirom jednog od tih jezika pod _Postavke > Regija > Jezik_, ili njegove metode unosa, postavljaju se odgovarajući oblici. Da biste ih odabrali sami, u terminalu pokrenite `omarchy font cjk jp`, `kr`, `sc`, `tc` (Tajvan) ili `hk` (Hong Kong); `omarchy font cjk default` vraća se na izbor sustava, a to su japanski oblici. Tekst koji web-stranica ili dokument označi vlastitim jezikom, kao i cijela radna površina dok je na jednom od tih jezika, zadržava oblike tog jezika.

Za terminal koji prikazuje kineski, Maple Mono CN sam crta Han znakove, svaki širok točno dvije ćelije, u istom stilu kao i svoja latinična slova i ikone. Omarchy instaliran na pojednostavljenom kineskom započinje s njim; kasnija promjena jezika ne mijenja font. Budući da sam crta Han, u oblicima kontinentalne Kine, gornja postavka oblika i jezik kojim stranica ili dokument označi svoj tekst dopiru samo do rezervnih fontova: gdje god je Maple Mono monospace font, Han u monospace tekstu crta se na njegov način.
