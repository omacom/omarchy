# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka s bojama, `colors.toml`, koju Omarchy pretvara u pripadajuće konfiguracije za svaku aplikaciju kojoj mijenja temu. Dok god je vaša tema u toj mapi, uključena je u izbornik za odabir teme.

Postoje tri načina kako je izraditi:

- **S agentom.** Odaberite _Vibe Studios > Theme_ u panelu s agentima, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, raspoloženje ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da biste vidjeli izbornik i panele, i ponovno da biste vidjeli samo pozadinu, sami promijenite bilo koju boju ili pozadinu i pritisnite _Apply theme_ kad vam se svidi. Označite _A full theme_ da biste dobili temu sa svim što tema može sadržavati: svijetlu i tamnu inačicu, kutove prozora, razmake i obrube, animacije, prozirne terminale, izbornike, pokazivače i logotipe. _In this theme_ pokazuje što tema ima i dodaje što joj nedostaje, pa jednostavna tema kasnije može narasti.
- **Ručno.** Kopirajte jednu od postojećih tema kao bazu (potražite u `/usr/share/omarchy/themes`), pa je zatim podešavajte do mile volje.
- **S Aetherom.** Uključena aplikacija Aether omogućuje vam izradu nove teme pomoću lijepog GUI-ja za igranje s bojama i pretraživanje pozadina. Pokrenite je iz mreže aplikacija na `Super + Alt + Space`.

### Čemu `colors.toml` mijenja temu

Glavna datoteka koju morate podešavati je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornju traku, izbornik, obavijesti, OSD i zaslon za zaključavanje) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge Chromium preglednike
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, metodu unosa i birač za dijeljenje zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način

Ako izrađujete temu sa svijetlim načinom, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom za sve aplikacije. (Ispuštanje prazne datoteke pod nazivom `light.mode` u korijen vaše teme također radi.)

### Zaslon pri pokretanju i zaslon za prijavu

Zaslon koji pri pokretanju traži lozinku diska i zaslon za prijavu crtaju Omarchy logotip u boji `accent` vaše teme na njezinoj boji `background`, s poljem za lozinku u boji `foreground` i bojom `red` za pogrešnu lozinku. Za njih ne treba isporučiti ništa dodatno, ali tema može: `splash/unlock.png` zauzima mjesto logotipa, a `splash/shutdown.png` ikone zaslona za gašenje. Male slike do 320 puta 200 piksela tretiraju se kao pixel art i povećavaju u cijelim koracima; veće slike glatko se prikazuju u punoj rezoluciji (do 1920 puta 1200 za otključavanje i 960 puta 540 za gašenje). Datoteka `unlock.png` ili `preview-unlock.png` uz `colors.toml` ne koristi se. Na računalima Apple Silicon Mac zaslon za lozinku diska zadržava zadani Omarchy izgled bez obzira na temu.

### Zvuk pri pokretanju

Tema vas može pozdraviti zvukom kad se prijavite. Dodajte `startup.mp3`, `startup.ogg` ili `startup.wav` od otprilike dvije sekunde u korijen svoje teme; sve nakon dvije i pol sekunde odreže se. Zvukovi pri pokretanju isključeni su dok ih ne uključite pod _Appearance > Sounds > Startup_, gdje se također reproducira zvuk trenutne teme pa ga možete čuti. Da biste ga ponovno čuli, pokrenite `omarchy theme startup sound play`.

### Ikone, pokazivači, čuvar zaslona i fontovi

Tema može ići dalje od boja i donijeti vlastitu inačicu svakoga od njih. Oni se prikazuju dok je vaša tema uključena, a ono što su ljudi sami odabrali vraća se sa sljedećom temom:

- `icons/` sadrži ikone aplikacija, raspoređene kao [skup ikona](39-themes.md).
- `cursors/` sadrži pokazivače miša, raspoređene kao skup pokazivača.
- `screensaver/` sadrži `screensaver.mp4` koji se vrti u petlji ili `screensaver.frag` shader koji crta grafička kartica.
- `fonts/` sadrži fontove za traku, izbornike i obavijesti. Font biraju `family`, naziv fonta, i `file`, njegova datoteka u mapi: pod `[font]` u `shell.toml` za temu s `colors.toml`, ili pod `[shell.font]` za temu s `theme.toml`, koja sadrži cijelu temu i zamjenjuje `colors.toml`. Terminal zadržava font koji su ljudi odabrali, osim ako `theme.toml` ima `font` pod `[terminal]`.

### Mijenjanje teme aplikacija koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy da joj mijenja temu pomoću predloška. Umetnite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira plus ekstenziju `.tpl` i napišite konfiguraciju s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatkom palete kao zamjenskim oznakama. Svaki put kad promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj se mapi nalazi potpuno komentirana datoteka `alacritty.toml.tpl.sample` koju možete kopirati. Ona navodi svaku varijablu koju možete koristiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i da biste nadjačali kako se mijenja tema ugrađene aplikacije.

### Distribucija vaše teme

Da biste podijelili svoju temu, stavite je na javni git poslužitelj, poput GitHuba. Ljudi je zatim mogu instalirati pomoću _Appearance > Theme > Install_ u Omarchy izborniku (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazivati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora početi slovom, znamenkom ili donjom crticom.
- Ostatak smije sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika slova automatski se pretvaraju u mala.
- Sve ostalo, poput razmaka, navodnika ili neengleskog znaka, odbija se pri instalaciji.

Dakle `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi se instaliraju bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instaliranje tuđe teme treba promijeniti kako vaša radna površina izgleda, nikad što ona pokreće. Zato Omarchy te dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, i Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** s `omarchy theme install` zadržava sve što je boja, a gubi nekolicinu datoteka koje bi pokretale kod na vašem računalu.

Što se uklanja iz instalirane teme i zašto:

| Datoteka | Zašto se uklanja |
| --- | --- |
| Svaka datoteka `.lua` | `hyprland.lua` teme je Lua koju vaš compositor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navodi program koji vaš terminal pokreće |
| `vscode.json` | Navodi VSCode proširenje koje treba instalirati |

Osim ako tema nema `theme.toml`, sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine, pregledi te sve ikone, pokazivači, čuvar zaslona i fontovi zadržavaju se. Samo ono što je uklonjeno ponovno se generira iz `colors.toml` na vašem računalu. Zato, ako distribuirate temu, nemojte je graditi oko tih datoteka. Isti izgled umjesto toga stavite u `theme.toml` i radit će svima koji je instaliraju.

Omarchy razlikuje te dvije vrste po tome ima li tema vlastiti git repozitorij unutar sebe, što je ono što `omarchy theme install` ostavlja za sobom kad klonira.

## Jedna datoteka za cijelu temu

`theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, kutove, sjene, animacije, naslovne trake i okvire slika, traku, izbornik i panele, pokazivače miša i logotip u About. Može rasporediti i traku, dock i ikone na radnoj površini, a vaši se vraćaju kad prijeđete na drugu temu. Tada samo slike stoje uz nju, a starije datoteke se zanemaruju. Može sadržavati i svijetlu i tamnu inačicu teme:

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

Između njih prebacujte s `omarchy theme mode light` i `omarchy theme mode dark`. [Svaka postavka navedena je ovdje](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
