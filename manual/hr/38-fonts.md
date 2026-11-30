# Fontovi

Omarchy prema zadanim postavkama koristi JetBrainsMono Nerd Font i kao font terminala i kao font sustava, osim pri instalaciji za kontinentalnu Kinu (regija `cn`), koja počinje s fontom Maple Mono CN (vidi dolje).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

To možete promijeniti putem izbornika _Izgled > Font_ u izborniku Omarchy (`Super + Space`). Time se monospace font postavlja posvuda: u terminalu, na traci i u svemu ostalome što ga zatraži.

Druge popularne programerske fontove možete instalirati putem _Instalacija > Stil > Font_ u izborniku Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN udaljeni su samo jedan klik, u svojim verzijama Nerd Font, tako da glifovi na traci i u terminalu i dalje rade. Instaliranjem jednog od njih cijeli se sustav također prebacuje na njega, a u bilo kojem se trenutku možete vratiti pod _Izgled > Font_.

## Kineski, japanski i korejski

Kineski, japanski i korejski dijele mnoge znakove, ali neke od njih crtaju drukčije, pa isti znak jednom čitatelju izgleda ispravno, a drugom strano. Odabirom jednog od tih jezika pod _Postavljanje > Regija > Jezik_, ili njegove metode unosa, postavljaju se odgovarajući oblici. Da biste ih sami odabrali, pokrenite `omarchy font cjk jp`, `kr`, `sc`, `tc` (Tajvan) ili `hk` (Hong Kong) u terminalu; `omarchy font cjk default` vraća se na izbor sustava, a to su japanski oblici. Tekst koji web-stranica ili dokument označi vlastitim jezikom, i cijela radna površina dok je na jednom od tih jezika, zadržava oblike tog jezika.

Za terminal koji prikazuje kineski, Maple Mono CN sam crta znakove Han, svaki širok točno dvije ćelije, u istom stilu kao svoja latinična slova i ikone. Instalacija za kontinentalnu Kinu počinje s njim. Budući da sam crta Han, u oblicima kontinentalne Kine, gornja postavka oblika i jezik kojim stranica ili dokument označava svoj tekst dopiru samo do rezervnih fontova: gdje god je Maple Mono monospace font, Han u monospace tekstu crta se na njegov način.
