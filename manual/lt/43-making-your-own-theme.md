# Savo temos kūrimas

Tema yra aplankas `~/.config/omarchy/themes`. Jos šerdis yra vienas spalvų failas, `colors.toml`, kurį Omarchy paverčia atitinkamomis konfigūracijomis kiekvienai programai, kuriai pritaiko temas. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra trys būdai ją sukurti:

- **Su agentu.** Pasirinkite _Vibe Studios > Theme_ agentų skydelyje, atidarykite Theme Studio iš programų paleidyklės arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte meniu ir skydelius, ir dar kartą, kad matytumėte tik foną, patys pakeiskite bet kurią spalvą ar foną ir paspauskite _Apply theme_, kai jums patiks. Pažymėkite _A full theme_, kad gautumėte temą su viskuo, ką tema gali turėti: šviesia ir tamsia versijomis, langų kampais, tarpais ir rėmeliais, animacijomis, permatomais terminalais, meniu, žymekliais ir logotipais. _In this theme_ rodo, ką tema turi, ir prideda tai, ko jai trūksta, todėl paprasta tema vėliau gali išaugti.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (pažiūrėkite į `/usr/share/omarchy/themes`), tada koreguokite iki malonumo.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant mielą GUI, kad galėtumėte žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Kam temas pritaiko `colors.toml`

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, kuris naudojamas konfigūracijoms generuoti:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakinimo ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo pasirinkikliui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesus režimas

Jei kuriate šviesaus režimo temą, nustatykite `mode = "light"` savo `colors.toml` viršuje. Tada ji automatiškai bus susieta su šviesiu režimu visoms programoms. (Taip pat veikia tuščio failo pavadinimu `light.mode` įmetimas į temos šaknį.)

### Paleidimo ir prisijungimo ekranai

Ekranas, kuris paleidžiant prašo disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva ant jos `background`, su slaptažodžio lauku jos `foreground` spalva ir `red` spalva neteisingam slaptažodžiui. Jiems nereikia nieko papildomai pateikti, bet tema gali: `splash/unlock.png` užima logotipo vietą, o `splash/shutdown.png` – išjungimo ekrano piktogramą. Maži vaizdai iki 320 iš 200 pikselių laikomi pikselių menu ir didinami sveikais žingsniais; didesni vaizdai sklandžiai atvaizduojami visa raiška (iki 1920 iš 1200 unlock ir 960 iš 540 shutdown). Kad vaizdas judėtų, pridėkite kitus jo kadrus šalia kaip `unlock-2.png`, `unlock-3.png` ir taip toliau (arba `shutdown-2.png`), iki 16 to paties dydžio: unlock paveikslėlis groja, kol diskas atrakinamas, o shutdown paveikslėlis – kol kompiuteris išsijungia. `unlock.png` arba `preview-unlock.png` šalia `colors.toml` nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Paleidimo garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Pridėkite maždaug dviejų sekundžių `startup.mp3`, `startup.ogg` arba `startup.wav` į temos šaknį; viskas, kas viršija dvi su puse sekundės, yra nutraukiama. Paleidimo garsai yra išjungti, kol jų neįjungsite skiltyje _Appearance > Sounds > Startup_, kurioje taip pat grojamas dabartinės temos garsas, kad galėtumėte jį išgirsti. Norėdami išgirsti jį dar kartą, paleiskite `omarchy theme startup sound play`.

### Piktogramos, žymekliai, ekrano užsklanda ir šriftai

Tema gali neapsiriboti spalvomis ir atsinešti savo kiekvieną iš šių dalykų. Jie rodomi, kol jūsų tema įjungta, o tai, ką žmonės buvo pasirinkę patys, grįžta su kita tema:

- `icons/` saugo programų piktogramas, išdėstytas kaip [piktogramų rinkinys](39-themes.md). Norėdami naudoti rinkinį, kurį Omarchy jau turi, įvardykite jį `theme.toml`: `name = "Cutout"` skiltyje `[icons]`.
- `cursors/` saugo pelės žymeklius, išdėstytus kaip žymeklių rinkinys.
- `screensaver/` saugo `screensaver.mp4`, kuris kartojasi, arba `screensaver.frag` šešėliuoklį, kurį turi piešti vaizdo plokštė.
- `fonts/` saugo šriftus juostai, meniu ir pranešimams. `family`, šrifto pavadinimas, ir `file`, jo failas aplanke, pasirenka vieną: skiltyje `[font]` faile `shell.toml` temai su `colors.toml` arba skiltyje `[shell.font]` temai su `theme.toml`, kuriame yra visa tema ir kuris užima `colors.toml` vietą. Terminalas išlaiko žmonių pasirinktą šriftą, nebent `theme.toml` turi `font` skiltyje `[terminal]`.

