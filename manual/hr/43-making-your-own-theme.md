# Izrada vlastite teme

Vlastite teme možete dodati u `~/.config/omarchy/themes`. Samo kopirajte jednu od postojećih kao osnovu (potražite u `/usr/share/omarchy/themes`), pa je zatim prilagodite po želji. Dok god je vaša tema unutar te mape, bit će uključena u izbornik za odabir tema.

Glavna datoteka koju morate prilagoditi je `colors.toml`. Ona definira skup boja koji se zatim koristi za generiranje konfiguracija za terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome i druge Chromium preglednike, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt aplikacije, pozadinsko osvjetljenje tipkovnice, metodu unosa, birač za dijeljenje zaslona, ikone aplikacija, nekoliko AI alata (Claude, Pi, Hermes, T3 Code, Herdr) i cijelu Omarchy ljusku (gornja traka, izbornik, obavijesti, OSD i zaključani zaslon).

Također možete koristiti uključenu Aether aplikaciju za izradu nove teme pomoću ljupkog GUI sučelja za igranje s bojama i pretraživanje pozadina. Samo je pokrenite iz mreže aplikacija putem `Super + Alt + Space`.

### Što instalirana tema može sadržavati

Tema koju sami napišete u `~/.config/omarchy/themes` može sadržavati što god želite — to je vaš stroj i vaša datoteka, a Omarchy primjenjuje sve to.

Tema koju instalirate iz tuđeg repozitorija pomoću `omarchy theme install` zadržava sve što je boja, a gubi nekolicinu datoteka koje bi pokretale kôd na vašem stroju: svaku `.lua` datoteku, konfiguracije terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) i `vscode.json`. `hyprland.lua` teme je Lua koju vaš kompozitor pokreće pri prijavi, konfiguracija terminala imenuje program koji vaš terminal pokreće, a `vscode.json` imenuje VSCode proširenje koje treba instalirati. Instaliranje nečije teme trebalo bi promijeniti kako vaša radna površina izgleda, nikad što ona pokreće.

Sve ostalo i dalje radi točno onako kako je autor teme napisao — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, pozadine i pregledi, sve se zadržava. Samo se ono što je odbačeno ponovno generira iz `colors.toml` na vašem stroju.

Omarchy razlikuje to dvoje prema tome ima li tema vlastiti git repozitorij unutar sebe, što je ono što `omarchy theme install` ostavlja iza sebe kad klonira. Tako tema koju ste napisali ostaje vaša, a ona koju ste povukli s interneta ostaje boje.

### Svijetli način

Ako izrađujete temu sa svijetlim načinom, postavite `mode = "light"` na vrh vašeg `colors.toml`. Zatim će automatski biti uparena sa svijetlim načinom za sve aplikacije. (Stari način ispuštanja prazne datoteke zvane `light.mode` u korijen vaše teme također i dalje radi.)

### Zasloni za pokretanje i prijavu

Zaslon koji pri pokretanju traži lozinku diska i zaslon za prijavu crtaju Omarchy logo u `accent` boji vaše teme na njezinoj `background`, s poljem za lozinku u njezinoj `foreground` i `red` za pogrešnu lozinku. Za njih ne morate isporučiti ništa dodatno: Omarchy više ne koristi `unlock.png` ili `preview-unlock.png` teme. Na Apple Silicon Macovima zaslon za lozinku diska zadržava zadani izgled Omarchyja bez obzira na temu.

### Tematiziranje aplikacija koje Omarchy ne pokriva

Ako koristite aplikaciju koja nije na tom popisu, Omarchy možete sami naučiti da je tematizira pomoću predloška. Umetnite datoteku u `~/.config/omarchy/themed/` nazvanu prema konfiguraciji koju generira plus ekstenzija `.tpl` i napišite konfiguraciju s `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` i ostatkom palete kao rezerviranim mjestima. Svaki put kad promijenite temu, datoteka se ponovno generira s bojama te teme.

U toj mapi nalazi se potpuno komentirana datoteka `alacritty.toml.tpl.sample` iz koje možete kopirati — navodi svaku varijablu koju možete koristiti, plus modifikatore `_strip` i `_rgb` za aplikacije koje žele svoje boje bez `#` ili kao decimalni RGB. Vaši predlošci imaju prednost pred Omarchyjevima, pa ovo možete koristiti i za nadjačavanje načina na koji se tematizira ugrađena aplikacija.

### Distribuiranje vaše teme

Ako želite distribuirati svoju temu kako bi je drugi mogli koristiti, morate je postaviti na javni git poslužitelj, kao što je GitHub. Zatim je ljudi mogu instalirati pomoću _Install > Style > Theme_ u Omarchy izborniku koristeći taj URL. Preporučuje se da slijedite konvenciju imenovanja `omarchy-[themename]-theme`, jer će se tema nakon instalacije ispravno prikazivati kao samo `[themename]` u izborniku za odabir tema.

Taj preostali `[themename]` postaje naziv direktorija teme, pa mora biti onaj kojim Omarchy može sigurno rukovati: mora počinjati slovom, znamenkom ili podvlakom, a ostatak može sadržavati slova, znamenke, `.`, `_`, `+` i `-`. Velika slova se za vas pretvaraju u mala, ali sve ostalo — razmak, navodnik, znak koji nije engleski — odbija se u vrijeme instalacije umjesto da se pretvori u naziv direktorija. Tako se `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` svi instaliraju bez problema.

Imajte na umu da se nakon instalacije iz repozitorija svaki `.lua`, konfiguracija terminala ili `vscode.json` koji isporučuje odbacuje, pa nemojte graditi temu oko njih.

Svoju temu možete dodati na [stranicu s dodatnim temama](https://omarchy.org/themes/) slanjem pull requesta u [omarchy-site repozitorij](https://github.com/omacom-io/omarchy-site).
