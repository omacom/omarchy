# Fontovi

Omarchy koristi jedan monospace font za sve: terminal, gornju traku i sve ostalo što ga zatraži. Odmah nakon instalacije to je JetBrainsMono Nerd Font, osim na instalaciji na pojednostavljenom kineskom, koja počinje s fontom Maple Mono CN (vidi dolje).

![Neovim s Ruby kodom u fontu JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Promijenite ga pod _Izgled > Font_ u izborniku Omarchy (`Super + Space`).

Instalirajte druge popularne programerske fontove putem _Instalacija > Stil > Font_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN udaljeni su samo jedan klik. Dolaze u svojim Nerd Font inačicama, koje dodaju glifove ikona na koje se oslanjaju gornja traka i terminal. Instalacija jednog od njih također prebacuje cijeli sustav na njega, a u svakom se trenutku možete vratiti pod _Izgled > Font_.

## Kineski, japanski i korejski

Kineski, japanski i korejski dijele mnoge znakove, ali neke od njih crtaju drukčije, pa isti znak jednom čitatelju izgleda ispravno, a drugome strano. Odabir jednog od ovih jezika pod _Postavljanje > Regija > Jezik_, ili njegove metode unosa, postavlja odgovarajuće oblike za vas.

Za samostalan odabir pokrenite `omarchy font cjk` u terminalu s jednim od ovih:

| Argument | Oblici |
| --- | --- |
| `jp` | Japanski |
| `kr` | Korejski |
| `sc` | Pojednostavljeni kineski |
| `tc` | Tradicionalni kineski (Tajvan) |
| `hk` | Tradicionalni kineski (Hong Kong) |
| `default` | Odabir sustava, a to su japanski oblici |

Dvije stvari zadržavaju vlastite oblike što god postavili: tekst koji web-stranica ili dokument označi vlastitim jezikom i cijela radna površina dok joj je jezik jedan od ova tri.

Za terminal koji prikazuje kineski koristite Maple Mono CN. On sam crta znakove Han, svaki širok točno dvije ćelije, u istom stilu kao svoja latinična slova i ikone. Omarchy instaliran na pojednostavljenom kineskom počinje s njim, a kasnija promjena jezika ne mijenja font.

Maple Mono CN uvijek crta znakove Han u oblicima iz kontinentalne Kine. Dakle, gdje god je to vaš monospace font, monospace tekst na pismu Han izgleda na njegov način, i to ne mijenjaju ni gornja postavka oblika ni vlastita oznaka jezika na stranici. One utječu samo na ostale fontove.
