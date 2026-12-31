# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka s bojama, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj mijenja temu. Dok god je vaša tema u toj mapi, uključena je u izbornik za odabir teme.

Postoje tri načina da je napravite:

- **S agentom.** Odaberite _Vibe Studios > Theme_ na ploči s agentima, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, ugođaj ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da biste vidjeli izbornik i ploče, a potom još jednom da biste vidjeli samo pozadinu, sami promijenite bilo koju boju ili pozadinu i pritisnite _Apply theme_ kad vam se svidi. Označite _A full theme_ da biste dobili temu sa svime što tema može sadržavati: svijetlu i tamnu, kutove prozora, razmake i obrube, animacije, prozirne terminale, izbornike, pokazivače i logotipe. _In this theme_ pokazuje što tema ima i dodaje ono što joj nedostaje, pa jednostavna tema kasnije može rasti.
- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (potražite u `/usr/share/omarchy/themes`), pa je dotjerujte po svom ukusu.
- **S aplikacijom Aether.** Uključena aplikacija Aether omogućuje vam izradu nove teme pomoću lijepog GUI-ja za igranje bojama i pretraživanje pozadina. Pokrenite je iz mreže aplikacija putem `Super + Alt + Space`.

### Čemu colors.toml mijenja temu

Glavna datoteka koju morate dotjerati je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornja traka, izbornik, obavijesti, OSD i zaključani zaslon) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge preglednike Chromium
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, metodu unosa i birač dijeljenja zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način rada

Ako izrađujete temu sa svijetlim načinom rada, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom rada za sve aplikacije. (Stavljanje prazne datoteke pod nazivom `light.mode` u korijen vaše teme također radi.)

### Zasloni pokretanja i prijave

Zaslon koji pri pokretanju traži lozinku pogona i zaslon za prijavu crtaju Omarchy logotip u boji `accent` vaše teme na njezinoj boji `background`, s poljem za lozinku u boji `foreground` i `red` za pogrešnu lozinku. Za njih nema ničega dodatnog za isporučiti, ali tema može: datoteka `splash/unlock.png` zauzima mjesto logotipa, a `splash/shutdown.png` ikone zaslona za gašenje. Male slike veličine do 320 puta 200 piksela tretiraju se kao pixel art i povećavaju u cijelim koracima; veće slike glatko se prikazuju u punoj razlučivosti (do 1920 puta 1200 za otključavanje i 960 puta 540 za gašenje). Da bi se jedna pomicala, dodajte njezine sljedeće kadrove pokraj nje kao `unlock-2.png`, `unlock-3.png` i tako dalje (ili `shutdown-2.png`), do 16 iste veličine: slika za otključavanje reproducira se dok se pogon otključava, a slika za gašenje sve dok se računalo ne isključi. Datoteka `unlock.png` ili `preview-unlock.png` pokraj datoteke `colors.toml` ne koristi se. Na računalima Apple Silicon Mac zaslon za lozinku pogona zadržava zadani Omarchy izgled bez obzira na temu.

### Zvuk pri pokretanju

Tema vas može pozdraviti zvukom kad se prijavite. Dodajte `startup.mp3`, `startup.ogg` ili `startup.wav` od otprilike dvije sekunde u korijen svoje teme; sve nakon dvije i pol sekunde odreže se. Zvukovi pri pokretanju isključeni su dok ih ne uključite pod _Appearance > Sounds > Startup_, gdje se reproducira i zvuk trenutne teme pa ga možete čuti. Da biste ga ponovno čuli, pokrenite `omarchy theme startup sound play`.

### Ikone, pokazivači, čuvar zaslona i fontovi

Tema može ići dalje od boja i donijeti vlastitu inačicu svake od ovih stvari. One se prikazuju dok je vaša tema aktivna, a ono što su ljudi sami odabrali vraća se sa sljedećom:

