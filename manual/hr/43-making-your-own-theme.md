# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka boja, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj mijenja temu. Sve dok je vaša tema unutar te mape, uključena je u izbornik za odabir teme.

Postoje tri načina kako je izraditi:

- **S agentom.** Odaberite _Vibe Studios > Theme_ u ploči agenata, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, ugođaj ili mjesto. Theme Studio prikazuje temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da biste vidjeli izbornik i ploče, a zatim ponovno da biste vidjeli samo pozadinu, sami promijenite bilo koju boju ili pozadinu i pritisnite _Apply theme_ kad vam se svidi. Označite _A full theme_ da biste dobili temu sa svime što tema može sadržavati: svijetlim i tamnim načinom, kutovima prozora, razmacima i rubovima, animacijama, prozirnim terminalima, izbornicima, pokazivačima i logotipima. _In this theme_ pokazuje što tema ima i dodaje ono što joj nedostaje, tako da jednostavna tema kasnije može rasti.
- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (pogledajte u `/usr/share/omarchy/themes`), a zatim je prilagodite po želji.
- **Uz Aether.** Priložena aplikacija Aether omogućuje vam izradu nove teme pomoću lijepog GUI-ja za igranje bojama i pretraživanje pozadina. Pokrenite je iz mreže aplikacija putem `Super + Alt + Space`.

### Što tematizira `colors.toml`

Glavna datoteka koju morate prilagoditi je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornju traku, izbornik, obavijesti, OSD i zaključani zaslon) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge preglednike Chromium
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, način unosa i birač dijeljenja zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način

Ako izrađujete temu sa svijetlim načinom, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom za sve aplikacije. (Uspijeva i ako u korijen svoje teme ubacite praznu datoteku pod nazivom `light.mode`.)

### Zasloni pokretanja i prijave

Zaslon koji pri pokretanju traži lozinku pogona i zaslon za prijavu crtaju Omarchy logotip u boji `accent` vaše teme na njezinoj boji `background`, s poljem za lozinku u boji `foreground` i bojom `red` za pogrešnu lozinku. Za njih ne morate isporučiti ništa dodatno, a datoteka `unlock.png` ili `preview-unlock.png` teme se ne koristi. Na Apple Silicon Mac računalima zaslon za lozinku pogona zadržava zadani Omarchy izgled bez obzira na temu.

### Zvuk pri pokretanju

Tema vas može pozdraviti zvukom kad se prijavite. Dodajte `startup.mp3`, `startup.ogg` ili `startup.wav` od otprilike dvije sekunde u korijen svoje teme; sve dulje od dvije i pol sekunde bit će odrezano. Zvukovi pri pokretanju isključeni su dok ih ne uključite pod _Appearance > Sounds > Startup_, što ujedno reproducira zvuk trenutne teme da ga možete čuti. Da biste ga ponovno čuli, pokrenite `omarchy theme startup sound play`.

### Ikone, pokazivači, čuvar zaslona i fontovi

Tema može ići dalje od boja i donijeti vlastite od svake od njih. Prikazuju se dok je vaša tema aktivna, a ono što su ljudi sami odabrali vraća se sa sljedećom temom:

- `icons/` sadrži ikone aplikacija, raspoređene kao [skup ikona](39-themes.md).
- `cursors/` sadrži pokazivače miša, raspoređene kao skup pokazivača.
- `screensaver/` sadrži datoteku `screensaver.mp4` koja se vrti u petlji ili `screensaver.frag` shader koji crta grafička kartica.
- `fonts/` sadrži fontove za traku, izbornike i obavijesti. `family`, naziv fonta, i `file`, njegova datoteka u mapi, biraju jedan: pod `[font]` u `shell.toml` za temu s datotekom `colors.toml` ili pod `[shell.font]` za temu s datotekom `theme.toml`, koja sadrži cijelu temu i zamjenjuje `colors.toml`. Terminal zadržava font koji su ljudi odabrali.

### Mijenjanje teme aplikacija koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy da joj mijenja temu pomoću predloška. Ubacite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira uz ekstenziju `.tpl` i napišite konfiguraciju s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatkom palete kao rezerviranim mjestima. Svaki put kad promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi nalazi se potpuno komentirana datoteka `alacritty.toml.tpl.sample` koju možete kopirati. Navodi svaku varijablu koju možete upotrijebiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez znaka `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete upotrijebiti i za nadjačavanje načina na koji se mijenja tema ugrađene aplikacije.

### Distribucija vaše teme

Da biste podijelili svoju temu, postavite je na javni git poslužitelj, poput GitHuba. Ljudi je zatim mogu instalirati pomoću _Appearance > Theme > Install_ u Omarchy izborniku (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazivati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega vrijede pravila:

- Mora započeti slovom, znamenkom ili donjom crtom.
- Ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika slova automatski se pretvaraju u mala.
- Sve ostalo, poput razmaka, navodnika ili znaka koji nije engleski, odbija se pri instalaciji.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi instaliraju bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instaliranje nečije teme trebalo bi promijeniti izgled vaše radne površine, nikada ono što ona pokreće. Zato Omarchy dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, a Omarchy primjenjuje sve.
- **Tema instalirana iz tuđeg repozitorija** pomoću `omarchy theme install` zadržava sve što je boja, a gubi nekolicinu datoteka koje bi pokretale kod na vašem računalu.

Što se izbacuje iz instalirane teme i zašto:

| Datoteka | Zašto se izbacuje |
| --- | --- |
| Bilo koja `.lua` datoteka | `hyprland.lua` teme je Lua koju vaš kompozitor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navodi program koji vaš terminal pokreće |
| `vscode.json` | Navodi VSCode ekstenziju za instalaciju |

Osim ako tema nema `theme.toml`, sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine, pregledi te sve ikone, pokazivači, čuvar zaslona i fontovi zadržavaju se. Samo se ono što je izbačeno ponovno generira iz `colors.toml` na vašem računalu. Dakle, ako distribuirate temu, nemojte je graditi oko tih datoteka. Umjesto toga isti izgled stavite u `theme.toml` i radit će svima koji je instaliraju.

Omarchy razlikuje te dvije vrste prema tome ima li tema vlastiti git repozitorij unutar sebe, što je ono što `omarchy theme install` ostavlja za sobom kad klonira.

## Jedna datoteka za cijelu temu

`theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, kutove, sjene i animacije, traku, izbornik i ploče, pokazivače miša i logotip u odjeljku About. Tada pored nje stoje samo slike, a starije datoteke se zanemaruju. Može sadržavati i svijetlu i tamnu verziju teme:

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
