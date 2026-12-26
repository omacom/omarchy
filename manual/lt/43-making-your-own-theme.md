# Savo temos kūrimas

Tema yra aplankas, esantis `~/.config/omarchy/themes`. Jos šerdis yra vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkančiomis konfigūracijomis kiekvienai programai, kuriai ji taiko temą. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra trys būdai ją sukurti:

- **Su agentu.** Agentų skydelyje pasirinkite _Vibe Studios > Tema_, programų paleidyklėje atidarykite Theme Studio arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką arba vietą. Theme Studio atvaizduoja temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte darbalaukio foną be langų, patys pakeiskite bet kurią spalvą ar foną ir paspauskite _Taikyti temą_, kai jums patiks.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (ieškokite `/usr/share/omarchy/themes`), tada tobulinkite, kiek širdis geidžia.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant mielą GUI, skirtą žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką apipavidalina `colors.toml`

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakto ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo parinkikliui
- Klaviatūros apšvietimui
- Kelioms dirbtinio intelekto priemonėms (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesusis režimas

Jei kuriate šviesiojo režimo temą, savo `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji bus automatiškai susieta su šviesiuoju režimu visoms programoms. (Taip pat veikia į savo temos šaknį įmestas tuščias failas pavadinimu `light.mode`.)

### Paleidimo ir prisijungimo ekranai

Ekranas, kuris paleidžiant prašo disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva jos `background` fone, slaptažodžio lauką atvaizduodami jos `foreground` spalva, o `red` spalvą naudodami neteisingam slaptažodžiui. Jiems nereikia nieko papildomai pateikti, o temos `unlock.png` ar `preview-unlock.png` nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia tema būtų.

### Temų taikymas programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra pirmiau pateiktame sąraše, galite patys išmokyti Omarchy taikyti jai temą naudodami šabloną. Įmeskite failą į `~/.config/omarchy/themed/`, pavadintą pagal jo generuojamą konfigūraciją su papildomu `.tpl` plėtiniu, ir rašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip vietos ženklus. Kiekvieną kartą, kai perjungiate temas, failas iš naujo generuojamas su tos temos spalvomis.

Tame aplanke yra išsamiai pakomentuotas `alacritty.toml.tpl.sample`, nuo kurio galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat `_strip` ir `_rgb` modifikatoriai programoms, kurios nori savo spalvų be `#` arba kaip dešimtainio RGB. Jūsų šablonai turi pirmenybę prieš Omarchy šablonus, todėl taip taip pat galite perrašyti, kaip apipavidalinama integruota programa.

### Savo temos platinimas

Norėdami bendrinti savo temą, įkelkite ją į viešą git serverį, pvz., GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) pasirinkę _Išvaizda > Tema > Įdiegti_ ir nurodę tą URL.

Pavadinkite repozitoriją `omarchy-[themename]-theme`, ir po įdiegimo tema temų pasirinkimo meniu bus teisingai rodoma tiesiog kaip `[themename]`. Tas `[themename]` tampa temos katalogo pavadinimu, todėl jam galioja taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo brūkšniu.
- Likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums bus pakeistos mažosiomis.
- Visa kita, pvz., tarpas, kabutė ar ne angliškas simbolis, įdiegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visos įdiegiamos be problemų.

Galite įtraukti savo temą į [papildomų temų puslapį](https://omarchy.org/themes/) atsiųsdami pull request į [omarchy-site repozitoriją](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kieno nors temos įdiegimas turėtų keisti tai, kaip atrodo jūsų darbalaukis, o niekada tai, ką jis vykdo. Todėl Omarchy su abiejų rūšių temomis elgiasi skirtingai:

- **Tema, kurią parašote patys** aplanke `~/.config/omarchy/themes`, gali turėti bet ką, ko norite. Tai jūsų kompiuteris ir jūsų failas, o Omarchy taiko viską.
- **Tema, įdiegta iš kieno nors kito repozitorijos** naudojant `omarchy theme install`, išsaugo viską, kas susiję su spalvomis, ir praranda saujelę failų, kurie vykdytų kodą jūsų kompiuteryje.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet koks `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius vykdo prisijungus |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią jūsų terminalas paleidžia |
| `vscode.json` | Jis nurodo įdiegtiną VSCode plėtinį |

Visa kita veikia lygiai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai ir peržiūros išsaugomi. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo generuojama iš `colors.toml`. Taigi jei platinate temą, negrįskite jos tais failais.

Omarchy abi rūšis atskiria pagal tai, ar tema turi savo git repozitoriją viduje, o būtent tai `omarchy theme install` palieka po klonavimo.
