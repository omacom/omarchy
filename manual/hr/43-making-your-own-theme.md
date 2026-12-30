# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka s bojama, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj određuje temu. Dok god je vaša tema unutar te mape, uključena je u izbornik za odabir teme.

Postoje tri načina da je izradite:

- **S agentom.** Odaberite _Vibe Studios > Theme_ u panelu s agentima, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, ugođaj ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da biste vidjeli izbornik i panele, i ponovno da biste vidjeli samo pozadinu, sami promijenite bilo koju boju ili pozadinu i pritisnite _Apply theme_ kad vam se svidi. Označite _A full theme_ da biste dobili temu sa svime što tema može sadržavati: svijetlim i tamnim načinom, kutovima prozora, razmacima i obrubima, animacijama, prozirnim terminalima, izbornicima, pokazivačima i logotipima. _In this theme_ pokazuje što tema ima i dodaje ono što joj nedostaje, pa jednostavna tema kasnije može rasti.
- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (pogledajte u `/usr/share/omarchy/themes`), a zatim je prilagodite po svojoj volji.
- **Uz Aether.** Priložena aplikacija Aether omogućuje vam izradu nove teme pomoću lijepog GUI-ja za igranje bojama i pretraživanje pozadina. Pokrenite je iz mreže aplikacija pomoću `Super + Alt + Space`.

### Što obuhvaća colors.toml

Glavna datoteka koju morate prilagoditi je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu ljusku Omarchy (gornju traku, izbornik, obavijesti, OSD i zaključani zaslon) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge preglednike Chromium
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, metodu unosa i birač dijeljenja zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način rada

Ako izrađujete temu sa svijetlim načinom rada, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom rada za sve aplikacije. (Umetanje prazne datoteke pod nazivom `light.mode` u korijen vaše teme također radi.)

### Zaslon pri pokretanju i prijavni zaslon

Zaslon koji pri pokretanju traži lozinku diska i prijavni zaslon crtaju logotip Omarchy u boji `accent` vaše teme na njezinoj boji `background`, s poljem za lozinku u boji `foreground` i `red` za pogrešnu lozinku. Za njih ne morate isporučiti ništa dodatno, ali tema može: `splash/unlock.png` zauzima mjesto logotipa, a `splash/shutdown.png` ikone zaslona za gašenje. Male slike veličine do 320 puta 200 piksela tretiraju se kao pixel art i uvećavaju u cjelovitim koracima; veće se slike glatko prikazuju u punoj razlučivosti (do 1920 puta 1200 za otključavanje i 960 puta 540 za gašenje). Da bi se jedna pomicala, dodajte njezine sljedeće kadrove pokraj nje kao `unlock-2.png`, `unlock-3.png` i tako dalje (ili `shutdown-2.png`), do 16 iste veličine: slika za otključavanje reproducira se dok se disk otključava, a slika za gašenje dok se računalo ne ugasi. Datoteka `unlock.png` ili `preview-unlock.png` pokraj `colors.toml` se ne koristi. Na Apple Silicon Mac računalima zaslon za lozinku diska zadržava zadani izgled Omarchy bez obzira na temu.

### Zvuk pri pokretanju

Tema vas može pozdraviti zvukom kad se prijavite. Dodajte `startup.mp3`, `startup.ogg` ili `startup.wav` od otprilike dvije sekunde u korijen svoje teme; sve dulje od dvije i pol sekunde bit će odrezano. Zvukovi pri pokretanju isključeni su dok ih ne uključite pod _Appearance > Sounds > Startup_, gdje se također reproducira zvuk trenutne teme pa ga možete čuti. Da biste ga čuli ponovno, pokrenite `omarchy theme startup sound play`.

### Ikone, pokazivači, čuvar zaslona i fontovi

Tema može ići dalje od boja i donijeti vlastitu inačicu svega navedenog. One se prikazuju dok je vaša tema uključena, a ono što su ljudi sami odabrali vraća se sa sljedećom temom:

- `icons/` sadrži ikone aplikacija, raspoređene kao [skup ikona](39-themes.md).
- `cursors/` sadrži pokazivače miša, raspoređene kao skup pokazivača.
- `screensaver/` sadrži `screensaver.mp4` koji se vrti u petlji ili shader `screensaver.frag` koji treba nacrtati grafička kartica.
- `fonts/` sadrži fontove za traku, izbornike i obavijesti. `family`, naziv fonta, i `file`, njegova datoteka u mapi, odabiru jedan: pod `[font]` u `shell.toml` za temu s `colors.toml`, ili pod `[shell.font]` za temu s `theme.toml`, koja sadrži cijelu temu i zauzima mjesto `colors.toml`. Terminal zadržava font koji su ljudi sami odabrali, osim ako `theme.toml` ima `font` pod `[terminal]`.

### Određivanje teme aplikacijama koje Omarchy ne obuhvaća

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy da joj odredi temu pomoću predloška. Umetnite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira plus nastavak `.tpl` i napišite konfiguraciju s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatkom palete kao zamjenskim oznakama. Svaki put kad promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj se mapi nalazi potpuno komentirana datoteka `alacritty.toml.tpl.sample` koju možete kopirati. Ona navodi svaku varijablu koju možete koristiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i za nadjačavanje načina na koji se određuje tema ugrađenoj aplikaciji.

### Distribucija vaše teme

Da biste podijelili svoju temu, postavite je na javni git poslužitelj, kao što je GitHub. Zatim je ljudi mogu instalirati pomoću _Appearance > Theme > Install_ u izborniku Omarchy (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora počinjati slovom, znamenkom ili podcrtom.
- Ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika se slova za vas pretvaraju u mala.
- Sve ostalo, poput razmaka, navodnika ili neengleskog znaka, odbija se u trenutku instalacije.

Dakle `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi se instaliraju bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instaliranje nečije teme trebalo bi promijeniti kako vaša radna površina izgleda, nikad što ona pokreće. Zato Omarchy dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, a Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** pomoću `omarchy theme install` zadržava sve što je boja i gubi nekolicinu datoteka koje bi pokretale kod na vašem računalu.

Što se odbacuje iz instalirane teme i zašto:

| Datoteka | Zašto se odbacuje |
| --- | --- |
| Bilo koja datoteka `.lua` | `hyprland.lua` teme je Lua koju vaš kompozitor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navodi program koji vaš terminal pokreće |
| `vscode.json` | Navodi proširenje za VSCode koje treba instalirati |

Osim ako tema nema `theme.toml`, sve ostalo i dalje radi točno kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine, pregledi te sve ikone, pokazivači, čuvar zaslona i fontovi zadržavaju se. Samo ono što je odbačeno ponovno se generira iz `colors.toml` na vašem računalu. Dakle, ako distribuirate temu, nemojte je graditi oko tih datoteka. Umjesto toga isti izgled stavite u `theme.toml` i radit će svima koji je instaliraju.

Omarchy te dvije vrste razlikuje prema tome ima li tema vlastiti git repozitorij unutar sebe, što je ono što `omarchy theme install` ostavlja iza sebe kad klonira.

## Jedna datoteka za cijelu temu

`theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, kutove, sjene, animacije, naslovne trake i okvire za slike, traku, izbornik i panele, pokazivače miša i logotip u odjeljku About. Također može rasporediti traku, dok i ikone na radnoj površini, a vaši se vraćaju kad prijeđete na drugu temu. Tada pokraj nje stoje samo slike, a starije se datoteke zanemaruju. Može sadržavati i svijetlu i tamnu inačicu teme:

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
