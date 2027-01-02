# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka s bojama, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj mijenja temu. Sve dok je vaša tema unutar te mape, uključena je u izbornik za odabir teme.

Postoje tri načina da je izradite:

- **S agentom.** Odaberite _Vibe Studios > Theme_ u ploči agenata, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, ugođaj ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Prebacujte je između prozora, izbornika i ploča te samo pozadine, sami promijenite bilo koju boju ili pozadinu i pritisnite _Apply theme_ kada vam se svidi. Odaberite _Full theme_ da biste dobili temu sa svime što tema može sadržavati: svijetlim i tamnim načinom, kutovima prozora, razmacima i obrubima, animacijama, prozirnim terminalima, izbornicima, kursorima i logotipima. _Add to this theme_ dodaje ono što temi nedostaje, pa jednostavna tema kasnije može rasti.
- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (pogledajte u `/usr/share/omarchy/themes`), pa je zatim ugađajte do mile volje.
- **S Aetherom.** Priložena aplikacija Aether omogućuje vam izradu nove teme pomoću ljupkog GUI-ja za igranje bojama i traženje pozadina. Pokrenite je iz mreže aplikacija pomoću `Super + Alt + Space`.

### Što obuhvaća colors.toml

Glavna datoteka koju morate ugađati je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornju traku, izbornik, obavijesti, OSD i zaključani zaslon) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge Chromium preglednike
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, metodu unosa i birač dijeljenja zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način rada

Ako izrađujete temu sa svijetlim načinom rada, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom rada za sve aplikacije. (Radi i to da u korijen svoje teme stavite praznu datoteku pod nazivom `light.mode`.)

### Zasloni pokretanja i prijave

Zaslon koji pri pokretanju traži lozinku diska i zaslon za prijavu crtaju logotip Omarchyja u boji `accent` vaše teme na njezinoj boji `background`, s poljem za lozinku u boji `foreground` i bojom `red` za pogrešnu lozinku. Za njih ne morate isporučiti ništa dodatno, ali tema može: `splash/unlock.png` zauzima mjesto logotipa, a `splash/shutdown.png` ikone zaslona za gašenje. Male slike do 320 puta 200 piksela tretiraju se kao pixel art i povećavaju se u cijelim koracima; veće se slike glatko prikazuju u punoj razlučivosti (do 1920 puta 1200 za otključavanje i 960 puta 540 za gašenje). Da bi se jedna pomicala, dodajte njezine sljedeće sličice pored nje kao `unlock-2.png`, `unlock-3.png` i tako dalje (ili `shutdown-2.png`), do 16 iste veličine: slika za otključavanje reproducira se dok se disk otključava, a slika za gašenje dok se računalo ne isključi. Datoteka `unlock.png` ili `preview-unlock.png` pored datoteke `colors.toml` ne koristi se. Na Apple Silicon Macovima zaslon za lozinku diska zadržava zadani izgled Omarchyja bez obzira na temu.

### Zvuk pri pokretanju

Tema vas može pozdraviti zvukom kada se prijavite. Dodajte `startup.mp3`, `startup.ogg` ili `startup.wav` od otprilike dvije sekunde u korijen svoje teme; sve dulje od dvije i pol sekunde odreže se. Zvukovi pri pokretanju isključeni su dok ih ne uključite pod _Appearance > Sounds > Startup_, gdje se također reproducira zvuk trenutne teme da biste ga mogli čuti. Da biste ga ponovno čuli, pokrenite `omarchy theme startup sound play`.

### Ikone, kursori, čuvar zaslona i fontovi

Tema može ići dalje od boja i donijeti vlastite od svake od navedenih stvari. Prikazuju se dok je vaša tema uključena, a ono što su ljudi sami odabrali vraća se sa sljedećom temom:

