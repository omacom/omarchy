# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka boja, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj određuje temu. Dok god je vaša tema unutar te mape, uključena je u izbornik za odabir teme.

Postoje tri načina kako je izraditi:

- **S agentom.** Odaberite _Vibe Studios > Theme_ na ploči agenata, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, ugođaj ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da biste vidjeli izbornik i ploče, a zatim ponovno da biste vidjeli samo pozadinu, sami promijenite bilo koju boju ili pozadinu i pritisnite _Primijeni temu_ kada vam se svidi. Označite _Potpuna tema_ da biste dobili temu sa svime što tema može sadržavati: svijetlim i tamnim načinom, kutovima prozora, razmacima i rubovima, animacijama, prozirnim terminalima, izbornicima, pokazivačima i logotipima. _U ovoj temi_ pokazuje što tema ima i dodaje ono što joj nedostaje, pa jednostavna tema kasnije može narasti.
- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (pogledajte u `/usr/share/omarchy/themes`), a zatim je prilagodite do mile volje.
- **S Aetherom.** Uključena aplikacija Aether omogućuje vam izradu nove teme pomoću krasnog GUI-ja za igranje bojama i traženje pozadina. Pokrenite je iz mreže aplikacija na `Super + Alt + Space`.

### Što `colors.toml` tematizira

Glavna datoteka koju morate prilagoditi jest `colors.toml`. Ona definira skup boja koji se upotrebljava za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornju traku, izbornik, obavijesti, OSD i zaključani zaslon) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge preglednike Chromium
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, metodu unosa i birač dijeljenja zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način rada

Ako izrađujete temu sa svijetlim načinom rada, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom rada za sve aplikacije. (Ubacivanje prazne datoteke pod nazivom `light.mode` u korijen vaše teme također funkcionira.)

### Zaslon za pokretanje i prijavu

Zaslon koji pri pokretanju traži lozinku pogona i zaslon za prijavu crtaju logotip Omarchyja u boji `accent` vaše teme na njezinoj boji `background`, pri čemu je polje za lozinku u boji `foreground`, a `red` za pogrešnu lozinku. Za njih ne treba isporučiti ništa dodatno, ali tema može: `splash/unlock.png` zauzima mjesto logotipa, a `splash/shutdown.png` ikone zaslona za gašenje. Nacrtajte ih kao pixel art do 320 puta 200 piksela i 16 boja. Veće se smanjuju na to. `unlock.png` ili `preview-unlock.png` uz `colors.toml` ne koristi se. Na Apple Silicon Mac računalima zaslon za lozinku pogona zadržava zadani izgled Omarchyja bez obzira na temu.

### Zvuk pri pokretanju

Tema vas može pozdraviti zvukom kada se prijavite. Dodajte `startup.mp3`, `startup.ogg` ili `startup.wav` od otprilike dvije sekunde u korijen svoje teme; sve duže od dvije i pol sekunde bit će odrezano. Zvukovi pri pokretanju isključeni su dok ih ne uključite pod _Izgled > Zvukovi > Zvuk pri pokretanju_, gdje se reproducira i zvuk trenutne teme da ga možete čuti. Da biste ga ponovno čuli, pokrenite `omarchy theme startup sound play`.

### Ikone, pokazivači, čuvar zaslona i fontovi

Tema može nadići boje i donijeti vlastitu inačicu svega navedenog. One se prikazuju dok je vaša tema uključena, a ono što su ljudi sami odabrali vraća se sa sljedećom temom:

- `icons/` sadrži ikone aplikacija, raspoređene kao [skup ikona](39-themes.md).
- `cursors/` sadrži pokazivače miša, raspoređene kao skup pokazivača.
- `screensaver/` sadrži `screensaver.mp4` koji se reproducira u petlji ili shader `screensaver.frag` koji će nacrtati grafička kartica.
- `fonts/` sadrži fontove za traku, izbornike i obavijesti. `family`, naziv fonta, i `file`, njegova datoteka u mapi, biraju jedan: pod `[font]` u `shell.toml` za temu s datotekom `colors.toml` ili pod `[shell.font]` za temu s datotekom `theme.toml`, koja sadrži cijelu temu i zauzima mjesto datoteke `colors.toml`. Terminal zadržava font koji su ljudi odabrali.

### Tematiziranje aplikacija koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy kako da joj odredi temu pomoću predloška. Ubacite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira plus ekstenziju `.tpl` i napišite konfiguraciju s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatkom palete kao rezerviranim mjestima. Svaki put kada promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi nalazi se potpuno komentiran `alacritty.toml.tpl.sample` koji možete kopirati. Navodi svaku varijablu koju možete upotrijebiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete upotrijebiti i za nadjačavanje načina na koji se određuje tema ugrađenoj aplikaciji.

### Distribucija vaše teme

Da biste podijelili svoju temu, postavite je na javni git poslužitelj, poput GitHuba. Tada je ljudi mogu instalirati pomoću _Izgled > Tema > Instaliraj_ u izborniku Omarchyja (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora počinjati slovom, znamenkom ili podvlakom.
- Ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika slova pretvaraju se u mala umjesto vas.
- Sve ostalo, poput razmaka, navodnika ili znaka koji nije iz engleskog jezika, odbija se u vrijeme instalacije.

Pa `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi se instaliraju bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instalacija tuđe teme trebala bi promijeniti izgled vaše radne površine, nikada ono što ona izvršava. Zato Omarchy drugačije tretira dvije vrste tema:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, a Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** s `omarchy theme install` zadržava sve što je boja, a gubi nekolicinu datoteka koje bi izvršavale kod na vašem računalu.

Što se odbacuje iz instalirane teme i zašto:

| Datoteka | Zašto se odbacuje |
| --- | --- |
| Bilo koja `.lua` datoteka | `hyprland.lua` teme jest Lua koju vaš kompozitor izvršava pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navodi program koji vaš terminal pokreće |
| `vscode.json` | Navodi proširenje za VSCode koje treba instalirati |

Osim ako tema ima `theme.toml`, sve ostalo i dalje funkcionira točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine, pregledi i sve ikone, pokazivači, čuvar zaslona i fontovi zadržavaju se. Samo ono što je odbačeno ponovno se generira iz `colors.toml` na vašem računalu. Pa ako distribuirate temu, nemojte je graditi oko tih datoteka. Umjesto toga, stavite isti izgled u `theme.toml` i funkcionirat će za svakoga tko je instalira.

Omarchy razlikuje dvije vrste prema tome ima li tema vlastiti git repozitorij unutar sebe, što je ono što `omarchy theme install` ostavlja za sobom kada klonira.

## Jedna datoteka za cijelu temu

`theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, kutove, sjene, animacije, naslovne trake i okvire slika, traku, izbornik i ploče, pokazivače miša i logotip u odjeljku O programu. Tada samo slike stoje uz njega, a starije datoteke ignoriraju se. Može sadržavati i svijetlu i tamnu inačicu teme:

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

Prebacujte se između njih pomoću `omarchy theme mode light` i `omarchy theme mode dark`. [Svaka postavka navedena je ovdje](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
