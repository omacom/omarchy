# Savo temos kūrimas

Tema yra aplankas kataloge `~/.config/omarchy/themes`. Jos pagrindas yra vienas spalvų failas `colors.toml`, iš kurio Omarchy sukuria suderintas konfigūracijas kiekvienai jos temomis keičiamai programai. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra trys būdai jai sukurti:

- **Su agentu.** Agentų skydelyje pasirinkite _Vibe Studios > Theme_, iš programų paleidyklės atidarykite Theme Studio arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Kol jūsų agentas dirba su tema, Theme Studio ją piešia kaip darbalaukį. Spustelėkite darbalaukį, kad pamatytumėte meniu ir skydelius, o dar kartą — kad matytumėte tik foną, patys pakeiskite bet kurią spalvą ar foną ir, kai patiks, paspauskite _Taikyti temą_. Pažymėkite _Visa tema_, kad gautumėte temą su viskuo, ką tema gali turėti: šviesų ir tamsų režimus, langų kampus, tarpus ir rėmelius, animacijas, permatomus terminalus, meniu, žymeklius ir logotipus. _Šioje temoje_ rodo, ką tema turi, ir prideda tai, ko jai trūksta, todėl paprasta tema vėliau gali išaugti.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (žiūrėkite `/usr/share/omarchy/themes`), tada tobulinkite, kiek tik norite.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant mielą GUI, žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką temomis keičia colors.toml

Pagrindinis failas, kurį turite keisti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms kurti šioms dalims:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakto ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo parinkikliui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesus režimas

Jei kuriate šviesaus režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji automatiškai bus susieta su šviesiu režimu visose programose. (Taip pat veikia ir tuščio failo pavadinimu `light.mode` įmetimas į jūsų temos šakninį katalogą.)

### Įkrovos ir prisijungimo ekranai

Ekranas, kuriame įkrovos metu prašoma disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva jos `background` fone, slaptažodžio lauką rodydami `foreground` spalva, o `red` — kai slaptažodis neteisingas. Jiems nereikia nieko papildomai pridėti, o temos `unlock.png` ar `preview-unlock.png` nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Paleisties garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Į savo temos šakninį katalogą pridėkite maždaug dviejų sekundžių `startup.mp3`, `startup.ogg` arba `startup.wav`; viskas, kas viršija dvi su puse sekundės, nukerpama. Paleisties garsai išjungti, kol jų neįjungiate skiltyje _Išvaizda > Garsai > Paleistis_, kur taip pat grojamas dabartinės temos garsas, kad galėtumėte jį išgirsti. Kad išgirstumėte jį dar kartą, paleiskite `omarchy theme startup sound play`.

### Piktogramos, žymekliai, ekrano užsklanda ir šriftai

Tema gali apimti ne tik spalvas ir atsinešti savus kiekvieną iš jų. Jie rodomi, kol jūsų tema įjungta, o tai, ką žmonės buvo pasirinkę patys, grįžta su kita tema:

- `icons/` saugo programų piktogramas, išdėstytas kaip [piktogramų rinkinys](39-themes.md).
- `cursors/` saugo pelės žymeklius, išdėstytus kaip žymeklių rinkinys.
- `screensaver/` saugo ciklu kartojamą `screensaver.mp4` arba `screensaver.frag` šešėliuoklį, kurį piešia vaizdo plokštė.
- `fonts/` saugo juostos, meniu ir pranešimų šriftus. `family`, šrifto pavadinimas, ir `file`, jo failas aplanke, pasirenka vieną: po `[font]` faile `shell.toml`, jei tema turi `colors.toml`, arba po `[shell.font]`, jei ji turi `theme.toml`, kuriame yra visa tema ir kuris pakeičia `colors.toml`. Terminalas išlaiko žmonių pasirinktą šriftą.

### Programų, kurių Omarchy neapima, temų keitimas

