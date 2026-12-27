# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka boja, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj daje temu. Dok god je vaša tema unutar te mape, uključena je u izbornik za odabir teme.

Možete je izraditi na tri načina:

- **S agentom.** Odaberite _Vibe Studios > Tema_ na ploči agenata, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, ugođaj ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da biste vidjeli izbornik i ploče i kliknite je ponovno da biste vidjeli samo pozadinu, sami promijenite bilo koju boju ili pozadinu i pritisnite _Primijeni temu_ kad vam se svidi. Označite _Potpuna tema_ da biste dobili temu sa svim što tema može sadržavati: svijetlim i tamnim načinom, kutovima prozora, razmacima i obrubima, animacijama, prozirnim terminalima, izbornicima, pokazivačima i logotipima. _U ovoj temi_ pokazuje što tema ima i dodaje što joj nedostaje, pa jednostavna tema kasnije može narasti.
- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (pogledajte u `/usr/share/omarchy/themes`), a zatim je dotjerujte po svojoj želji.
- **Pomoću Aethera.** Uključena aplikacija Aether omogućuje vam stvaranje nove teme pomoću krasnog GUI-ja za igranje bojama i traženje pozadina. Pokrenite je iz rešetke aplikacija pomoću `Super + Alt + Space`.

### Što `colors.toml` tematizira

Glavna datoteka koju morate dotjerati je `colors.toml`. Ona definira skup boja koji se upotrebljava za generiranje konfiguracija za:

- Cijelu ljusku Omarchyja (gornju traku, izbornik, obavijesti, OSD i zaključani zaslon) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge preglednike Chromium
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, način unosa i birač dijeljenja zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način rada

Ako izrađujete temu sa svijetlim načinom rada, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom rada za sve aplikacije. (Isto funkcionira i ako u korijen svoje teme ubacite praznu datoteku pod nazivom `light.mode`.)

### Zasloni za pokretanje i prijavu

Zaslon koji pri pokretanju traži lozinku pogona i zaslon za prijavu crtaju logotip Omarchyja u boji `accent` vaše teme na njezinoj boji `background`, s poljem za lozinku u boji `foreground` i bojom `red` za pogrešnu lozinku. Za njih ne morate isporučiti ništa dodatno, a datoteka `unlock.png` ili `preview-unlock.png` teme ne upotrebljava se. Na računalima Apple Silicon Mac zaslon za lozinku pogona zadržava zadani izgled Omarchyja bez obzira na temu.

### Zvuk pri pokretanju

Tema vas pri prijavi može pozdraviti zvukom. U korijen svoje teme dodajte `startup.mp3`, `startup.ogg` ili `startup.wav` od otprilike dvije sekunde; sve dulje od dvije i pol sekunde odreže se. Zvukovi pri pokretanju isključeni su dok ih ne uključite pod _Izgled > Zvukovi > Pokretanje_, gdje se reproducira i zvuk trenutačne teme da biste ga mogli čuti. Da biste ga ponovno čuli, pokrenite `omarchy theme startup sound play`.

### Davanje teme aplikacijama koje Omarchy ne pokriva

Ako upotrebljavate aplikaciju koja nije na gornjem popisu, Omarchy možete sami naučiti da joj daje temu pomoću predloška. Ubacite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira uz dodatak nastavka `.tpl` i napišite konfiguraciju koristeći `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatak palete kao zamjenske oznake. Svaki put kad promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi postoji potpuno komentirana datoteka `alacritty.toml.tpl.sample` koju možete kopirati. Ona navodi svaku varijablu koju možete upotrijebiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez znaka `#` ili kao decimalne vrijednosti RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete upotrijebiti i za nadjačavanje načina na koji se daje tema ugrađenoj aplikaciji.

### Dijeljenje vaše teme

Da biste podijelili svoju temu, postavite je na javni git poslužitelj, poput GitHuba. Tada je ljudi mogu instalirati pomoću _Izgled > Tema > Instaliraj_ u izborniku Omarchyja (`Super + Space`) s tim URL-om.

Repozitorij nazovite `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazivati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora počinjati slovom, znamenkom ili donjom crtom.
- Ostatak smije sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika se slova za vas pretvaraju u mala.
- Sve ostalo, poput razmaka, navodnika ili znaka koji nije engleski, odbija se pri instalaciji.

Dakle, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` instaliraju se bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema smije sadržavati

Instaliranje tuđe teme trebalo bi promijeniti kako vaša radna površina izgleda, nikad što ona pokreće. Zato Omarchy dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` smije sadržavati što god želite. To je vaše računalo i vaša datoteka i Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** pomoću `omarchy theme install` zadržava sve što je boja i gubi nekolicinu datoteka koje bi pokretale kod na vašem računalu.

Što se odbacuje iz instalirane teme i zašto:

| Datoteka | Zašto se odbacuje |
| --- | --- |
| Any `.lua` file | Datoteka `hyprland.lua` teme Lua je koju vaš kompozitor pokreće pri prijavi |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navodi program koji vaš terminal pokreće |
| `vscode.json` | Navodi proširenje za VSCode koje treba instalirati |

Osim ako tema nema `theme.toml`, sve ostalo i dalje funkcionira točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine i pregledi zadržavaju se. Samo se ono što je odbačeno ponovno generira iz `colors.toml` na vašem računalu. Dakle, ako dijelite temu, nemojte je graditi oko tih datoteka. Isti izgled umjesto toga stavite u `theme.toml` i funkcionirat će svima koji je instaliraju.

Omarchy razlikuje dvije vrste po tome ima li tema vlastiti git repozitorij unutar sebe, što je ono što `omarchy theme install` ostavlja iza sebe kad klonira.

## Jedna datoteka za cijelu temu

Datoteka `theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, kutove, sjene i animacije, traku, izbornik i ploče, pokazivače miša i logotip u odjeljku About. Tada pokraj nje sjede samo slike, a starije se datoteke zanemaruju. Može sadržavati i svijetlu i tamnu verziju teme:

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
