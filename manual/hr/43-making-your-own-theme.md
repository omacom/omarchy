# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka s bojama, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj mijenja izgled. Dok god se vaša tema nalazi u toj mapi, uključena je u izbornik za odabir teme.

Tema se može izraditi na dva načina:

- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (potražite u `/usr/share/omarchy/themes`), a zatim je uređujte do mile volje.
- **Pomoću Aethera.** Uključena aplikacija Aether omogućuje vam izradu nove teme pomoću ljupkog GUI-ja za igranje bojama i traženje pozadina. Pokrenite je iz mreže aplikacija prečicom `Super + Alt + Space`.

### Što `colors.toml` tematizira

Glavna datoteka koju morate uređivati je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornju traku, izbornik, obavijesti, OSD i zaključani zaslon) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge Chromium preglednike
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, metodu unosa i birač dijeljenja zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način

Ako izrađujete temu sa svijetlim načinom, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Zatim će automatski biti uparena sa svijetlim načinom za sve aplikacije. (Uspjet će i ako u korijen svoje teme ubacite praznu datoteku pod nazivom `light.mode`.)

### Zasloni podizanja sustava i prijave

Zaslon koji pri podizanju sustava traži lozinku diska i zaslon za prijavu crtaju logotip Omarchyja u boji `accent` vaše teme na njezinoj boji `background`, s poljem za lozinku u boji `foreground` i bojom `red` za netočnu lozinku. Za njih ne morate isporučiti ništa dodatno, a datoteka `unlock.png` ili `preview-unlock.png` teme ne koristi se. Na Apple Silicon Mac računalima zaslon za lozinku diska zadržava zadani izgled Omarchyja bez obzira na temu.

### Tematiziranje aplikacija koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy kako da joj promijeni izgled pomoću predloška. Ubacite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira uz dodatak ekstenzije `.tpl` i napišite konfiguraciju koristeći `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatak palete kao rezervirana mjesta. Svaki put kad promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj se mapi nalazi potpuno komentirana datoteka `alacritty.toml.tpl.sample` koju možete kopirati. Ona navodi svaku varijablu koju možete koristiti, uz modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez znaka `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i za nadjačavanje načina na koji se mijenja izgled ugrađene aplikacije.

### Dijeljenje vaše teme

Kako biste podijelili svoju temu, postavite je na javni git poslužitelj, poput GitHuba. Ljudi je zatim mogu instalirati pomoću _Install > Style > Theme_ u izborniku Omarchyja (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazivati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora počinjati slovom, znamenkom ili crticom podvlačenja.
- Ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika slova automatski se pretvaraju u mala.
- Sve ostalo, poput razmaka, navodnika ili znaka koji nije iz engleskog jezika, odbija se pri instalaciji.

Dakle `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` instaliraju se bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instaliranje tuđe teme trebalo bi promijeniti kako vaša radna površina izgleda, a nikada što se na njoj izvodi. Zato Omarchy te dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, a Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** naredbom `omarchy theme install` zadržava sve što je boja, a gubi nekoliko datoteka koje bi izvodile kod na vašem računalu.

Što se uklanja iz instalirane teme i zašto:

| Datoteka | Zašto se uklanja |
| --- | --- |
| Bilo koja `.lua` datoteka | Datoteka teme `hyprland.lua` je Lua koju vaš kompozitor izvodi pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navodi program koji vaš terminal pokreće |
| `vscode.json` | Navodi VSCode ekstenziju koju treba instalirati |

Sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine i pregledi, sve se zadržava. Samo ono što je uklonjeno ponovno se generira iz datoteke `colors.toml` na vašem računalu. Dakle, ako dijelite temu, nemojte je graditi oko tih datoteka.

Omarchy razlikuje te dvije vrste prema tome ima li tema u sebi vlastiti git repozitorij, što je ono što `omarchy theme install` ostavlja za sobom kad klonira.
