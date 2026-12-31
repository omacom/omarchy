# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka s bojama, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj postavlja temu. Sve dok se vaša tema nalazi u toj mapi, uključena je u izbornik za odabir teme.

Postoje tri načina kako je izraditi:

- **S agentom.** Odaberite _Vibe Studios > Theme_ u ploči agenata, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` te opišite izgled, ugođaj ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da biste vidjeli izbornik i ploče, a zatim još jednom da biste vidjeli samo pozadinu, sami promijenite bilo koju boju ili pozadinu i pritisnite _Apply theme_ kad vam se svidi. Označite _A full theme_ da biste dobili temu sa svim što tema može sadržavati: svijetlu i tamnu inačicu, uglove prozora, razmake i obrube, animacije, prozirne terminale, izbornike, pokazivače i logotipe. _In this theme_ pokazuje što tema ima i dodaje što joj nedostaje, pa jednostavna tema kasnije može narasti.
- **Ručno.** Kopirajte jednu od postojećih tema kao temelj (pogledajte u `/usr/share/omarchy/themes`), a zatim je prilagodite do mile volje.
- **Uz Aether.** Uključena aplikacija Aether omogućuje vam izradu nove teme pomoću divnog grafičkog sučelja za igranje bojama i traženje pozadina. Pokrenite je iz mreže aplikacija putem `Super + Alt + Space`.

### Što `colors.toml` tematizira

Glavna datoteka koju morate prilagoditi je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornju traku, izbornik, obavijesti, OSD i zaslon zaključavanja) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge Chromium preglednike
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, metodu unosa i birač dijeljenja zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način rada

Ako izrađujete temu sa svijetlim načinom rada, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom rada za sve aplikacije. (Djeluje i ako u korijen svoje teme stavite praznu datoteku pod nazivom `light.mode`.)

### Zasloni pokretanja i prijave

Zaslon koji pri pokretanju traži lozinku pogona i zaslon za prijavu crtaju logotip Omarchyja u boji `accent` vaše teme na njezinoj boji `background`, s poljem za lozinku u boji `foreground` i `red` za pogrešnu lozinku. Za njih ne morate isporučiti ništa dodatno, ali tema može: `splash/unlock.png` zauzima mjesto logotipa, a `splash/shutdown.png` ikone zaslona za isključivanje. Male slike veličine do 320 puta 200 piksela tretiraju se kao pikselna grafika i povećavaju se u cijelim koracima; veće se slike glatko prikazuju u punoj razlučivosti (do 1920 puta 1200 za otključavanje i 960 puta 540 za isključivanje). Da bi se jedna pomicala, dodajte njezine sljedeće sličice pored nje kao `unlock-2.png`, `unlock-3.png` i tako dalje (ili `shutdown-2.png`), do 16 sličica iste veličine: slika za otključavanje reproducira se dok se pogon otključava, a slika za isključivanje dok se računalo ne isključi. Datoteka `unlock.png` ili `preview-unlock.png` pored `colors.toml` ne koristi se. Na Apple Silicon Mac računalima zaslon za lozinku pogona zadržava zadani izgled Omarchyja bez obzira na temu.

### Zvuk pri pokretanju

Tema vas može pozdraviti zvukom kad se prijavite. Dodajte `startup.mp3`, `startup.ogg` ili `startup.wav` od otprilike dvije sekunde u korijen svoje teme; sve nakon dvije i pol sekunde odreže se. Zvukovi pri pokretanju isključeni su dok ih ne uključite pod _Appearance > Sounds > Startup_, gdje se također reproducira zvuk trenutne teme da ga možete čuti. Da biste ga ponovno čuli, pokrenite `omarchy theme startup sound play`.

### Ikone, pokazivači, čuvar zaslona i fontovi

Tema može ići dalje od boja i donijeti vlastitu inačicu svega toga. One se prikazuju dok je vaša tema aktivna, a ono što su ljudi sami odabrali vraća se s idućom temom:

- `icons/` sadrži ikone aplikacija, raspoređene kao [skup ikona](39-themes.md). Da biste koristili skup koji Omarchy već ima, umjesto toga ga imenujte u `theme.toml`: `name = "Cutout"` pod `[icons]`. S oboje vaše ikone idu preko tog skupa.
- `cursors/` sadrži pokazivače miša, raspoređene kao skup pokazivača.
- `screensaver/` sadrži `screensaver.mp4` koji se reproducira u petlji ili `screensaver.frag` shader koji crta grafička kartica.
- `fonts/` sadrži fontove za traku, izbornike i obavijesti. `family`, naziv fonta, i `file`, njegova datoteka u mapi, odabiru jedan: pod `[font]` u `shell.toml` za temu s `colors.toml` ili pod `[shell.font]` za temu s `theme.toml`, koji sadrži cijelu temu i zauzima mjesto `colors.toml`. Terminal zadržava font koji su ljudi odabrali, osim ako `theme.toml` ima `font` pod `[terminal]`.

### Tematiziranje aplikacija koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy kako da je tematizira pomoću predloška. Stavite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira uz nastavak `.tpl` i napišite konfiguraciju s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatkom palete kao rezerviranim mjestima. Svaki put kad promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi postoji potpuno komentirana datoteka `alacritty.toml.tpl.sample` iz koje možete kopirati. Ona navodi svaku varijablu koju možete koristiti, uz modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez znaka `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i da biste promijenili način na koji se tematizira ugrađena aplikacija.

