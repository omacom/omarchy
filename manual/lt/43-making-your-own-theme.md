# Savo temos kūrimas

Tema – tai aplankas, esantis `~/.config/omarchy/themes`. Jos šerdis yra vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkančiomis konfigūracijomis kiekvienai programai, kuriai ji pritaiko temas. Kol jūsų tema yra tame aplanke, ji rodoma temų pasirinkimo meniu.

Ją sukurti galite trimis būdais:

- **Su agentu.** Agentų skydelyje pasirinkite _Sukurk ką nors šaunaus > Tema_, iš programų paleidyklės atidarykite Theme Studio arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte foną be langų, patys pakeiskite bet kurią spalvą ar foną ir paspauskite _Taikyti temą_, kai jums patiks.
- **Rankomis.** Nukopijuokite vieną iš esamų temų kaip pagrindą (žr. `/usr/share/omarchy/themes`), tada koreguokite iki soties.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant mielą GUI, skirtą žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką temina `colors.toml`

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti:

- Visa Omarchy aplinka (viršutinė juosta, meniu, pranešimai, OSD ir užrakinimo ekranas) ir Hyprland
- Terminalas (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitos Chromium naršyklės
- Neovim, Helix, VSCode ir Obsidian
- Qt programos, programų piktogramos, įvesties metodas ir ekrano bendrinimo pasirinkimo langas
- Klaviatūros apšvietimas
- Keletas AI įrankių (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesusis režimas

Jei kuriate šviesaus režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji bus automatiškai suderinta su šviesiuoju režimu visose programose. (Taip pat veikia tuščio failo, pavadinto `light.mode`, įdėjimas į temos šakninį aplanką.)

### Paleidimo ir prisijungimo ekranai

Ekranas, kuriame paleidžiant prašoma disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva jos `background` fone, o slaptažodžio lauką – `foreground` spalva ir `red` spalva neteisingam slaptažodžiui. Jiems nereikia nieko papildomai pridėti, o temos `unlock.png` ar `preview-unlock.png` nenaudojami. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Programų, kurių Omarchy neapima, teminimas

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy jai pritaikyti temą naudodami šabloną. Įdėkite failą į `~/.config/omarchy/themed/`, pavadintą pagal jo generuojamą konfigūraciją su plėtiniu `.tpl`, ir parašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` bei likusią paletę kaip vietaženklius. Kaskart, kai perjungiate temas, failas iš naujo sugeneruojamas su tos temos spalvomis.

Tame aplanke yra išsamiai komentuotas `alacritty.toml.tpl.sample`, kurį galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat `_strip` ir `_rgb` modifikatoriai, skirti programoms, kurios nori spalvų be `#` arba kaip dešimtainių RGB reikšmių. Jūsų šablonai turi pirmenybę prieš Omarchy šablonus, todėl taip pat galite tai naudoti norėdami pakeisti, kaip integruota programa gauna temą.

### Temos platinimas

Norėdami bendrinti savo temą, įkelkite ją į viešą git serverį, pvz., GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) naudodami _Įdiegti > Stilius > Tema_ ir tą URL.

Pavadinkite repozitoriją `omarchy-[themename]-theme`, ir po įdiegimo tema temų pasirinkimo meniu bus rodoma teisingai tik kaip `[themename]`. Tas `[themename]` tampa temos aplanko pavadinimu, todėl jam taikomos taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo brūkšniu.
- Likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums bus paverstos mažosiomis.
- Visa kita, pvz., tarpas, kabutė ar neangliškas simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` įsidiegia be problemų.

Galite pridėti savo temą į [papildomų temų puslapį](https://omarchy.org/themes/) išsiųsdami pull request į [omarchy-site repozitoriją](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kito asmens temos įdiegimas turėtų pakeisti tai, kaip jūsų darbalaukis atrodo, bet niekada tai, ką jis vykdo. Todėl Omarchy su dviejų rūšių temomis elgiasi skirtingai:

- **Tema, kurią patys parašote** aplanke `~/.config/omarchy/themes`, gali turėti ką tik norite. Tai jūsų kompiuteris ir jūsų failas, o Omarchy pritaiko viską.
- **Tema, įdiegta iš kito asmens repozitorijos** naudojant `omarchy theme install`, išsaugo viską, kas susiję su spalvomis, ir praranda saujelę failų, kurie vykdytų kodą jūsų kompiuteryje.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet koks `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius vykdo prisijungiant |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią jūsų terminalas paleidžia |
| `vscode.json` | Jis nurodo VSCode plėtinį, kurį reikia įdiegti |

Visa kita veikia lygiai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai ir peržiūros – viskas išsaugoma. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo sugeneruojama iš `colors.toml`. Taigi, jei platinate temą, nekurkite jos remdamiesi tais failais.

Omarchy atskiria šias dvi rūšis pagal tai, ar tema turi savo git repozitoriją viduje, o būtent tai `omarchy theme install` palieka po klonavimo.
