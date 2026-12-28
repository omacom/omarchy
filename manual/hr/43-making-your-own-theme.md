# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka s bojama, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj primjenjuje temu. Sve dok je vaša tema u toj mapi, uključena je u izbornik za odabir teme.

Tri su načina da je izradite:

- **S agentom.** Odaberite _Vibe Studios > Tema_ na ploči s agentima, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, ugođaj ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da biste vidjeli izbornik i ploče i ponovno da biste vidjeli samo pozadinu, sami promijenite bilo koju boju ili pozadinu i pritisnite _Primijeni temu_ kad vam se svidi. Označite _Potpuna tema_ da biste dobili temu sa svime što tema može sadržavati: svijetlo i tamno, kutove prozora, razmake i obrube, animacije, prozirne terminale, izbornike, pokazivače i logotipe. _U ovoj temi_ prikazuje što tema ima i dodaje ono što joj nedostaje, pa jednostavna tema može kasnije narasti.
- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (pogledajte u `/usr/share/omarchy/themes`), a zatim je dotjerujte po svojoj želji.
- **Pomoću Aethera.** Uključena aplikacija Aether omogućuje vam izradu nove teme pomoću ljupkog GUI-ja za igranje bojama i pretraživanje pozadina. Pokrenite je iz mreže aplikacija pomoću `Super + Alt + Space`.

### Što colors.toml tematizira

Glavna datoteka koju morate dotjerati jest `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornju traku, izbornik, obavijesti, OSD i zaključani zaslon) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge preglednike Chromium
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, metodu unosa i birač za dijeljenje zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način rada

Ako izrađujete temu sa svijetlim načinom rada, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom rada za sve aplikacije. (Ispuštanje prazne datoteke pod nazivom `light.mode` u korijen vaše teme također radi.)

### Zaslon za podizanje sustava i zaslon za prijavu

Zaslon koji pri podizanju sustava traži lozinku pogona i zaslon za prijavu crtaju Omarchy logotip u boji `accent` vaše teme na njezinoj boji `background`, s poljem za lozinku u boji `foreground` i `red` za pogrešnu lozinku. Za njih ne treba isporučiti ništa dodatno, ali tema može: `splash/unlock.png` zauzima mjesto logotipa, a `splash/shutdown.png` mjesto ikone na zaslonu za isključivanje. Nacrtajte ih kao pixel art veličine do 320 puta 200 piksela i 16 boja. Veće se smanjuju na tu veličinu. Datoteka `unlock.png` ili `preview-unlock.png` pokraj datoteke `colors.toml` ne koristi se. Na Apple Silicon Mac računalima zaslon za lozinku pogona zadržava zadani izgled sustava Omarchy bez obzira na temu.

### Zvuk pri pokretanju

Tema vas može pozdraviti zvukom kad se prijavite. Dodajte `startup.mp3`, `startup.ogg` ili `startup.wav` od otprilike dvije sekunde u korijen svoje teme; sve što traje dulje od dvije i pol sekunde bit će odrezano. Zvukovi pri pokretanju isključeni su dok ih ne uključite pod _Izgled > Zvukovi > Pri pokretanju_, gdje se također reproducira zvuk trenutne teme da ga možete čuti. Da biste ga čuli ponovno, pokrenite `omarchy theme startup sound play`.

### Ikone, pokazivači, čuvar zaslona i fontovi

Tema može ići dalje od boja i donijeti vlastite od svakoga od navedenog. Prikazuju se dok je vaša tema uključena, a ono što su ljudi sami odabrali vraća se sa sljedećom:

- `icons/` sadrži ikone aplikacija, raspoređene kao [skup ikona](39-themes.md).
- `cursors/` sadrži pokazivače miša, raspoređene kao skup pokazivača.
- `screensaver/` sadrži datoteku `screensaver.mp4` koja se vrti u petlji ili shader `screensaver.frag` koji crta grafička kartica.
- `fonts/` sadrži fontove za traku, izbornike i obavijesti. `family`, naziv fonta, i `file`, njegova datoteka u mapi, biraju jedan: pod `[font]` u datoteci `shell.toml` za temu s datotekom `colors.toml` ili pod `[shell.font]` za temu s datotekom `theme.toml`, koja sadrži cijelu temu i zauzima mjesto datoteke `colors.toml`. Terminal zadržava font koji su ljudi odabrali, osim ako `theme.toml` ima `font` pod `[terminal]`.

### Primjena teme na aplikacije koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy kako da joj primijeni temu pomoću predloška. Umetnite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira plus nastavak `.tpl` i napišite konfiguraciju s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatkom palete kao rezerviranim mjestima. Svaki put kad promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi nalazi se potpuno komentirana datoteka `alacritty.toml.tpl.sample` iz koje možete kopirati. Navodi svaku varijablu koju možete koristiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez znaka `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i da biste nadjačali način na koji se tema primjenjuje na ugrađenu aplikaciju.

### Distribucija vaše teme

Da biste podijelili svoju temu, postavite je na javni git poslužitelj, poput GitHuba. Tada je ljudi mogu instalirati pomoću _Izgled > Tema > Instaliraj_ u izborniku Omarchy (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazivati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora počinjati slovom, znamenkom ili podvlakom.
- Ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika slova pretvaraju se u mala umjesto vas.
- Sve ostalo, poput razmaka, navodnika ili znaka koji nije engleski, odbija se pri instalaciji.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi instaliraju bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instaliranje tuđe teme trebalo bi promijeniti kako vaša radna površina izgleda, a nikad što ona pokreće. Zato Omarchy dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, a Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** pomoću `omarchy theme install` zadržava sve što je boja i gubi onih nekoliko datoteka koje bi pokretale kôd na vašem računalu.

Što se odbacuje iz instalirane teme i zašto:

| Datoteka | Zašto se odbacuje |
| --- | --- |
| Bilo koja `.lua` datoteka | Datoteka `hyprland.lua` teme jest Lua koju vaš kompozitor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navodi program koji vaš terminal pokreće |
| `vscode.json` | Navodi proširenje za VSCode koje treba instalirati |

Osim ako tema ima `theme.toml`, sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine, pregledi te sve ikone, pokazivači, čuvar zaslona i fontovi zadržavaju se. Samo ono što je odbačeno ponovno se generira iz `colors.toml` na vašem računalu. Zato, ako distribuirate temu, nemojte je graditi oko tih datoteka. Umjesto toga isti izgled stavite u `theme.toml` i radit će svima koji je instaliraju.

Omarchy razlikuje te dvije vrste prema tome ima li tema u sebi vlastiti git repozitorij, što je ono što `omarchy theme install` ostavlja za sobom kad klonira.

## Jedna datoteka za cijelu temu

Datoteka `theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, kutove, sjene, animacije, naslovne trake i okvire slika, traku, izbornik i ploče, pokazivače miša i logotip u odjeljku O programu. Tada pokraj nje stoje samo slike, a starije datoteke zanemaruju se. Može sadržavati i svijetlu i tamnu verziju teme:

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