- `icons/` sadržava ikone aplikacija, raspoređene kao [skup ikona](39-themes.md). Da biste koristili skup koji Omarchy već ima, umjesto toga ga imenujte u `theme.toml`: `name = "Cutout"` pod `[icons]`.
- `cursors/` sadržava pokazivače miša, raspoređene kao skup pokazivača.
- `screensaver/` sadržava datoteku `screensaver.mp4` koja se vrti u petlji ili shader `screensaver.frag` koji treba crtati grafička kartica.
- `fonts/` sadržava fontove za traku, izbornike i obavijesti. `family`, naziv fonta, i `file`, njegova datoteka u mapi, odabiru jedan: pod `[font]` u datoteci `shell.toml` za temu s datotekom `colors.toml` ili pod `[shell.font]` za temu s datotekom `theme.toml`, koja sadržava cijelu temu i zauzima mjesto datoteke `colors.toml`. Terminal zadržava font koji su ljudi odabrali, osim ako `theme.toml` ima `font` pod `[terminal]`.

### Mijenjanje teme aplikacija koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, Omarchy možete sami naučiti da joj mijenja temu pomoću predloška. Umetnite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira uz dodatak ekstenzije `.tpl` i napišite konfiguraciju s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatkom palete kao zamjenskim oznakama. Svaki put kad promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi postoji potpuno komentirana datoteka `alacritty.toml.tpl.sample` koju možete kopirati. Ona navodi svaku varijablu koju možete koristiti, uz modifikatore `_strip` i `_rgb` za aplikacije koje svoje boje žele bez znaka `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i za nadjačavanje načina na koji se mijenja tema ugrađene aplikacije.

### Distribucija vaše teme

Da biste podijelili svoju temu, postavite je na javni git poslužitelj, poput GitHuba. Ljudi je potom mogu instalirati pomoću _Appearance > Theme > Install_ u Omarchy izborniku (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazivati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora počinjati slovom, znamenkom ili crticom za podvlačenje.
- Ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika slova za vas se pretvaraju u mala.
- Sve ostalo, poput razmaka, navodnika ili neengleskog znaka, odbija se u trenutku instalacije.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi instaliraju bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instalacija nečije teme trebala bi promijeniti kako vaša radna površina izgleda, a nikada što ona pokreće. Omarchy zato dvije vrste tema tretira drukčije:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, a Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** pomoću `omarchy theme install` zadržava sve što je boja, a gubi nekolicinu datoteka koje bi na vašem računalu pokretale kod.

Što se uklanja iz instalirane teme i zašto:

| Datoteka | Zašto se uklanja |
| --- | --- |
| Bilo koja `.lua` datoteka | Datoteka `hyprland.lua` teme je Lua koju vaš kompozitor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala imenuje program koji vaš terminal pokreće |
| `vscode.json` | Imenuje proširenje za VSCode koje treba instalirati |

Osim ako tema nema `theme.toml`, sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine, pregledi te sve ikone, pokazivači, čuvar zaslona i fontovi zadržavaju se. Samo ono što je uklonjeno ponovno se generira iz `colors.toml` na vašem računalu. Ako distribuirate temu, nemojte je zato graditi oko tih datoteka. Isti izgled umjesto toga stavite u `theme.toml` i radit će svima koji je instaliraju.

Omarchy dvije vrste razlikuje prema tome ima li tema vlastiti git repozitorij u sebi, što je ono što `omarchy theme install` za sobom ostavlja kad klonira.

## Jedna datoteka za cijelu temu

Datoteka `theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, kutove, sjene, animacije, naslovne trake i okvire slika, traku, izbornik i ploče, pokazivače miša i logotip u odjeljku About. Može i rasporediti traku, dock i ikone na radnoj površini, a vaši se vraćaju kad prijeđete na drugu temu. Tada pokraj nje stoje samo slike, a starije datoteke zanemaruju se. Može sadržavati i svijetlu i tamnu inačicu teme:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Između njih prebacujte pomoću `omarchy theme mode light` i `omarchy theme mode dark`. [Svaka je postavka navedena ovdje](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
