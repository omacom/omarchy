# Savo temos kūrimas

Tema – tai aplankas, esantis `~/.config/omarchy/themes`. Jos šerdis – vienas spalvų failas `colors.toml`, kurį Omarchy paverčia suderintomis konfigūracijomis kiekvienai programai, kuriai ji taiko temas. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra du būdai ją sukurti:

- **Rankomis.** Nukopijuokite vieną iš esamų temų kaip pagrindą (ieškokite `/usr/share/omarchy/themes`), tada koreguokite pagal savo skonį.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant gražią GUI, kurioje galite žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką apima colors.toml

Pagrindinis failas, kurį turite pakoreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti šioms sritims:

- Visam Omarchy apvalkalui (viršutinei juostai, meniu, pranešimams, OSD ir užrakto ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo parinkikliui
- Klaviatūros foniniam apšvietimui
- Keliems dirbtinio intelekto įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesusis režimas

Jei kuriate šviesiojo režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji bus automatiškai susieta su šviesiuoju režimu visose programose. (Taip pat veikia ir tuščio failo, pavadinto `light.mode`, įdėjimas į jūsų temos šaknį.)

### Paleidimo ir prisijungimo ekranai

Ekranas, kuris paleidimo metu prašo disko slaptažodžio, ir prisijungimo ekranas Omarchy logotipą piešia jūsų temos `accent` spalva ant jos `background`, slaptažodžio lauką – `foreground`, o neteisingam slaptažodžiui naudoja `red`. Jiems nereikia nieko papildomai pridėti, o temos `unlock.png` ar `preview-unlock.png` nenaudojami. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Kaip pritaikyti temas programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy jai pritaikyti temą naudodami šabloną. Įdėkite failą į `~/.config/omarchy/themed/`, pavadinkite jį pagal jo generuojamą konfigūraciją, pridėdami `.tpl` plėtinį, ir įrašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, nuo `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip vietos rezervavimo žymes. Kaskart, kai perjungiate temas, failas iš naujo sugeneruojamas su tos temos spalvomis.

Tame aplanke yra išsamiai komentuotas `alacritty.toml.tpl.sample`, kurį galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat `_strip` ir `_rgb` modifikatoriai, skirti programoms, kurios nori spalvų be `#` arba dešimtainiu RGB formatu. Jūsų šablonai turi pirmenybę prieš Omarchy šablonus, todėl taip taip pat galite perrašyti, kaip temą gauna integruota programa.

### Savo temos platinimas

Norėdami pasidalyti savo tema, įkelkite ją į viešą git serverį, pavyzdžiui, GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) pasirinkę _Install > Style > Theme_ ir nurodę tą URL.

Pavadinkite saugyklą `omarchy-[themename]-theme`, ir po įdiegimo tema temų pasirinkimo meniu bus teisingai rodoma tiesiog kaip `[themename]`. Tas `[themename]` tampa temos aplanko pavadinimu, todėl jam galioja taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo ženklu.
- Likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums bus paverstos mažosiomis.
- Visa kita, pavyzdžiui, tarpas, kabutė ar neangliškas simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visos įdiegiamos be problemų.

Galite įtraukti savo temą į [papildomų temų puslapį](https://omarchy.org/themes/), atsiųsdami pull request į [omarchy-site saugyklą](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kito asmens temos įdiegimas turėtų keisti tai, kaip atrodo jūsų darbalaukis, o ne tai, ką jis paleidžia. Todėl Omarchy šias dvi temų rūšis traktuoja skirtingai:

- **Tema, kurią patys parašote** `~/.config/omarchy/themes`, gali turėti bet ką, ko tik norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy pritaiko viską.
- **Tema, įdiegta iš kito asmens saugyklos** naudojant `omarchy theme install`, išlaiko viską, kas susiję su spalvomis, ir praranda tuos kelis failus, kurie jūsų kompiuteryje paleistų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet koks `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius paleidžia prisijungus |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią paleidžia jūsų terminalas |
| `vscode.json` | Jis nurodo įdiegiamą VSCode plėtinį |

Visa kita vis dar veikia tiksliai taip, kaip parašė temos autorius: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai ir peržiūros – viskas išsaugoma. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo sugeneruojama iš `colors.toml`. Taigi, jei platinate temą, negrįskite jos tais failais.

Omarchy šias dvi rūšis atskiria pagal tai, ar tema turi savo git saugyklą viduje – būtent ją `omarchy theme install` palieka po klonavimo.