### Programų, kurių Omarchy neapima, temų pritaikymas

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy pritaikyti jai temą naudodami šabloną. Įmeskite failą į `~/.config/omarchy/themed/`, pavadintą pagal konfigūraciją, kurią jis generuoja, pridėjus `.tpl` plėtinį, ir rašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip vietos ženklius. Kiekvieną kartą, kai perjungiate temas, failas iš naujo sugeneruojamas su tos temos spalvomis.

Tame aplanke yra visiškai pakomentuotas `alacritty.toml.tpl.sample`, nuo kurio galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat `_strip` ir `_rgb` modifikatoriai programoms, kurios nori savo spalvų be `#` arba kaip dešimtainio RGB. Jūsų šablonai turi pirmenybę prieš Omarchy savuosius, todėl galite tai naudoti ir tam, kad pakeistumėte, kaip temą gauna integruota programa.

### Temos platinimas

Norėdami pasidalyti savo tema, įdėkite ją į viešą git serverį, pvz., GitHub. Tada žmonės gali ją įdiegti naudodami _Appearance > Theme > Install_ Omarchy meniu (`Super + Space`) su tuo URL.

Pavadinkite saugyklą `omarchy-[themename]-theme`, ir tema po įdiegimo temų pasirinkimo meniu teisingai rodoma tik kaip `[themename]`. Tas `[themename]` tampa temos katalogo pavadinimu, todėl jam galioja taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimu.
- Likusi dalis gali turėti raidžių, skaitmenų, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums paverčiamos mažosiomis.
- Visa kita, pvz., tarpas, kabutė arba ne angliškas simbolis, įdiegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visi įdiegiami be problemų.

Galite įtraukti savo temą į [papildomų temų puslapį](https://omarchy.org/themes/) atsiųsdami pull request į [omarchy-site saugyklą](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kito asmens temos įdiegimas turėtų keisti tai, kaip atrodo jūsų darbalaukis, niekada – tai, ką jis vykdo. Todėl Omarchy su dviejų rūšių temomis elgiasi skirtingai:

- **Tema, kurią parašote patys** aplanke `~/.config/omarchy/themes`, gali turėti viską, ko norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy pritaiko viską.
- **Tema, įdiegta iš kito asmens saugyklos** naudojant `omarchy theme install`, išsaugo viską, kas yra spalvos, ir praranda saujelę failų, kurie vykdytų kodą jūsų kompiuteryje.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet koks `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius vykdo prisijungiant |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija įvardija programą, kurią paleidžia jūsų terminalas |
| `vscode.json` | Jis įvardija įdiegtiną VSCode plėtinį |

Jei tema neturi `theme.toml`, visa kita vis tiek veikia lygiai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai, peržiūros ir visos piktogramos, žymekliai, ekrano užsklanda bei šriftai yra išsaugomi. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo sugeneruojama iš `colors.toml`. Todėl, jei platinate temą, nestatykite jos ant tų failų. Vietoj to įdėkite tą pačią išvaizdą į `theme.toml`, ir ji veiks visiems, kas ją įdiegs.

Omarchy atskiria šias dvi rūšis pagal tai, ar tema turi savo viduje savo git saugyklą, būtent tai `omarchy theme install` palieka po klonavimo.

## Vienas failas visai temai

`theme.toml` gali turėti viską: spalvas, tai, kiek permatomi terminalai, langų išdėstymą, tarpus, kampus, šešėlius, animacijas, antraščių juostas ir paveikslų rėmelius, juostą, meniu ir skydelius, pelės žymeklius ir logotipą skiltyje About. Jis taip pat gali išdėstyti juostą, doką ir piktogramas darbalaukyje, o jūsiškiai grįžta, kai perjungiate į kitą temą. Tada šalia jo yra tik paveikslėliai, o senesni failai ignoruojami. Jis taip pat gali turėti šviesią ir tamsią temos versijas:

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
