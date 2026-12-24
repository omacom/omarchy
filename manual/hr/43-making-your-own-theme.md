# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Njezino je srce jedna datoteka s bojama, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj određuje temu. Dok god je vaša tema unutar te mape, uključena je u izbornik za odabir teme.

Postoje tri načina kako je izraditi:

- **S agentom.** Odaberite _Make something cool > Theme_ na ploči agenata, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, ugođaj ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu kako biste vidjeli pozadinu bez prozora, sami promijenite bilo koju boju ili pozadinu i pritisnite _Apply theme_ kad vam se svidi.
- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (potražite u `/usr/share/omarchy/themes`), a zatim je dotjerujte po svojoj želji.
- **S Aetherom.** Priložena aplikacija Aether omogućuje vam izradu nove teme pomoću lijepog GUI-ja za igranje bojama i pretraživanje pozadina. Pokrenite je iz mreže aplikacija pomoću `Super + Alt + Space`.

### Čemu colors.toml određuje temu

Glavna datoteka koju morate dotjerati je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornju traku, izbornik, obavijesti, OSD i zaslon za zaključavanje) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge Chromium preglednike
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, metodu unosa i birač dijeljenja zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način rada

Ako izrađujete temu sa svijetlim načinom rada, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom rada za sve aplikacije. (Ostavljanje prazne datoteke pod nazivom `light.mode` u korijenu vaše teme također radi.)

### Zasloni za pokretanje i prijavu

Zaslon koji pri pokretanju traži lozinku pogona i zaslon za prijavu crtaju Omarchy logotip u boji `accent` vaše teme na njezinoj `background`, s poljem za lozinku u njezinoj `foreground` i `red` za pogrešnu lozinku. Za njih ne morate isporučiti ništa dodatno, a `unlock.png` ili `preview-unlock.png` teme ne koristi se. Na Apple Silicon Mac računalima zaslon za lozinku pogona zadržava zadani izgled Omarchyja bez obzira na temu.

### Određivanje teme aplikacijama koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, možete sami naučiti Omarchy da joj određuje temu pomoću predloška. Ostavite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira plus ekstenziju `.tpl` i napišite konfiguraciju s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatkom palete kao rezerviranim mjestima. Svaki put kad promijenite temu, datoteka se regenerira s bojama te teme.

U toj se mapi nalazi potpuno komentirana datoteka `alacritty.toml.tpl.sample` koju možete kopirati. Navodi svaku varijablu koju možete koristiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez znaka `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i za nadjačavanje načina na koji se određuje tema ugrađenoj aplikaciji.

### Distribucija vaše teme

Kako biste podijelili svoju temu, postavite je na javni git poslužitelj, poput GitHuba. Ljudi je zatim mogu instalirati pomoću _Install > Style > Theme_ u Omarchy izborniku (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazivati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora započeti slovom, znamenkom ili donjom crticom.
- Ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika se slova za vas pretvaraju u mala.
- Sve ostalo, poput razmaka, navodnika ili znaka koji nije engleski, odbija se u vrijeme instalacije.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi instaliraju bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema može sadržavati

Instaliranje tuđe teme trebalo bi promijeniti kako vaša radna površina izgleda, nikad što pokreće. Zato Omarchy dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka, a Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** pomoću `omarchy theme install` zadržava sve što je boja, a gubi nekolicinu datoteka koje bi pokretale kod na vašem računalu.

Što se izbacuje iz instalirane teme i zašto:

| Datoteka | Zašto se izbacuje |
| --- | --- |
| Bilo koja `.lua` datoteka | `hyprland.lua` teme je Lua koju vaš kompozitor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala navodi program koji vaš terminal pokreće |
| `vscode.json` | Navodi VSCode proširenje koje treba instalirati |

Sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine i pregledi sve se zadržava. Samo se ono što je izbačeno regenerira iz `colors.toml` na vašem računalu. Zato, ako distribuirate temu, nemojte je graditi oko tih datoteka.

Omarchy razlikuje dvije vrste prema tome ima li tema vlastiti git repozitorij unutar sebe, što je ono što `omarchy theme install` ostavlja za sobom kad klonira.
