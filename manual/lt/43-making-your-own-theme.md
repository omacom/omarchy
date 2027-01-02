# Savo temos kūrimas

Tema yra aplankas, esantis `~/.config/omarchy/themes`. Jos šerdis yra vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkamomis konfigūracijomis kiekvienai programai, kuriai ji suteikia temą. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra trys būdai ją sukurti:

- **Su agentu.** Pasirinkite _Vibe Studios > Theme_ agentų skydelyje, atidarykite Theme Studio iš programų paleidyklės arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką arba vietą. Theme Studio nupiešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Perjunkite ją tarp langų, meniu ir skydelių bei tik fono paveikslėlio, patys pakeiskite bet kurią spalvą ar fono paveikslėlį ir paspauskite _Apply theme_, kai jums patiks. Pasirinkite _Full theme_, kad gautumėte temą su viskuo, ką tema gali turėti: šviesia ir tamsia versijomis, langų kampais, tarpais ir rėmeliais, animacijomis, permatomais terminalais, meniu, žymekliais ir logotipais. _Add to this theme_ prideda tai, ko temai trūksta, todėl paprasta tema vėliau gali išaugti.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (žiūrėkite `/usr/share/omarchy/themes`), tada tobulinkite, kiek širdis geidžia.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant mielą GUI, žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Kurioms programoms temą suteikia colors.toml

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, iš kurio generuojamos konfigūracijos:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakinimo ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo parinkikliui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesus režimas

Jei kuriate šviesaus režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji automatiškai bus susieta su šviesiu režimu visose programose. (Taip pat veikia tuščio failo, pavadinto `light.mode`, įmetimas į temos šakninį aplanką.)

### Paleidimo ir prisijungimo ekranai

Ekranas, kuriame paleidžiant prašoma disko slaptažodžio, ir prisijungimo ekranas nupiešia Omarchy logotipą jūsų temos `accent` spalva jos `background` fone, o slaptažodžio lauką rodo jos `foreground` spalva ir `red` spalva, jei slaptažodis neteisingas. Jiems nieko papildomo pateikti nereikia, bet tema gali: `splash/unlock.png` užima logotipo vietą, o `splash/shutdown.png` – išjungimo ekrano piktogramos vietą. Maži paveikslėliai iki 320 x 200 pikselių laikomi pikselių piešiniais ir padidinami sveikais žingsniais; didesni paveikslėliai sklandžiai atvaizduojami visa raiška (iki 1920 x 1200 atrakinimo atveju ir 960 x 540 išjungimo atveju). Kad paveikslėlis judėtų, šalia jo pridėkite kitus kadrus kaip `unlock-2.png`, `unlock-3.png` ir taip toliau (arba `shutdown-2.png`), iki 16 tokio pat dydžio kadrų: atrakinimo paveikslėlis rodomas, kol diskas atrakinamas, o išjungimo paveikslėlis – kol kompiuteris išsijungia. `unlock.png` arba `preview-unlock.png`, esantis šalia `colors.toml`, nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Paleidimo garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Į temos šakninį aplanką pridėkite maždaug dviejų sekundžių trukmės `startup.mp3`, `startup.ogg` arba `startup.wav`; viskas, kas tęsiasi ilgiau nei dvi su puse sekundės, nutraukiama. Paleidimo garsai išjungti, kol jų neįjungiate dalyje _Appearance > Sounds > Startup_, kurioje taip pat paleidžiamas dabartinės temos garsas, kad galėtumėte jį išgirsti. Kad išgirstumėte jį dar kartą, paleiskite `omarchy theme startup sound play`.

### Piktogramos, žymekliai, ekrano užsklanda ir šriftai

Tema gali peržengti spalvas ir atsinešti savus kiekvieną iš šių dalykų. Jie rodomi, kol jūsų tema įjungta, o tai, ką žmonės buvo pasirinkę patys, grįžta su kita tema:

- `icons/` laiko programų piktogramas, išdėstytas kaip [piktogramų rinkinys](39-themes.md). Kad naudotumėte rinkinį, kurį Omarchy jau turi, vietoj to įvardykite jį `theme.toml`: `name = "Cutout"` dalyje `[icons]`. Kai yra abu, jūsų piktogramos dedamos ant to rinkinio viršaus.
- `cursors/` laiko pelės žymeklius, išdėstytus kaip žymeklių rinkinys.
- `screensaver/` laiko pasikartojantį `screensaver.mp4` arba `screensaver.frag` šešėliavimo programą, kurią turi nupiešti vaizdo plokštė.
- `fonts/` laiko šriftus juostai, meniu ir pranešimams. `family`, šrifto pavadinimas, ir `file`, jo failas aplanke, pasirenka vieną: dalyje `[font]` faile `shell.toml`, jei tema turi `colors.toml`, arba dalyje `[shell.font]`, jei ji turi `theme.toml`, kuris laiko visą temą ir užima `colors.toml` vietą. Terminalas išlaiko šriftą, kurį žmonės pasirinko, nebent `theme.toml` turi `font` dalyje `[terminal]`.

