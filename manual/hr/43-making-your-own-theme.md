# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Srce joj je jedna datoteka s bojama, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj mijenja temu. Sve dok se vaša tema nalazi u toj mapi, uvrštena je u izbornik za odabir teme.

Postoje tri načina da je izradite:

- **Pomoću agenta.** Odaberite _Vibe Studios > Theme_ na ploči agenata, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, ugođaj ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da biste vidjeli izbornik i ploče, a zatim još jednom da biste vidjeli samo pozadinu, sami promijenite bilo koju boju ili pozadinu i pritisnite _Apply theme_ kada vam se svidi. Označite _A full theme_ da biste dobili temu sa svime što tema može sadržavati: svijetlim i tamnim načinom, kutovima prozora, razmacima i obrubima, animacijama, prozirnim terminalima, izbornicima, pokazivačima i logotipima. _In this theme_ pokazuje što tema ima i dodaje ono što joj nedostaje, pa jednostavna tema kasnije može narasti.
- **Ručno.** Kopirajte jednu od postojećih tema kao predložak (potražite u `/usr/share/omarchy/themes`), a zatim je prilagodite po želji.
- **Pomoću Aethera.** Uključena aplikacija Aether omogućuje vam izradu nove teme pomoću lijepog grafičkog sučelja za igranje bojama i pretraživanje pozadina. Pokrenite je iz mreže aplikacija prečacem `Super + Alt + Space`.

### Što `colors.toml` tematizira

Glavna datoteka koju morate prilagoditi je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornju traku, izbornik, obavijesti, OSD i zaključani zaslon) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge preglednike Chromium
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, način unosa i birač dijeljenja zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način

Ako izrađujete temu sa svijetlim načinom, postavite `mode = "light"` na vrh datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom za sve aplikacije. (Isto funkcionira i ako u korijen teme stavite praznu datoteku pod nazivom `light.mode`.)

### Zaslon pri podizanju sustava i zaslon za prijavu

Zaslon koji pri podizanju sustava traži lozinku diska i zaslon za prijavu crtaju logotip Omarchy u boji `accent` vaše teme na njezinoj boji `background`, s poljem za lozinku u boji `foreground` i bojom `red` za pogrešnu lozinku. Za njih ne morate isporučiti ništa dodatno, ali tema može: datoteka `splash/unlock.png` zauzima mjesto logotipa, a `splash/shutdown.png` mjesto ikone na zaslonu za isključivanje. Nacrtajte ih kao piksel-art veličine do 320 puta 200 piksela i 16 boja. Veće se slike smanjuju na tu veličinu. Datoteka `unlock.png` ili `preview-unlock.png` pored `colors.toml` ne koristi se. Na računalima Apple Silicon Mac zaslon za lozinku diska zadržava zadani izgled Omarchyja, bez obzira na temu.

### Zvuk pri pokretanju

Tema vas pri prijavi može pozdraviti zvukom. U korijen teme dodajte datoteku `startup.mp3`, `startup.ogg` ili `startup.wav` u trajanju od oko dvije sekunde; sve što traje dulje od dvije i pol sekunde bit će odrezano. Zvukovi pri pokretanju isključeni su dok ih ne uključite pod _Appearance > Sounds > Startup_, gdje se reproducira i zvuk trenutačne teme da biste ga mogli čuti. Da biste ga čuli ponovno, pokrenite `omarchy theme startup sound play`.

### Ikone, pokazivači, čuvar zaslona i fontovi

Tema može ići dalje od boja i donijeti vlastite primjerke svega navedenog. Prikazuju se dok je vaša tema aktivna, a ono što su ljudi sami odabrali vraća se sa sljedećom temom:

- `icons/` sadrži ikone aplikacija, raspoređene kao [skup ikona](39-themes.md).
- `cursors/` sadrži pokazivače miša, raspoređene kao skup pokazivača.
- `screensaver/` sadrži datoteku `screensaver.mp4` koja se vrti u petlji ili shader `screensaver.frag` koji crta grafička kartica.
- `fonts/` sadrži fontove za traku, izbornike i obavijesti. Jedan odabiru `family`, naziv fonta, i `file`, njegova datoteka u mapi: pod `[font]` u `shell.toml` za temu s datotekom `colors.toml` ili pod `[shell.font]` za temu s datotekom `theme.toml`, koja sadrži cijelu temu i zauzima mjesto datoteke `colors.toml`. Terminal zadržava font koji su ljudi odabrali.

### Mijenjanje teme aplikacija koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy da joj mijenja temu pomoću predloška. Stavite datoteku u `~/.config/omarchy/themed/` s nazivom prema konfiguraciji koju generira plus nastavak `.tpl` i napišite konfiguraciju s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatkom palete kao rezerviranim mjestima. Svaki put kada promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi nalazi se potpuno komentirana datoteka `alacritty.toml.tpl.sample` koju možete kopirati. Ona navodi svaku varijablu koju možete koristiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez znaka `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i za nadjačavanje načina na koji se mijenja tema ugrađene aplikacije.

### Distribucija vaše teme

Da biste podijelili svoju temu, postavite je na javni git poslužitelj, kao što je GitHub. Ljudi je zatim mogu instalirati pomoću _Appearance > Theme > Install_ u izborniku Omarchy (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazivati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora počinjati slovom, znamenkom ili podvlakom.
- Ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika slova automatski se pretvaraju u mala.
- Sve ostalo, poput razmaka, navodnika ili znaka koji nije iz engleskog jezika, odbija se pri instalaciji.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi instaliraju bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instalacija nečije teme trebala bi promijeniti izgled vaše radne površine, nikada ono što ona pokreće. Zato Omarchy dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, a Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** naredbom `omarchy theme install` zadržava sve što se odnosi na boje, a gubi nekoliko datoteka koje bi pokretale kôd na vašem računalu.

Što se izbacuje iz instalirane teme i zašto:

| Datoteka | Zašto se izbacuje |
| --- | --- |
| Bilo koja datoteka `.lua` | Datoteka `hyprland.lua` teme je Lua koju vaš kompozitor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navodi program koji vaš terminal pokreće |
| `vscode.json` | Navodi proširenje za VSCode koje treba instalirati |

Osim ako tema nema `theme.toml`, sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine, pregledi te sve ikone, pokazivači, čuvar zaslona i fontovi ostaju sačuvani. Samo se ono što je izbačeno ponovno generira iz `colors.toml` na vašem računalu. Zato, ako distribuirate temu, nemojte je graditi oko tih datoteka. Stavite isti izgled u `theme.toml` i radit će svima koji je instaliraju.

Omarchy razlikuje dvije vrste prema tome ima li tema vlastiti git repozitorij u sebi, a to je ono što `omarchy theme install` ostavlja iza sebe kada klonira.

## Jedna datoteka za cijelu temu

Datoteka `theme.toml` može sadržavati sve: boje, koliko su terminali prozirni, raspored prozora, razmake, kutove, sjene i animacije, traku, izbornik i ploče, pokazivače miša i logotip u odjeljku About. Tada pored nje stoje samo slike, a starije se datoteke zanemaruju. Može sadržavati i svijetlu i tamnu verziju teme:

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
