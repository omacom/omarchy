# Savo temos kūrimas

Tema yra aplankas, esantis `~/.config/omarchy/themes`. Jos širdis yra vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkančiomis konfigūracijomis kiekvienai programai, kuriai kuria temas. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Ją sukurti galima trimis būdais:

- **Su agentu.** Agentų skydelyje pasirinkite _Vibe Studios > Theme_, programų paleidyklėje atidarykite Theme Studio arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas ją kuria. Spustelėkite darbalaukį, kad pamatytumėte meniu ir skydelius, ir dar kartą, kad matytumėte tik ekrano foną, patys pakeiskite bet kurią spalvą ar ekrano foną ir, kai patiks, paspauskite _Apply theme_. Pažymėkite _A full theme_, kad gautumėte temą su viskuo, ką tema gali turėti: šviesų ir tamsų variantus, langų kampus, tarpus ir rėmelius, animacijas, permatomus terminalus, meniu, žymeklius ir logotipus. _In this theme_ parodo, ką tema turi, ir prideda tai, ko jai trūksta, todėl paprasta tema vėliau gali išaugti.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (ieškokite `/usr/share/omarchy/themes`), tada koreguokite iki malonumo.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant mielą GUI, skirtą žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką apima colors.toml

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti šioms dalims:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakinimo ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo pasirinkimo langui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesusis režimas

Jei kuriate šviesiojo režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji automatiškai bus susieta su šviesiuoju režimu visose programose. (Veikia ir tai, jei savo temos šakniniame aplanke įdėsite tuščią failą pavadinimu `light.mode`.)

### Paleidimo ir prisijungimo ekranai

Ekrane, kuris paleidžiant prašo disko slaptažodžio, ir prisijungimo ekrane Omarchy logotipas piešiamas jūsų temos `accent` spalva ant jos `background`, slaptažodžio laukas rodomas `foreground` spalva, o `red` spalva naudojama neteisingam slaptažodžiui. Jiems nieko papildomai pateikti nereikia, o temos `unlock.png` ar `preview-unlock.png` nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Paleidimo garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Į savo temos šakninį aplanką įdėkite maždaug dviejų sekundžių trukmės `startup.mp3`, `startup.ogg` arba `startup.wav`; viskas, kas viršija dvi su puse sekundės, nukerpama. Paleidimo garsai išjungti, kol jų neįjungsite skiltyje _Appearance > Sounds > Startup_, kurioje taip pat paleidžiamas dabartinės temos garsas, kad galėtumėte jį išgirsti. Norėdami išgirsti jį dar kartą, paleiskite `omarchy theme startup sound play`.

### Programų, kurių Omarchy neapima, temos

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy kurti jai temą naudodami šabloną. Įdėkite failą į `~/.config/omarchy/themed/`, pavadinkite jį pagal konfigūraciją, kurią jis generuoja, pridėdami plėtinį `.tpl`, ir rašykite konfigūraciją su vietos žymekliais `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusia palete. Kiekvieną kartą, kai perjungiate temas, failas sugeneruojamas iš naujo su tos temos spalvomis.

Tame aplanke yra išsamiai komentuotas `alacritty.toml.tpl.sample`, nuo kurio galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat modifikatoriai `_strip` ir `_rgb`, skirti programoms, kurioms spalvų reikia be `#` arba dešimtainiu RGB formatu. Jūsų šablonai turi pirmenybę prieš paties Omarchy šablonus, todėl tai taip pat galite naudoti norėdami pakeisti, kaip kuriamos temos integruotai programai.

### Savo temos platinimas

Norėdami bendrinti savo temą, įdėkite ją į viešą git serverį, pavyzdžiui, GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) pasirinkę _Appearance > Theme > Install_ ir nurodę tą URL.

Saugyklą pavadinkite `omarchy-[themename]-theme` ir po įdiegimo tema temų pasirinkimo meniu bus teisingai rodoma tik kaip `[themename]`. Tas `[themename]` tampa temos aplanko pavadinimu, todėl jam taikomos taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo brūkšniu.
- Likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`.
- Didžiosios raidės už jus paverčiamos mažosiomis.
- Visa kita, pavyzdžiui, tarpas, kabutė ar ne angliškas simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visos įdiegiamos be problemų.

Savo temą galite įtraukti į [papildomų temų puslapį](https://omarchy.org/themes/) pateikdami pull request [omarchy-site saugyklai](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Įdiegus kito asmens temą turėtų pasikeisti tai, kaip jūsų darbalaukis atrodo, bet niekada tai, ką jis vykdo. Todėl Omarchy šias dvi temų rūšis traktuoja skirtingai:

- **Temoje, kurią patys parašote** `~/.config/omarchy/themes`, gali būti viskas, ko norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy pritaiko viską.
- **Temoje, įdiegtoje iš kito asmens saugyklos** naudojant `omarchy theme install`, išlieka viskas, kas susiję su spalvomis, ir prarandama saujelė failų, kurie jūsų kompiuteryje vykdytų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet kuris `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius paleidžia prisijungus |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracijoje nurodoma programa, kurią jūsų terminalas paleidžia |
| `vscode.json` | Jame nurodomas VSCode plėtinys, kurį reikia įdiegti |

Jei tema neturi `theme.toml`, visa kita vis tiek veikia tiksliai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai ir peržiūros išsaugomi. Tik tai, kas buvo pašalinta, jūsų kompiuteryje sugeneruojama iš naujo iš `colors.toml`. Taigi, jei platinate temą, nekurkite jos remdamiesi tais failais. Vietoj to tas pačias išvaizdas įdėkite į `theme.toml` ir jos veiks visiems, kurie ją įdiegs.

Omarchy šias dvi rūšis skiria pagal tai, ar tema turi savo git saugyklą viduje – būtent tai `omarchy theme install` palieka po klonavimo.

## Vienas failas visai temai

`theme.toml` gali apimti viską: spalvas, terminalų permatomumo lygį, langų išdėstymą, tarpus, kampus, šešėlius ir animacijas, juostą, meniu ir skydelius, pelės žymeklius bei logotipą skiltyje About. Tada šalia jo lieka tik paveikslėliai, o senesni failai ignoruojami. Jame taip pat gali būti šviesi ir tamsi temos versijos:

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

Perjunkite tarp jų naudodami `omarchy theme mode light` ir `omarchy theme mode dark`. [Visų nustatymų sąrašas pateiktas čia](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