### Distribuiranje vaše teme

Da biste podijelili svoju temu, postavite je na javni git poslužitelj, poput GitHuba. Ljudi je tada mogu instalirati pomoću _Appearance > Theme > Install_ u izborniku Omarchyja (`Super + Space`) s tim URL-om.

Repozitorij nazovite `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora počinjati slovom, znamenkom ili donjom crtom.
- Ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika se slova za vas pretvaraju u mala.
- Sve ostalo, poput razmaka, navodnika ili znaka koji nije iz engleskog jezika, odbija se pri instalaciji.

Dakle, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi se instaliraju bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instaliranje nečije teme trebalo bi promijeniti izgled vaše radne površine, nikada ono što ona izvršava. Zato Omarchy dvije vrste tema tretira drukčije:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, a Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** pomoću `omarchy theme install` zadržava sve što je boja, a gubi nekoliko datoteka koje bi izvršavale kod na vašem računalu.

Što se uklanja iz instalirane teme i zašto:

| Datoteka | Zašto se uklanja |
| --- | --- |
| Bilo koja `.lua` datoteka | `hyprland.lua` teme je Lua koju vaš kompozitor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala imenuje program koji vaš terminal pokreće |
| `vscode.json` | Imenuje VSCode proširenje koje treba instalirati |

Osim ako tema ima `theme.toml`, sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine, pretpregledi te sve ikone, pokazivači, čuvar zaslona i fontovi zadržavaju se. Samo se ono što je uklonjeno na vašem računalu ponovno generira iz `colors.toml`. Dakle, ako distribuirate temu, nemojte je graditi oko tih datoteka. Umjesto toga iste izglede stavite u `theme.toml` i radit će svima koji je instaliraju.

Omarchy dvije vrste razlikuje prema tome ima li tema vlastiti git repozitorij u sebi, što je ono što `omarchy theme install` ostavlja za sobom kad je klonira.

## Jedna datoteka za cijelu temu

Datoteka `theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, uglove, sjene, animacije, naslovne trake i okvire slika, traku, izbornik i ploče, pokazivače miša i logotip u odjeljku About. Također može rasporediti traku, dock i ikone na radnoj površini, a vaši se vraćaju kad prijeđete na drugu temu. Tada pored nje stoje samo slike, a starije se datoteke zanemaruju. Može sadržavati i svijetlu i tamnu inačicu teme:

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
