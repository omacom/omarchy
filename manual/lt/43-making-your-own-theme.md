# Savo temos kūrimas

Galite pridėti savo temų į `~/.config/omarchy/themes`. Tiesiog nukopijuokite vieną iš esamų kaip pagrindą (žiūrėkite `/usr/share/omarchy/themes`), tada pritaikykite pagal savo skonį. Kol jūsų tema yra tame aplanke, ji bus įtraukta į temų pasirinkimo meniu.

Pagrindinis failas, kurį turite pritaikyti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, kuris vėliau naudojamas konfigūracijoms generuoti terminalui (Foot/Alacritty/Ghostty/Kitty), btop, Chrome ir kitoms Chromium naršyklėms, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt programoms, klaviatūros foniniam apšvietimui, įvesties metodui, ekrano bendrinimo parinkikliui, programų piktogramoms, keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr) ir visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakinimo ekranui).

Taip pat galite naudoti pridėtą Aether programą ir sukurti naują temą naudodami mielą GUI sąsają, kurioje galėsite žaisti su spalvomis ir ieškoti fonų. Tiesiog paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką gali turėti įdiegta tema

Tema, kurią patys parašote `~/.config/omarchy/themes`, gali turėti viską, ko norite — tai jūsų kompiuteris ir jūsų failas, o Omarchy pritaiko viską.

Tema, kurią įdiegiate iš kieno nors kito saugyklos su `omarchy theme install`, išlaiko viską, kas susiję su spalvomis, ir praranda saujelę failų, kurie vykdytų kodą jūsų kompiuteryje: bet kokį `.lua` failą, terminalo konfigūracijas (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) ir `vscode.json`. Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius vykdo prisijungus, terminalo konfigūracija nurodo programą, kurią paleidžia jūsų terminalas, o `vscode.json` nurodo įdiegtiną VSCode plėtinį. Kieno nors temos diegimas turėtų keisti tai, kaip atrodo jūsų darbalaukis, o ne tai, kas jame veikia.

Visa kita veikia lygiai taip, kaip temos autorius parašė — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai ir peržiūros išsaugomi. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo sugeneruojama iš `colors.toml`.

Omarchy jas skiria pagal tai, ar tema turi savo git saugyklą, kurią `omarchy theme install` palieka klonuodamas. Taigi jūsų parašyta tema lieka jūsų, o iš interneto atsisiųsta lieka tik spalvomis.

### Šviesusis režimas

Jei kuriate šviesiojo režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji visoms programoms bus automatiškai susieta su šviesiuoju režimu. (Senasis būdas — įmesti tuščią failą `light.mode` į temos šaknį — taip pat vis dar veikia.)

### Paleidimo ir prisijungimo ekranai

Ekranas, kuris paleidžiant prašo disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva jos `background` fone, o slaptažodžio laukas piešiamas `foreground` spalva, o `red` naudojama neteisingam slaptažodžiui. Jiems nereikia nieko papildomai pateikti: Omarchy nebenaudoja temos `unlock.png` ar `preview-unlock.png`. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Kaip pritaikyti temą programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra tame sąraše, galite patys išmokyti Omarchy jai pritaikyti temą naudodami šabloną. Įdėkite failą į `~/.config/omarchy/themed/`, pavadintą pagal jo generuojamą konfigūraciją, pridėdami `.tpl` plėtinį, ir parašykite konfigūraciją su `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusia palete kaip vietaženkliais. Kiekvieną kartą keičiant temas failas iš naujo sugeneruojamas su tos temos spalvomis.

Tame aplanke yra išsamiai komentuotas `alacritty.toml.tpl.sample`, nuo kurio galite kopijuoti — jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat `_strip` ir `_rgb` modifikatoriai programoms, kurios nori spalvų be `#` arba dešimtaine RGB forma. Jūsų šablonai turi pirmenybę prieš paties Omarchy šablonus, todėl taip taip pat galite perrašyti, kaip tema pritaikoma integruotai programai.

### Temos platinimas

Jei norite platinti savo temą, kad kiti galėtų ja naudotis, turite ją įkelti į viešą git serverį, pavyzdžiui, GitHub. Tada žmonės galės ją įdiegti Omarchy meniu pasirinkdami _Diegimas > Stilius > Tema_ ir naudodami tą URL. Rekomenduojama laikytis pavadinimų tvarkos `omarchy-[themename]-theme`, nes įdiegus tema temų pasirinkimo meniu bus teisingai rodoma tik kaip `[themename]`.

Ta likusi `[themename]` dalis tampa temos katalogo pavadinimu, todėl jis turi būti toks, kurį Omarchy gali saugiai perduoti: jis turi prasidėti raide, skaitmeniu arba pabraukimo brūkšniu, o likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`. Didžiosios raidės jums pakeičiamos mažosiomis, bet visa kita — tarpas, kabutė, neangliškas rašmuo — diegimo metu atmetama, o ne paverčiama katalogo pavadinimu. Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` įsidiegia be problemų.

Atminkite, kad įdiegus iš saugyklos, bet koks jos pateikiamas `.lua`, terminalo konfigūracija ar `vscode.json` yra pašalinamas, todėl nekurkite temos aplink juos.

Savo temą į [papildomų temų puslapį](https://omarchy.org/themes/) galite įtraukti nusiųsdami pull request į [omarchy-site saugyklą](https://github.com/omacom-io/omarchy-site).
