# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka s bojama, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj određuje temu. Dok god je vaša tema unutar te mape, uključena je u izbornik za odabir teme.

Postoje tri načina da je izradite:

- **S agentom.** Odaberite _Vibe Studios > Theme_ na ploči s agentima, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, raspoloženje ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da vidite pozadinu bez prozora, sami promijenite bilo koju boju ili pozadinu i pritisnite _Apply theme_ kad vam se svidi.
- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (potražite u `/usr/share/omarchy/themes`), a zatim je dotjerujte po svojoj želji.
- **S Aetherom.** Uključena aplikacija Aether omogućuje vam izradu nove teme pomoću lijepog GUI-ja u kojem se možete igrati bojama i pretraživati pozadine. Pokrenite je iz mreže aplikacija kombinacijom `Super + Alt + Space`.

### Čemu colors.toml određuje temu

Glavna datoteka koju morate dotjerati je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- cijelu ljusku Omarchy (gornju traku, izbornik, obavijesti, OSD i zaslon za zaključavanje) i Hyprland
- terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge preglednike Chromium
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, način unosa i birač dijeljenja zaslona
- pozadinsko osvjetljenje tipkovnice
- nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način rada

Ako izrađujete temu sa svijetlim načinom rada, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom rada za sve aplikacije. (Radi i ako u korijen svoje teme ubacite praznu datoteku pod nazivom `light.mode`.)

### Zasloni pri podizanju sustava i prijavi

Zaslon koji pri podizanju sustava traži lozinku pogona i zaslon za prijavu crtaju logotip Omarchy u boji `accent` vaše teme na njezinu `background`, s poljem za lozinku u njezinu `foreground` i `red` za pogrešnu lozinku. Za njih ne morate isporučiti ništa dodatno, a `unlock.png` ili `preview-unlock.png` teme ne koristi se. Na Apple Silicon Mac računalima zaslon za lozinku pogona zadržava zadani izgled Omarchyja bez obzira na temu.

### Zvuk pri pokretanju

Tema vas pri prijavi može pozdraviti zvukom. Dodajte `startup.mp3`, `startup.ogg` ili `startup.wav` od otprilike dvije sekunde u korijen svoje teme; sve dulje od dvije i pol sekunde odrezat će se. Zvukovi pri pokretanju isključeni su dok ih ne uključite pod _Appearance > Sounds > Startup_, gdje se reproducira i zvuk trenutne teme da ga možete čuti. Da ga čujete ponovno, pokrenite `omarchy theme startup sound play`.

### Određivanje teme aplikacijama koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy da joj odredi temu pomoću predloška. Ubacite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira uz dodatak ekstenzije `.tpl` i napišite konfiguraciju koristeći `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatak palete kao rezervirana mjesta. Svaki put kad promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi postoji potpuno komentirana datoteka `alacritty.toml.tpl.sample` iz koje možete kopirati. Ona navodi svaku varijablu koju možete koristiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i da nadjačate način na koji se određuje tema ugrađenoj aplikaciji.

### Dijeljenje vaše teme

Da biste podijelili svoju temu, postavite je na javni git poslužitelj, poput GitHuba. Tada je ljudi mogu instalirati pomoću _Appearance > Theme > Install_ u izborniku Omarchy (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazivati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora počinjati slovom, znamenkom ili donjom crtom.
- Ostatak smije sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika će se slova za vas pretvoriti u mala.
- Sve ostalo, poput razmaka, navodnika ili znaka koji nije engleski, odbija se pri instalaciji.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` instaliraju bez problema.

Temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema smije sadržavati

Instaliranje nečije teme trebalo bi promijeniti kako vaša radna površina izgleda, nikad što ona pokreće. Zato Omarchy dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` smije sadržavati što god želite. To je vaše računalo i vaša datoteka i Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** pomoću `omarchy theme install` zadržava sve što je boja, a gubi nekolicinu datoteka koje bi pokretale kod na vašem računalu.

Što se iz instalirane teme odbacuje i zašto:

| Datoteka | Zašto se odbacuje |
| --- | --- |
| Bilo koja `.lua` datoteka | `hyprland.lua` teme je Lua koji vaš kompozitor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala imenuje program koji vaš terminal pokreće |
| `vscode.json` | Imenuje proširenje za VSCode koje treba instalirati |

Osim ako tema nema `theme.toml`, sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine i pregledi zadržavaju se. Samo ono što je odbačeno ponovno se generira iz `colors.toml` na vašem računalu. Zato, ako dijelite temu, nemojte je graditi oko tih datoteka. Umjesto toga isti izgled stavite u `theme.toml` i radit će svima koji je instaliraju.

Omarchy razlikuje dvije vrste po tome ima li tema vlastiti git repozitorij unutar sebe, što je ono što `omarchy theme install` ostavlja za sobom kad klonira.

## Jedna datoteka za cijelu temu

`theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, kutove, sjene i animacije, traku, izbornik i ploče, pokazivače miša i logotip u odjeljku About. Tada uz nju stoje samo slike, a starije se datoteke zanemaruju. Može sadržavati i svijetlu i tamnu verziju teme:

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

Između njih se prebacujte pomoću `omarchy theme mode light` i `omarchy theme mode dark`. [Svaka je postavka navedena ovdje](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
