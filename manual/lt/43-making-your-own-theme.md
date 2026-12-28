# Savo temos kūrimas

Tema yra aplankas, esantis `~/.config/omarchy/themes`. Jos šerdis yra vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkančiomis konfigūracijomis kiekvienai programai, kuriai ji taiko temą. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra trys būdai ją sukurti:

- **Su agentu.** Agentų skydelyje pasirinkite _Vibe Studios > Theme_, programų paleidyklėje atidarykite Theme Studio arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte meniu ir skydelius, ir dar kartą, kad pamatytumėte tik ekrano foną, patys pakeiskite bet kurią spalvą ar ekrano foną ir paspauskite _Taikyti temą_, kai jums patiks. Pažymėkite _Visa tema_, kad gautumėte temą su viskuo, ką tema gali turėti: šviesią ir tamsią versijas, langų kampus, tarpus ir kraštines, animacijas, permatomus terminalus, meniu, žymeklius ir logotipus. _Šioje temoje_ rodo, ką tema turi, ir prideda tai, ko jai trūksta, todėl paprasta tema vėliau gali išaugti.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (žiūrėkite `/usr/share/omarchy/themes`), tada koreguokite pagal savo skonį.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant mielą GUI, skirtą žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Kam colors.toml taiko temą

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakto ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo parinkikliui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesusis režimas

Jei kuriate šviesiojo režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji bus automatiškai susieta su šviesiuoju režimu visose programose. (Taip pat veikia tuščio failo, pavadinto `light.mode`, įdėjimas į jūsų temos šakninį aplanką.)

### Paleidimo ir prisijungimo ekranai

Ekranas, kuris paleidžiant prašo disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva ant jos `background`, o slaptažodžio lauką – `foreground` spalva ir `red` spalva neteisingam slaptažodžiui. Jiems nereikia nieko papildomai pateikti, bet tema gali: `splash/unlock.png` užima logotipo vietą, o `splash/shutdown.png` – išjungimo ekrano piktogramos vietą. Pieškite juos kaip pikselinį piešinį, kurio dydis yra iki 320 x 200 pikselių ir 16 spalvų. Didesni sumažinami iki to dydžio. `unlock.png` arba `preview-unlock.png` šalia `colors.toml` nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Paleidimo garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Į savo temos šakninį aplanką pridėkite maždaug dviejų sekundžių `startup.mp3`, `startup.ogg` arba `startup.wav`; viskas, kas viršija dvi su puse sekundės, nukerpama. Paleidimo garsai išjungti, kol jų neįjungiate skiltyje _Išvaizda > Garsai > Paleidimas_, kurioje taip pat paleidžiamas dabartinės temos garsas, kad galėtumėte jį išgirsti. Norėdami išgirsti jį dar kartą, paleiskite `omarchy theme startup sound play`.

### Piktogramos, žymekliai, ekrano užsklanda ir šriftai

Tema gali neapsiriboti spalvomis ir atsinešti savus kiekvieną iš jų. Jie rodomi, kol jūsų tema įjungta, o tai, ką žmonės buvo pasirinkę patys, grįžta su kita tema:

- `icons/` saugo programų piktogramas, išdėstytas kaip [piktogramų rinkinys](39-themes.md).
- `cursors/` saugo pelės žymeklius, išdėstytus kaip žymeklių rinkinys.
- `screensaver/` saugo `screensaver.mp4`, kuris kartojamas, arba `screensaver.frag` šeiderį, kurį turi nupiešti vaizdo plokštė.
- `fonts/` saugo šriftus juostai, meniu ir pranešimams. `family`, šrifto pavadinimas, ir `file`, jo failas aplanke, parenka vieną: skiltyje `[font]` faile `shell.toml`, kai tema turi `colors.toml`, arba skiltyje `[shell.font]`, kai ji turi `theme.toml`, kuriame yra visa tema ir kuris užima `colors.toml` vietą. Terminalas išlaiko šriftą, kurį žmonės pasirinko.

