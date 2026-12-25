# Savo temos kūrimas

Tema yra aplankas, esantis `~/.config/omarchy/themes`. Jos esmė – vienas spalvų failas `colors.toml`, iš kurio Omarchy sukuria atitinkamas konfigūracijas kiekvienai programai, kuriai taiko temas. Kol jūsų tema yra tame aplanke, ji rodoma temų pasirinkimo meniu.

Yra trys būdai jai sukurti:

- **Su agentu.** Agentų skydelyje pasirinkite _Sukurkite ką nors šaunaus > Tema_, iš programų paleidyklės atidarykite Theme Studio arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte darbalaukio foną be langų, patys pakeiskite bet kurią spalvą ar darbalaukio foną ir paspauskite _Taikyti temą_, kai jums patiks.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (jų ieškokite `/usr/share/omarchy/themes`), tada koreguokite, kiek širdis geidžia.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant mielą GUI, kurioje galite žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką temina colors.toml

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms kurti:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakinimo ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo parinkikliui
- Klaviatūros foniniam apšvietimui
- Keliems dirbtinio intelekto įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesusis režimas

Jei kuriate šviesiojo režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji bus automatiškai susieta su šviesiuoju režimu visose programose. (Taip pat veikia ir tuščio failo pavadinimu `light.mode` įmetimas į jūsų temos šakninį aplanką.)

### Paleidimo ir prisijungimo ekranai

Ekrane, kuriame paleidžiant prašoma disko slaptažodžio, ir prisijungimo ekrane Omarchy logotipas piešiamas jūsų temos `accent` spalva jos `background` fone, slaptažodžio laukas – jos `foreground` spalva, o `red` naudojama neteisingam slaptažodžiui. Jiems nereikia nieko papildomai pateikti, o temos `unlock.png` ar `preview-unlock.png` nėra naudojami. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Temų taikymas programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy jai taikyti temą naudodami šabloną. Įmeskite failą į `~/.config/omarchy/themed/`, pavadintą pagal jo generuojamą konfigūraciją su plėtiniu `.tpl`, ir rašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip vietos ženklius. Kiekvieną kartą, kai perjungiate temas, failas iš naujo sugeneruojamas su tos temos spalvomis.

Tame aplanke yra išsamiai komentuotas `alacritty.toml.tpl.sample`, iš kurio galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat `_strip` ir `_rgb` modifikatoriai, skirti programoms, kurios nori spalvų be `#` arba dešimtainiu RGB formatu. Jūsų šablonai turi pirmenybę prieš Omarchy šablonus, todėl taip taip pat galite perrašyti, kaip tema taikoma įtaisytajai programai.

### Savo temos platinimas

Norėdami pasidalyti savo tema, įdėkite ją į viešą git serverį, pavyzdžiui, GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) pasirinkę _Išvaizda > Tema > Įdiegti_ ir nurodę tą URL.

Pavadinkite saugyklą `omarchy-[themename]-theme`, ir tema po įdiegimo temų pasirinkimo meniu teisingai bus rodoma tiesiog kaip `[themename]`. Tas `[themename]` tampa temos katalogo pavadinimu, todėl jam galioja taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo brūkšniu.
- Likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums automatiškai pakeičiamos į mažąsias.
- Visa kita, pavyzdžiui, tarpas, kabutė ar ne anglų kalbos simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visi įdiegiami be problemų.

Galite pasiekti, kad jūsų tema būtų įtraukta į [papildomų temų puslapį](https://omarchy.org/themes/), pateikdami pull request'ą į [omarchy-site saugyklą](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kieno nors kito temos įdiegimas turėtų keisti tai, kaip jūsų darbalaukis atrodo, bet niekada – tai, ką jis vykdo. Todėl Omarchy šias dvi temų rūšis vertina skirtingai:

- **Tema, kurią patys parašote** aplanke `~/.config/omarchy/themes`, gali turėti bet ką. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy taiko viską.
- **Tema, įdiegta iš kieno nors kito saugyklos** naudojant `omarchy theme install`, išlaiko viską, kas susiję su spalvomis, ir praranda tą saujelę failų, kurie jūsų kompiuteryje vykdytų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet koks `.lua` failas | Temos `hyprland.lua` yra Lua, kurią jūsų kompozitorius vykdo prisijungus |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracijoje nurodoma programa, kurią jūsų terminalas paleidžia |
| `vscode.json` | Jame nurodomas diegiamas VSCode plėtinys |

Visa kita vis tiek veikia tiksliai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai ir peržiūros – viskas išsaugoma. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo sugeneruojama iš `colors.toml`. Tad jei platinate temą, negrįskite jos tais failais.

Omarchy atskiria šias dvi rūšis pagal tai, ar tema turi savo git saugyklą viduje, kurią palieka `omarchy theme install`, kai klonuoja.