Jei naudojate programą, kurios nėra pirmiau pateiktame sąraše, galite patys išmokyti Omarchy keisti jos temą naudodami šabloną. Į katalogą `~/.config/omarchy/themed/` įdėkite failą, pavadintą pagal jo sukuriamą konfigūraciją, su `.tpl` plėtiniu, ir rašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip pakaitos žymes. Kas kartą perjungiant temas, failas iš naujo sukuriamas su tos temos spalvomis.

Tame aplanke yra išsamiai komentuotas `alacritty.toml.tpl.sample`, iš kurio galite kopijuoti. Jis išvardija kiekvieną kintamąjį, kurį galite naudoti, taip pat `_strip` ir `_rgb` modifikatorius programoms, kurioms spalvų reikia be `#` arba kaip dešimtainių RGB reikšmių. Jūsų šablonai turi pirmenybę prieš pačios Omarchy šablonus, todėl taip taip pat galite perrašyti, kaip keičiama integruotos programos tema.

### Savo temos platinimas

Kad pasidalytumėte savo tema, įkelkite ją į viešą git serverį, pvz., GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) pasirinkę _Išvaizda > Tema > Įdiegti_ ir nurodę tą URL.

Pavadinkite saugyklą `omarchy-[themename]-theme`, ir po įdiegimo tema temų pasirinkimo meniu bus teisingai rodoma tik kaip `[themename]`. Tas `[themename]` tampa temos katalogo pavadinimu, todėl jam taikomos taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo brūkšniu.
- Likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums pakeičiamos mažosiomis.
- Viskas kita, pvz., tarpas, kabutė ar neangliškas simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visos įdiegiamos be problemų.

Galite paprašyti, kad jūsų tema būtų pridėta prie [papildomų temų puslapio](https://omarchy.org/themes/), siųsdami pull request į [omarchy-site saugyklą](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Įdiegus kieno nors temą, turėtų pasikeisti jūsų darbalaukio išvaizda, bet niekada tai, ką jis vykdo. Todėl Omarchy su dviejų rūšių temomis elgiasi skirtingai:

- **Tema, kurią patys parašote** kataloge `~/.config/omarchy/themes`, gali turėti ką tik norite. Tai jūsų kompiuteris ir jūsų failas, o Omarchy pritaiko viską.
- **Tema, įdiegta iš kieno nors kito saugyklos** naudojant `omarchy theme install`, išlaiko viską, kas susiję su spalvomis, ir praranda saujelę failų, kurie jūsų kompiuteryje vykdytų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet koks `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius vykdo prisijungus |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią jūsų terminalas paleidžia |
| `vscode.json` | Ji nurodo įdiegtiną VSCode plėtinį |

Jei tema neturi `theme.toml`, visa kita ir toliau veikia tiksliai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai, peržiūros ir visos piktogramos, žymekliai, ekrano užsklanda bei šriftai išsaugomi. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo sukuriama iš `colors.toml`. Todėl, jei platinate temą, nekurkite jos remdamiesi tais failais. Vietoj to tas pačias išvaizdas įdėkite į `theme.toml`, ir jos veiks visiems, kas ją įdiegs.

Omarchy atskiria šias dvi rūšis pagal tai, ar tema turi savo git saugyklą viduje, o būtent tai `omarchy theme install` palieka nuklonavęs.

## Vienas failas visai temai

`theme.toml` gali turėti viską: spalvas, terminalų permatomumą, langų išdėstymą, tarpus, kampus, šešėlius ir animacijas, juostą, meniu ir skydelius, pelės žymeklius ir logotipą skiltyje About. Tada šalia jo yra tik paveikslėliai, o senesni failai ignoruojami. Jis taip pat gali turėti šviesią ir tamsią temos versijas:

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

Perjunkite tarp jų naudodami `omarchy theme mode light` ir `omarchy theme mode dark`. [Visos nuostatos išvardytos čia](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