### Temų taikymas programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy taikyti jai temą naudodami šabloną. Į aplanką `~/.config/omarchy/themed/` įdėkite failą, pavadintą pagal konfigūraciją, kurią jis generuoja, pridėjus `.tpl` plėtinį, ir parašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, nuo `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip vietos ženklius. Kiekvieną kartą, kai perjungiate temas, failas iš naujo sugeneruojamas su tos temos spalvomis.

Tame aplanke yra išsamiai pakomentuotas `alacritty.toml.tpl.sample`, kurį galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat modifikatoriai `_strip` ir `_rgb`, skirti programoms, kurioms spalvų reikia be `#` arba kaip dešimtainės RGB reikšmės. Jūsų šablonai turi pirmenybę prieš paties Omarchy šablonus, todėl tai taip pat galite naudoti norėdami pakeisti, kaip tema taikoma integruotai programai.

### Savo temos platinimas

Norėdami bendrinti savo temą, įkelkite ją į viešą git serverį, pavyzdžiui, GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) pasirinkę _Išvaizda > Tema > Įdiegti_ ir nurodę tą URL.

Repozitoriją pavadinkite `omarchy-[themename]-theme`, ir po įdiegimo tema temų pasirinkimo meniu teisingai rodoma tiesiog kaip `[themename]`. Tas `[themename]` tampa temos katalogo pavadinimu, todėl jam taikomos taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimu.
- Likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums automatiškai paverčiamos mažosiomis.
- Visa kita, pavyzdžiui, tarpas, kabutė ar ne anglų kalbos simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` įdiegiamos be problemų.

Galite pridėti savo temą į [papildomų temų puslapį](https://omarchy.org/themes/) atsiųsdami pull request į [omarchy-site repozitoriją](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kažkieno temos įdiegimas turėtų keisti tai, kaip atrodo jūsų darbalaukis, o niekada – tai, ką jis paleidžia. Todėl Omarchy šias dvi temų rūšis vertina skirtingai:

- **Tema, kurią parašote patys** aplanke `~/.config/omarchy/themes`, gali turėti viską, ko norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy pritaiko viską.
- **Tema, įdiegta iš kažkieno kito repozitorijos** naudojant `omarchy theme install`, išlaiko viską, kas susiję su spalvomis, ir praranda saujelę failų, kurie jūsų kompiuteryje paleistų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet kuris `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius paleidžia prisijungus |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią paleidžia jūsų terminalas |
| `vscode.json` | Jis nurodo įdiegtiną VSCode plėtinį |

Jei tema neturi `theme.toml`, visa kita vis tiek veikia tiksliai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai, peržiūros ir visos piktogramos, žymekliai, ekrano užsklanda bei šriftai išsaugomi. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo sugeneruojama iš `colors.toml`. Taigi, jei platinate temą, nekurkite jos remdamiesi tais failais. Vietoj to tas pačias išvaizdas įdėkite į `theme.toml`, ir jos veiks visiems, kas ją įsidiegs.

Omarchy šias dvi rūšis atskiria pagal tai, ar tema turi savo git repozitoriją viduje, o būtent tai `omarchy theme install` palieka po klonavimo.

## Vienas failas visai temai

`theme.toml` gali turėti viską: spalvas, tai, kiek permatomi terminalai, langų išdėstymą, tarpus, kampus, šešėlius, animacijas, pavadinimo juostas ir paveikslų rėmus, juostą, meniu ir skydelius, pelės žymeklius ir logotipą skiltyje About. Tada šalia jo yra tik paveikslėliai, o senesni failai ignoruojami. Jame taip pat gali būti šviesi ir tamsi temos versijos:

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

Perjunkite tarp jų naudodami `omarchy theme mode light` ir `omarchy theme mode dark`. [Visi nustatymai išvardyti čia](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
