# Kaip sukurti savo temą

Tema yra aplankas `~/.config/omarchy/themes`. Jos šerdis yra vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkamomis konfigūracijomis kiekvienai programai, kuriai ji taiko temą. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra trys būdai ją sukurti:

- **Su agentu.** Pasirinkite _Vibe Studios > Theme_ agentų skydelyje, atidarykite Theme Studio iš programų paleidyklės arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką arba vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte darbalaukio foną be langų, patys pakeiskite bet kurią spalvą ar darbalaukio foną ir paspauskite _Apply theme_, kai jums patiks.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (žiūrėkite `/usr/share/omarchy/themes`), tada koreguokite, kiek širdis geidžia.
- **Su Aether.** Pridedama Aether programa leidžia kurti naują temą naudojant mielą GUI, kur galite žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką apima colors.toml

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakto ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo pasirinkikliui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesusis režimas

Jei kuriate šviesiojo režimo temą, nustatykite `mode = "light"` savo `colors.toml` viršuje. Tada ji bus automatiškai susieta su šviesiuoju režimu visoms programoms. (Taip pat veikia tuščio failo pavadinimu `light.mode` įmetimas į jūsų temos šaknį.)

### Įkrovos ir prisijungimo ekranai

Ekranas, kuris įkrovos metu prašo disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva ant jos `background` fono, slaptažodžio lauką piešia `foreground` spalva, o `red` naudoja neteisingam slaptažodžiui. Nėra nieko papildomo, ką reikėtų jiems pateikti, o temos `unlock.png` ar `preview-unlock.png` nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia tema būtų.

### Temų suteikimas programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra pirmiau pateiktame sąraše, galite išmokyti Omarchy suteikti jai temą patys, naudodami šabloną. Įmeskite failą į `~/.config/omarchy/themed/`, pavadintą pagal konfigūraciją, kurią jis generuoja, pridėdami `.tpl` plėtinį, ir parašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip vietos rezervavimo ženklus. Kiekvieną kartą, kai perjungiate temas, failas iš naujo sugeneruojamas su tos temos spalvomis.

Tame aplanke yra išsamiai pakomentuotas `alacritty.toml.tpl.sample`, nuo kurio galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat `_strip` ir `_rgb` modifikatoriai programoms, kurios nori savo spalvų be `#` arba kaip dešimtainių RGB. Jūsų šablonai turi pirmenybę prieš savuosius Omarchy šablonus, todėl taip taip pat galite perrašyti, kaip temą gauna integruota programa.

### Savo temos platinimas

Norėdami bendrinti savo temą, įkelkite ją į viešą git serverį, pavyzdžiui, GitHub. Tada žmonės gali ją įdiegti naudodami _Appearance > Theme > Install_ Omarchy meniu (`Super + Space`) su tuo URL.

Pavadinkite saugyklą `omarchy-[themename]-theme`, ir po įdiegimo tema temų pasirinkimo meniu bus teisingai rodoma tik kaip `[themename]`. Tas `[themename]` tampa temos katalogo pavadinimu, todėl jam galioja taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo ženklu.
- Likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`.
- Didžiosios raidės už jus paverčiamos mažosiomis.
- Visa kita, pavyzdžiui, tarpas, kabutė ar neangliškas simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visos įdiegiamos be problemų.

Galite įtraukti savo temą į [papildomų temų puslapį](https://omarchy.org/themes/) nusiųsdami pull request į [omarchy-site saugyklą](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kieno nors temos įdiegimas turėtų keisti tai, kaip jūsų darbalaukis atrodo, bet niekada – ką jis paleidžia. Todėl Omarchy su dviejų rūšių temomis elgiasi skirtingai:

- **Tema, kurią patys parašote** aplanke `~/.config/omarchy/themes`, gali turėti ką tik norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy pritaiko viską.
- **Tema, įdiegta iš kieno nors kito saugyklos** naudojant `omarchy theme install`, išlaiko viską, kas susiję su spalvomis, ir praranda saujelę failų, kurie jūsų kompiuteryje paleistų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet koks `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius paleidžia prisijungiant |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią jūsų terminalas paleidžia |
| `vscode.json` | Jis nurodo įdiegtiną VSCode plėtinį |

Jei tema neturi `theme.toml`, visa kita vis tiek veikia tiksliai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai ir peržiūros – viskas išsaugoma. Tik pašalinti elementai jūsų kompiuteryje iš naujo sugeneruojami iš `colors.toml`. Todėl jei platinate temą, negrįskite jos tais failais. Vietoj to tas pačias išvaizdas įdėkite į `theme.toml`, ir jos veiks visiems, kas ją įsidiegs.

Omarchy šias dvi rūšis atskiria pagal tai, ar tema turi savo git saugyklą viduje – būtent tai `omarchy theme install` palieka po klonavimo.

## Vienas failas visai temai

`theme.toml` gali turėti viską: spalvas, kiek permatomi terminalai, langų išdėstymą, tarpus, kampus, šešėlius ir animacijas, juostą, meniu ir skydelius, pelės žymeklius ir logotipą About skiltyje. Tada šalia jo lieka tik paveikslėliai, o senesni failai ignoruojami. Jame taip pat gali būti šviesioji ir tamsioji temos versijos:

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
