# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka boja, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj određuje temu. Dok god je vaša tema u toj mapi, uključena je u izbornik za odabir teme.

Postoje tri načina da je napravite:

- **S agentom.** Odaberite _Vibe Studios > Theme_ u ploči agenata, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, ugođaj ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da biste vidjeli pozadinu bez prozora, sami promijenite bilo koju boju ili pozadinu i pritisnite _Apply theme_ kada vam se svidi.
- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (pogledajte u `/usr/share/omarchy/themes`), zatim je dotjerujte po svojoj želji.
- **S Aetherom.** Uključena aplikacija Aether omogućuje vam stvaranje nove teme pomoću ljupkog GUI-ja za igranje bojama i pretraživanje pozadina. Pokrenite je iz mreže aplikacija kombinacijom `Super + Alt + Space`.

### Što obuhvaća colors.toml

Glavna datoteka koju morate dotjerati je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornju traku, izbornik, obavijesti, OSD i zaključani zaslon) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge Chromium preglednike
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, metodu unosa i birač za dijeljenje zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način

Ako izrađujete temu sa svijetlim načinom, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom za sve aplikacije. (Isto radi i ostavljanje prazne datoteke pod nazivom `light.mode` u korijenu vaše teme.)

### Zasloni za pokretanje i prijavu

Zaslon koji pri pokretanju traži lozinku diska i prijavni zaslon crtaju logotip Omarchy u boji `accent` vaše teme na njezinoj `background`, s poljem za lozinku u njezinoj `foreground` i `red` za pogrešnu lozinku. Za njih ne treba isporučiti ništa dodatno, a `unlock.png` ili `preview-unlock.png` teme ne koristi se. Na Apple Silicon Mac računalima zaslon za lozinku diska zadržava zadani izgled Omarchy, bez obzira na temu.

### Određivanje teme aplikacijama koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy da joj određuje temu pomoću predloška. Umetnite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira, uz ekstenziju `.tpl`, i napišite konfiguraciju koristeći `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatak palete kao označivače mjesta. Svaki put kada promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi nalazi se potpuno komentiran `alacritty.toml.tpl.sample` iz kojeg možete kopirati. Navodi svaku varijablu koju možete koristiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez znaka `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i za nadjačavanje načina na koji se određuje tema ugrađene aplikacije.

### Distribucija vaše teme

Da biste podijelili svoju temu, postavite je na javni git poslužitelj, poput GitHuba. Ljudi je zatim mogu instalirati pomoću _Appearance > Theme > Install_ u izborniku Omarchy (`Super + Space`) s tim URL-om.

Repozitorij nazovite `omarchy-[themename]-theme`, i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazivati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega vrijede pravila:

- Mora počinjati slovom, znamenkom ili donjom crtom.
- Ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika slova za vas se pretvaraju u mala.
- Sve ostalo, poput razmaka, navodnika ili znaka koji nije iz engleskog jezika, odbija se u vrijeme instalacije.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` instaliraju bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instaliranje nečije teme trebalo bi promijeniti kako vaša radna površina izgleda, nikad što pokreće. Omarchy zato dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, i Omarchy primjenjuje sve.
- **Tema instalirana iz tuđeg repozitorija** naredbom `omarchy theme install` zadržava sve što je boja, a gubi nekolicinu datoteka koje bi pokretale kod na vašem računalu.

Što se uklanja iz instalirane teme i zašto:

| Datoteka | Zašto se uklanja |
| --- | --- |
| Bilo koja `.lua` datoteka | `hyprland.lua` teme je Lua koju vaš kompozitor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navodi program koji vaš terminal pokreće |
| `vscode.json` | Navodi proširenje za VSCode koje treba instalirati |

Osim ako tema nema `theme.toml`, sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine i pregledi zadržavaju se. Samo ono što je uklonjeno ponovno se generira iz `colors.toml` na vašem računalu. Zato, ako distribuirate temu, nemojte je graditi oko tih datoteka. Umjesto toga isti izgled stavite u `theme.toml` i radit će svima koji je instaliraju.

Omarchy razlikuje dvije vrste prema tome ima li tema vlastiti git repozitorij unutar sebe, što je ono što `omarchy theme install` ostavlja za sobom kada klonira.

## Jedna datoteka za cijelu temu

`theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, kutove, sjene i animacije, traku, izbornik i ploče, pokazivače miša i logotip u odjeljku About. Tada uz nju stoje samo slike, a starije datoteke se zanemaruju. Može sadržavati i svijetlu i tamnu verziju teme:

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

Prebacujte se između njih naredbama `omarchy theme mode light` i `omarchy theme mode dark`. [Svaka postavka navedena je ovdje](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