- `icons/` sadrži ikone aplikacija, raspoređene kao [skup ikona](39-themes.md). Da biste upotrijebili skup koji Omarchy već ima, umjesto toga ga imenujte u `theme.toml`: `name = "Cutout"` pod `[icons]`. Ako postoje oboje, vaše ikone idu preko tog skupa.
- `cursors/` sadrži kursore miša, raspoređene kao skup kursora.
- `screensaver/` sadrži datoteku `screensaver.mp4` koja se vrti u petlji ili shader `screensaver.frag` koji će nacrtati grafička kartica.
- `fonts/` sadrži fontove za traku, izbornike i obavijesti. `family`, naziv fonta, i `file`, njegova datoteka u mapi, odabiru jedan: pod `[font]` u `shell.toml` za temu s datotekom `colors.toml`, ili pod `[shell.font]` za temu s datotekom `theme.toml`, koja sadrži cijelu temu i zauzima mjesto datoteke `colors.toml`. Terminal zadržava font koji su ljudi odabrali, osim ako `theme.toml` nema `font` pod `[terminal]`.

### Mijenjanje teme aplikacija koje Omarchy ne obuhvaća

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy da joj mijenja temu pomoću predloška. Stavite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira plus ekstenziju `.tpl` i napišite konfiguraciju s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatkom palete kao zamjenskim oznakama. Svaki put kada promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi postoji potpuno komentirana datoteka `alacritty.toml.tpl.sample` iz koje možete kopirati. Navodi svaku varijablu koju možete upotrijebiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez znaka `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete upotrijebiti i za nadjačavanje načina na koji se mijenja tema ugrađene aplikacije.

### Dijeljenje vaše teme

Da biste podijelili svoju temu, stavite je na javni git poslužitelj, poput GitHuba. Ljudi je zatim mogu instalirati pomoću _Appearance > Theme > Install_ u izborniku Omarchyja (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazivati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora započeti slovom, znamenkom ili podvlakom.
- Ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika se slova za vas pretvaraju u mala.
- Sve ostalo, poput razmaka, navodnika ili znaka koji nije engleski, odbija se u trenutku instalacije.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi bez problema instaliraju.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instaliranje nečije teme trebalo bi promijeniti kako vaša radna površina izgleda, nikad što pokreće. Omarchy zato dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, a Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** pomoću `omarchy theme install` zadržava sve što je boja, a gubi nekolicinu datoteka koje bi pokretale kod na vašem računalu.

Što se izbacuje iz instalirane teme i zašto:

| Datoteka | Zašto se izbacuje |
| --- | --- |
| Bilo koja `.lua` datoteka | Datoteka `hyprland.lua` teme je Lua koju vaš kompozitor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala imenuje program koji vaš terminal pokreće |
| `vscode.json` | Imenuje VSCode ekstenziju koju treba instalirati |

Osim ako tema nema `theme.toml`, sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine, pregledi te sve ikone, kursori, čuvar zaslona i fontovi zadržavaju se. Samo se ono što je izbačeno ponovno generira iz `colors.toml` na vašem računalu. Zato, ako distribuirate temu, nemojte je graditi oko tih datoteka. Umjesto toga isti izgled stavite u `theme.toml` i radit će svima koji je instaliraju.

Omarchy razlikuje dvije vrste prema tome ima li tema vlastiti git repozitorij unutar sebe, što je ono što `omarchy theme install` ostavlja za sobom kada klonira.

## Jedna datoteka za cijelu temu

Datoteka `theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, kutove, sjene, animacije, naslovne trake i okvire slika, traku, izbornik i ploče, kursore miša i logotip u odjeljku About. Može rasporediti i traku, dock i ikone na radnoj površini, a vaši se vraćaju kada prijeđete na drugu temu. Tada pored nje stoje samo slike, a starije se datoteke zanemaruju. Može sadržavati i svijetlu i tamnu verziju teme:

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

Prebacujte se između njih pomoću `omarchy theme mode light` i `omarchy theme mode dark`. [Svaka je postavka navedena ovdje](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
