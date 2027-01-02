# Fontovi

Omarchy koristi jedan monospace font za sve: terminal, gornju traku i sve ostalo što ga zatraži. Odmah nakon instalacije to je JetBrainsMono Nerd Font, osim na instalaciji na pojednostavljenom kineskom, koja počinje s Maple Mono CN (vidi dolje).

![Neovim koji prikazuje Ruby kod u fontu JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Promijenite ga pod _Izgled > Font_ u izborniku Omarchy (`Super + Space`).

Na popisu su i drugi popularni programerski fontovi: Cascadia Mono (kao CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (kao BitstromWera), Iosevka i Maple Mono CN. Odaberite jedan koji još nemate i Omarchy će ga preuzeti prije nego što se prebaci na njega. Dolaze u svojim verzijama Nerd Font, koje dodaju ikonske glifove na koje se oslanjaju gornja traka i terminal.

## Kineski, japanski i korejski

Kineski, japanski i korejski dijele mnoge znakove, ali neke od njih crtaju drukčije, pa isti znak jednom čitatelju izgleda ispravno, a drugome strano. Odabirom jednog od tih jezika pod _Postavljanje > Regija > Jezik_ ili njegove metode unosa postavljate odgovarajuće oblike.

Da biste ih sami odabrali, pokrenite `omarchy font cjk` u terminalu s jednim od ovih:

| Argument | Oblici |
| --- | --- |
| `jp` | japanski |
| `kr` | korejski |
| `sc` | pojednostavljeni kineski |
| `tc` | tradicionalni kineski (Tajvan) |
| `hk` | tradicionalni kineski (Hong Kong) |
| `default` | Odabir sustava, a to su japanski oblici |

Dvije stvari zadržavaju vlastite oblike što god postavili: tekst koji web-stranica ili dokument označi vlastitim jezikom i cijela radna površina dok joj je jezik jedan od ova tri.

Za terminal koji prikazuje kineski koristite Maple Mono CN. On sam crta Han znakove, svaki širok točno dvije ćelije, u istom stilu kao i svoja latinična slova i ikone. Omarchy instaliran na pojednostavljenom kineskom počinje s njim, a kasnija promjena jezika ne mijenja font.

Maple Mono CN uvijek crta Han znakove u oblicima kontinentalne Kine. Zato, gdje god je to vaš monospace font, monospace Han tekst izgleda na njegov način i to ne mijenja ni gore navedena postavka oblika ni vlastita jezična oznaka stranice. One dopiru samo do drugih fontova.
