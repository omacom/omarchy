# Izrada vlastite teme

Tema je mapa u `~/.config/omarchy/themes`. Srce joj je jedna datoteka s bojama, `colors.toml`, koju Omarchy pretvara u odgovarajuće konfiguracije za svaku aplikaciju kojoj mijenja temu. Dok god je vaša tema unutar te mape, uključena je u izbornik za odabir teme.

Postoje tri načina da je izradite:

- **S agentom.** Odaberite _Vibe Studios > Tema_ na ploči agenata, otvorite Theme Studio iz pokretača aplikacija ili pokrenite `omarchy studio theme` i opišite izgled, ugođaj ili mjesto. Theme Studio crta temu kao radnu površinu dok vaš agent radi na njoj. Kliknite radnu površinu da biste vidjeli pozadinu bez prozora, sami promijenite bilo koju boju ili pozadinu i pritisnite _Primijeni temu_ kad vam se svidi.
- **Ručno.** Kopirajte jednu od postojećih tema kao osnovu (pogledajte u `/usr/share/omarchy/themes`), zatim je dotjerujte po svojoj želji.
- **Uz Aether.** Uključena aplikacija Aether omogućuje vam da izradite novu temu pomoću ljupkog GUI-ja za igranje bojama i pretraživanje pozadina. Pokrenite je iz rešetke aplikacija prečicom `Super + Alt + Space`.

### Što colors.toml tematizira

Glavna datoteka koju morate dotjerati je `colors.toml`. Ona definira skup boja koji se koristi za generiranje konfiguracija za:

- Cijelu Omarchy ljusku (gornju traku, izbornik, obavijesti, OSD i zaključani zaslon) i Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i druge Chromium preglednike
- Neovim, Helix, VSCode i Obsidian
- Qt aplikacije, ikone aplikacija, metodu unosa i birač za dijeljenje zaslona
- Pozadinsko osvjetljenje tipkovnice
- Nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr)

### Svijetli način rada

Ako izrađujete temu sa svijetlim načinom rada, postavite `mode = "light"` na vrh svoje datoteke `colors.toml`. Tada će se automatski upariti sa svijetlim načinom rada za sve aplikacije. (Radi i to da u korijen svoje teme ubacite praznu datoteku pod nazivom `light.mode`.)

### Zaslon pri pokretanju i zaslon za prijavu

Zaslon koji pri pokretanju traži lozinku diska i zaslon za prijavu crtaju Omarchy logotip u boji `accent` vaše teme na njezinoj `background`, s poljem za lozinku u boji `foreground` i `red` za pogrešnu lozinku. Za njih ne morate isporučiti ništa dodatno, a datoteke `unlock.png` ili `preview-unlock.png` teme se ne koriste. Na Apple Silicon Mac računalima zaslon za lozinku diska zadržava zadani Omarchy izgled bez obzira na temu.

### Mijenjanje tema aplikacija koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na gornjem popisu, možete i sami naučiti Omarchy da joj mijenja temu pomoću predloška. Ubacite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira plus ekstenzija `.tpl` i napišite konfiguraciju koristeći `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatak palete kao rezervirana mjesta. Svaki put kad promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi postoji potpuno komentirana datoteka `alacritty.toml.tpl.sample` koju možete kopirati. Ona navodi svaku varijablu koju možete koristiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez znaka `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i da biste nadjačali način na koji se mijenja tema ugrađene aplikacije.

### Dijeljenje vaše teme

Da biste podijelili svoju temu, postavite je na javni git poslužitelj, poput GitHub. Tada je ljudi mogu instalirati pomoću _Izgled > Tema > Instaliraj_ u Omarchy izborniku (`Super + Space`) s tim URL-om.

Nazovite repozitorij `omarchy-[themename]-theme` i tema će se nakon instalacije u izborniku za odabir teme ispravno prikazati samo kao `[themename]`. Taj `[themename]` postaje naziv direktorija teme, pa za njega postoje pravila:

- Mora početi slovom, znamenkom ili donjom crticom.
- Ostatak smije sadržavati slova, znamenke, `.`, `_`, `+` i `-`.
- Velika slova se za vas pretvaraju u mala slova.
- Sve ostalo, poput razmaka, navodnika ili neengleskog znaka, odbija se pri instalaciji.

Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi instaliraju bez problema.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [repozitorij omarchy-site](https://github.com/omacom-io/omarchy-site).

### Što instalirana tema smije sadržavati

Instaliranje tuđe teme trebalo bi promijeniti kako vaša radna površina izgleda, nikad što pokreće. Zato Omarchy te dvije vrste tema tretira različito:

- **Tema koju sami napišete** u `~/.config/omarchy/themes` može sadržavati što god želite. To je vaše računalo i vaša datoteka i Omarchy primjenjuje sve to.
- **Tema instalirana iz tuđeg repozitorija** naredbom `omarchy theme install` zadržava sve što je boja i gubi šačicu datoteka koje bi pokretale kod na vašem računalu.

Što se uklanja iz instalirane teme i zašto:

| Datoteka | Zašto se uklanja |
| --- | --- |
| Bilo koja `.lua` datoteka | Datoteka `hyprland.lua` teme je Lua koju vaš kompozitor pokreće pri prijavi |
| Konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracija terminala imenuje program koji vaš terminal pokreće |
| `vscode.json` | Imenuje VSCode proširenje koje se instalira |

Sve ostalo i dalje radi točno onako kako je autor teme napisao: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine i pregledi svi se zadržavaju. Samo ono što je uklonjeno ponovno se generira iz `colors.toml` na vašem računalu. Zato, ako dijelite temu, nemojte je graditi oko tih datoteka.

Omarchy te dvije vrste razlikuje po tome ima li tema vlastiti git repozitorij unutar sebe, što je ono što `omarchy theme install` ostavlja za sobom kad klonira.