### Temų taikymas programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy suteikti jai temą naudodami šabloną. Įmeskite failą į `~/.config/omarchy/themed/`, pavadintą pagal konfigūraciją, kurią jis generuoja, pridėjus plėtinį `.tpl`, ir parašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, nuo `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip pakaitos žymes. Kaskart, kai perjungiate temas, failas iš naujo sugeneruojamas su tos temos spalvomis.

Tame aplanke yra išsamiai pakomentuotas `alacritty.toml.tpl.sample`, nuo kurio galite kopijuoti. Jis išvardija kiekvieną kintamąjį, kurį galite naudoti, taip pat modifikatorius `_strip` ir `_rgb`, skirtus programoms, kurios nori savo spalvų be `#` arba dešimtaine RGB forma. Jūsų šablonai turi pirmenybę prieš pačios Omarchy šablonus, todėl tai taip pat galite naudoti, kad pakeistumėte, kaip temą gauna integruota programa.

### Savo temos platinimas

Kad pasidalintumėte savo tema, įkelkite ją į viešą git serverį, pavyzdžiui, GitHub. Tada žmonės galės ją įdiegti naudodami _Appearance > Theme > Install_ Omarchy meniu (`Super + Space`) ir tą URL.

Saugyklą pavadinkite `omarchy-[themename]-theme`, ir po įdiegimo tema teisingai rodoma temų pasirinkimo meniu tiesiog kaip `[themename]`. Tas `[themename]` tampa temos aplanko pavadinimu, todėl jam taikomos taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo brūkšniu.
- Likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums pakeičiamos į mažąsias.
- Visa kita, pavyzdžiui, tarpas, kabutė arba ne angliškas simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visos įdiegiamos be problemų.

Savo temą galite įtraukti į [papildomų temų puslapį](https://omarchy.org/themes/) atsiųsdami pull request į [omarchy-site saugyklą](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kieno nors kito temos įdiegimas turėtų keisti tai, kaip atrodo jūsų darbalaukis, bet niekada tai, ką jis paleidžia. Todėl Omarchy su dviejų rūšių temomis elgiasi skirtingai:

- **Tema, kurią parašote patys** aplanke `~/.config/omarchy/themes`, gali turėti ką tik norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy pritaiko viską.
- **Tema, įdiegta iš kieno nors kito saugyklos** naudojant `omarchy theme install`, išlaiko viską, kas susiję su spalvomis, ir praranda tą saujelę failų, kurie jūsų kompiuteryje paleistų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Jei tema neturi `theme.toml`, visa kita vis tiek veikia tiksliai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai, peržiūros ir visos piktogramos, žymekliai, ekrano užsklanda bei šriftai išsaugomi. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo sugeneruojama iš `colors.toml`. Todėl, jei platinate temą, nekurkite jos aplink tuos failus. Vietoj to tas pačias išvaizdas įdėkite į `theme.toml`, ir jos veiks visiems, kas ją įdiegs.

Omarchy šias dvi rūšis atskiria pagal tai, ar tema viduje turi savo git saugyklą – būtent tai `omarchy theme install` palieka po klonavimo.

## Vienas failas visai temai

`theme.toml` gali laikyti viską: spalvas, tai, kiek permatomi terminalai, langų išdėstymą, tarpus, kampus, šešėlius, animacijas, pavadinimo juostas ir paveikslų rėmelius, juostą, meniu ir skydelius, pelės žymeklius ir logotipą skiltyje About. Jis taip pat gali sutvarkyti juostą, doką ir piktogramas darbalaukyje, o jūsiškiai grįžta, kai perjungiate į kitą temą. Tada šalia jo yra tik paveikslėliai, o senesni failai ignoruojami. Jis taip pat gali turėti šviesią ir tamsią temos versijas:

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

Perjunkite tarp jų naudodami `omarchy theme mode light` ir `omarchy theme mode dark`. [Kiekvienas nustatymas išvardytas čia](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
