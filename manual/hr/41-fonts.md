# Fontovi

Omarchy koristi jedan monospace font za sve: terminal, gornju traku i sve ostalo što traži takav font. Po zadanim postavkama to je JetBrainsMono Nerd Font, osim kod instalacije na pojednostavljenom kineskom, koja počinje s Maple Mono CN (vidi dolje).

![Neovim koji prikazuje Ruby kod u JetBrainsMono Nerd Fontu](images/fonts-jetbrainsmono.webp)

Promijenite ga pod _Appearance > Font_ u Omarchy izborniku (`Super + Space`).

Instalirajte druge popularne programerske fontove putem _Appearance > Font > Install_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN dostupni su jednim klikom. Dolaze u svojim Nerd Font verzijama, koje dodaju ikonske glifove na koje se oslanjaju gornja traka i terminal. Instaliranje jednog od njih također prebacuje cijeli sustav na taj font, a možete se vratiti u bilo kojem trenutku pod _Appearance > Font_.

## Kineski, japanski i korejski

Kineski, japanski i korejski dijele mnoge znakove, ali neke od njih crtaju drukčije, pa isti znak jednom čitatelju izgleda ispravno, a drugom strano. Odabir jednog od ovih jezika pod _Setup > Region > Language_ ili njegove metode unosa postavlja odgovarajuće oblike za vas.

Da biste ih sami odabrali, pokrenite `omarchy font cjk` u terminalu s jednim od ovih argumenata:

| Argument | Oblici |
| --- | --- |
| `jp` | Japanski |
| `kr` | Korejski |
| `sc` | Pojednostavljeni kineski |
| `tc` | Tradicionalni kineski (Tajvan) |
| `hk` | Tradicionalni kineski (Hong Kong) |
| `default` | Zadana postavka sustava, a to su japanski oblici |

Dvije stvari zadržavaju vlastite oblike bez obzira na to što postavite: tekst koji web-stranica ili dokument označava vlastitim jezikom i cijela radna površina dok joj je jezik jedan od ova tri.

Za terminal koji prikazuje kineski koristite Maple Mono CN. On sam crta Han znakove, svaki širok točno dvije ćelije, u istom stilu kao i svoja latinična slova i ikone. Omarchy instaliran na pojednostavljenom kineskom počinje s njim, a kasnija promjena jezika ne mijenja font.

Maple Mono CN uvijek crta Han znakove u oblicima iz kontinentalne Kine. Dakle, gdje god vam je to monospace font, monospace Han tekst izgleda na njegov način, i to ne mijenja ni gornja postavka oblika ni vlastita jezična oznaka stranice. One utječu samo na ostale fontove.
