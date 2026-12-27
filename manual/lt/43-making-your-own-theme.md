# Savo temos kūrimas

Tema yra aplankas, esantis `~/.config/omarchy/themes`. Jos šerdis yra vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkančiomis konfigūracijomis kiekvienai programai, kuriai ji suteikia temą. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Ją sukurti galima trimis būdais:

- **Su agentu.** Agentų skydelyje pasirinkite _Vibe Studios > Theme_, iš programų paleidyklės atidarykite Theme Studio arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte darbalaukio foną be langų, patys pakeiskite bet kurią spalvą ar darbalaukio foną ir, kai patiks, paspauskite _Apply theme_.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (ieškokite `/usr/share/omarchy/themes`), tada koreguokite iki malonumo.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant mielą GUI, kurioje galite žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką tematizuoja colors.toml

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakinimo ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo parinkikliui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesusis režimas

Jei kuriate šviesaus režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji automatiškai bus susieta su šviesiuoju režimu visoms programoms. (Tuščio failo, pavadinto `light.mode`, įdėjimas į temos šakninį aplanką taip pat veikia.)

### Paleidimo ir prisijungimo ekranai

Ekranas, kuris paleidžiant prašo disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva jos `background` fone, slaptažodžio lauką rodo `foreground` spalva, o `red` – įvedus neteisingą slaptažodį. Jiems nereikia nieko papildomai pateikti, o temos `unlock.png` ar `preview-unlock.png` nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Paleidimo garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Į temos šakninį aplanką įdėkite maždaug dviejų sekundžių `startup.mp3`, `startup.ogg` arba `startup.wav`; viskas, kas viršija dvi su puse sekundės, nukerpama. Paleidimo garsai išjungti, kol jų neįjungsite skiltyje _Appearance > Sounds > Startup_, kurioje taip pat paleidžiamas dabartinės temos garsas, kad galėtumėte jį išgirsti. Norėdami išgirsti dar kartą, paleiskite `omarchy theme startup sound play`.

### Temų suteikimas programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy suteikti jai temą naudodami šabloną. Įdėkite failą į `~/.config/omarchy/themed/`, pavadintą pagal jo generuojamą konfigūraciją pridedant `.tpl` plėtinį, ir rašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, nuo `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip vietos ženklius. Kiekvieną kartą, kai perjungiate temas, failas iš naujo generuojamas su tos temos spalvomis.

Tame aplanke yra išsamiai pakomentuotas `alacritty.toml.tpl.sample`, kurį galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat `_strip` ir `_rgb` modifikatoriai, skirti programoms, kurioms spalvų reikia be `#` arba kaip dešimtainių RGB reikšmių. Jūsų šablonai turi pirmenybę prieš Omarchy šablonus, todėl taip pat galite tai naudoti, norėdami perrašyti, kaip suteikiama tema įtaisytajai programai.

### Savo temos platinimas

Norėdami bendrinti savo temą, įkelkite ją į viešą git serverį, pvz., GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) naudodami _Appearance > Theme > Install_ ir tą URL.

Pavadinkite repozitoriją `omarchy-[themename]-theme`, ir tema po įdiegimo temų pasirinkimo meniu teisingai rodoma tik kaip `[themename]`. Tas `[themename]` tampa temos katalogo pavadinimu, todėl jam galioja taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo brūkšniu.
- Likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`.
- Didžiosios raidės paverčiamos mažosiomis už jus.
- Visa kita, pvz., tarpas, kabutė ar ne angliškas simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visi įdiegiami be problemų.

Galite įtraukti savo temą į [papildomų temų puslapį](https://omarchy.org/themes/), pateikdami pull request [omarchy-site repozitorijai](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kieno nors temos įdiegimas turėtų keisti tai, kaip atrodo jūsų darbalaukis, o ne tai, ką jis paleidžia. Todėl Omarchy šias dvi temų rūšis traktuoja skirtingai:

- **Tema, kurią parašote patys** aplanke `~/.config/omarchy/themes`, gali turėti ką tik norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy pritaiko viską.
- **Tema, įdiegta iš kieno nors kito repozitorijos** naudojant `omarchy theme install`, išsaugo viską, kas susiję su spalvomis, ir praranda saujelę failų, kurie jūsų kompiuteryje paleistų kodą.

Kas iš įdiegtos temos pašalinama ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet kuris `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius paleidžia prisijungimo metu |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią paleidžia jūsų terminalas |
| `vscode.json` | Jis nurodo įdiegtiną VSCode plėtinį |

Nebent tema turi `theme.toml`, visa kita vis tiek veikia tiksliai taip, kaip parašė temos autorius: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai ir peržiūros – viskas išsaugoma. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo generuojama iš `colors.toml`. Taigi, jei platinate temą, nekurkite jos remdamiesi tais failais. Vietoj to tas pačias išvaizdas įdėkite į `theme.toml`, ir jos veiks visiems, kurie ją įdiegs.

Omarchy atskiria šias dvi rūšis pagal tai, ar tema turi savo git repozitoriją viduje – tai yra tai, ką `omarchy theme install` palieka klonuodamas.

## Vienas failas visai temai

`theme.toml` gali turėti viską: spalvas, tai, kiek permatomi terminalai, langų išdėstymą, tarpus, kampus, šešėlius ir animacijas, juostą, meniu ir skydelius, pelės žymeklius ir logotipą skiltyje About. Tada šalia jo lieka tik paveikslėliai, o senesni failai ignoruojami. Jame taip pat gali būti šviesi ir tamsi temos versijos:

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
