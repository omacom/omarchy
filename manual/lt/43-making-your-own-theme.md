# Savo temos kūrimas

Tema – tai aplankas, esantis `~/.config/omarchy/themes`. Jos šerdis – vienas spalvų failas `colors.toml`, kurį Omarchy paverčia suderintomis konfigūracijomis kiekvienai programai, kuriai ji kuria temas. Kol jūsų tema yra šiame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra trys būdai ją sukurti:

- **Su agentu.** Agentų skydelyje pasirinkite _Vibe Studios > Theme_, programų paleidyklėje atidarykite Theme Studio arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas prie jos dirba. Spustelėkite darbalaukį, kad pamatytumėte meniu ir skydelius, ir dar kartą, kad pamatytumėte tik foną, patys pakeiskite bet kurią spalvą ar foną ir paspauskite _Apply theme_, kai jums patiks. Pažymėkite _A full theme_, kad gautumėte temą su viskuo, ką tema gali turėti: šviesia ir tamsia, langų kampais, tarpais ir rėmeliais, animacijomis, permatomais terminalais, meniu, žymekliais ir logotipais. _In this theme_ rodo, ką tema turi, ir prideda tai, ko jai trūksta, todėl paprasta tema vėliau gali išaugti.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (ieškokite `/usr/share/omarchy/themes`), tada koreguokite iki pasitenkinimo.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant malonią grafinę sąsają, skirtą žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką gali pakeisti `colors.toml`

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti:

- Visam Omarchy apvalkalui (viršutinei juostai, meniu, pranešimams, OSD ir užrakto ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo parinkikliui
- Klaviatūros foniniam apšvietimui
- Keliems dirbtinio intelekto įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesusis režimas

Jei kuriate šviesiojo režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji automatiškai bus susieta su šviesiuoju režimu visose programose. (Temos šakniniame aplanke palikus tuščią failą pavadinimu `light.mode`, irgi veikia.)

### Įkrovos ir prisijungimo ekranai

Ekranas, kuris paleidžiant prašo disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva ant jos `background`, o slaptažodžio lauką – `foreground` spalva ir `red` spalva neteisingam slaptažodžiui. Jiems nieko papildomo pateikti nereikia, bet tema gali: `splash/unlock.png` užima logotipo vietą, o `splash/shutdown.png` – išjungimo ekrano piktogramos vietą. Maži vaizdai iki 320 by 200 pikselių traktuojami kaip pikselių piešiniai ir didinami sveikais žingsniais; didesni vaizdai sklandžiai atvaizduojami visa raiška (iki 1920 by 1200 atrakinimui ir 960 by 540 išjungimui). Kad vaizdas judėtų, šalia jo pridėkite kitus kadrus kaip `unlock-2.png`, `unlock-3.png` ir taip toliau (arba `shutdown-2.png`), iki 16 tokio pat dydžio kadrų: atrakinimo paveikslėlis rodomas, kol diskas atrakinamas, o išjungimo paveikslėlis – iki kompiuteris išsijungs. `unlock.png` arba `preview-unlock.png` šalia `colors.toml` nenaudojami. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Paleidimo garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Į temos šakninį aplanką įdėkite maždaug dviejų sekundžių trukmės `startup.mp3`, `startup.ogg` arba `startup.wav`; viskas, kas viršija dvi su puse sekundės, nukerpama. Paleidimo garsai išjungti, kol jų neįjungsite skiltyje _Appearance > Sounds > Startup_, kur taip pat grojamas dabartinės temos garsas, kad galėtumėte jį išgirsti. Kad išgirstumėte jį dar kartą, paleiskite `omarchy theme startup sound play`.

### Piktogramos, žymekliai, ekrano užsklanda ir šriftai

Tema gali peržengti spalvas ir atsinešti savus kiekvieną iš jų. Jie rodomi, kol jūsų tema įjungta, o tai, ką žmonės buvo pasirinkę patys, sugrįžta su kita tema:

- `icons/` saugo programų piktogramas, išdėstytas kaip [piktogramų rinkinys](39-themes.md).
- `cursors/` saugo pelės žymeklius, išdėstytus kaip žymeklių rinkinys.
- `screensaver/` saugo `screensaver.mp4`, kuris kartojasi, arba `screensaver.frag` šešėliavimo programą, kurią piešia vaizdo plokštė.
- `fonts/` saugo šriftus juostai, meniu ir pranešimams. `family` – šrifto pavadinimas, ir `file` – jo failas aplanke, parenka vieną: skiltyje `[font]` faile `shell.toml`, jei tema turi `colors.toml`, arba skiltyje `[shell.font]`, jei ji turi `theme.toml`, kuriame telpa visa tema ir kuris pakeičia `colors.toml`. Terminalas išlaiko žmonių pasirinktą šriftą, nebent `theme.toml` skiltyje `[terminal]` turi `font`.

### Temų taikymas programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy jai pritaikyti temą naudodami šabloną. Įdėkite failą į `~/.config/omarchy/themed/`, pavadintą pagal jo generuojamą konfigūraciją, pridėdami plėtinį `.tpl`, ir užrašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip vietos rezervavimo ženklus. Kiekvieną kartą, kai perjungiate temas, failas iš naujo sugeneruojamas su tos temos spalvomis.

Šiame aplanke yra išsamiai pakomentuotas `alacritty.toml.tpl.sample`, kurį galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat `_strip` ir `_rgb` modifikatoriai programoms, kurios nori spalvų be `#` arba dešimtaine RGB forma. Jūsų šablonai turi pirmenybę prieš Omarchy šablonus, todėl taip taip pat galite pakeisti, kaip pritaikoma tema integruotai programai.

### Temos platinimas

Kad pasidalintumėte savo tema, įkelkite ją į viešą git serverį, pavyzdžiui, GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) pasirinkę _Appearance > Theme > Install_ ir nurodę tą URL.

Pavadinkite saugyklą `omarchy-[themename]-theme`, ir po įdiegimo tema temų pasirinkimo meniu bus teisingai rodoma tiesiog kaip `[themename]`. Tas `[themename]` tampa temos katalogo pavadinimu, todėl jam galioja taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba apatiniu brūkšniu.
- Likusioje dalyje gali būti raidžių, skaitmenų, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums automatiškai paverčiamos mažosiomis.
- Visa kita, pavyzdžiui, tarpas, kabutė ar ne angliškas simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visos įdiegiamos be problemų.

Galite įtraukti savo temą į [papildomų temų puslapį](https://omarchy.org/themes/), atsiųsdami pull request į [omarchy-site saugyklą](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kito žmogaus temos įdiegimas turėtų keisti, kaip atrodo jūsų darbalaukis, o niekada – ką jis paleidžia. Todėl Omarchy šiuos du temų tipus vertina skirtingai:

- **Tema, kurią parašote patys** aplanke `~/.config/omarchy/themes`, gali turėti ką tik norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy pritaiko viską.
- **Tema, įdiegta iš kito žmogaus saugyklos** naudojant `omarchy theme install`, išlaiko viską, kas susiję su spalvomis, ir praranda keletą failų, kurie jūsų kompiuteryje paleistų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet koks `.lua` failas | Temos `hyprland.lua` yra Lua, kurią jūsų kompozitorius paleidžia prisijungus |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią jūsų terminalas paleidžia |
| `vscode.json` | Jis nurodo VSCode plėtinį, kurį reikia įdiegti |

Nebent tema turi `theme.toml`, visa kita vis tiek veikia tiksliai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai, peržiūros ir visos piktogramos, žymekliai, ekrano užsklanda ir šriftai išlieka. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo sugeneruojama iš `colors.toml`. Taigi, jei platinate temą, nekurkite jos remdamiesi tais failais. Vietoj to tą pačią išvaizdą įdėkite į `theme.toml`, ir ji veiks visiems, kas ją įdiegs.

Omarchy šiuos du tipus atskiria pagal tai, ar tema viduje turi savo git saugyklą – būtent tai `omarchy theme install` palieka, kai klonuoja.

## Vienas failas visai temai

`theme.toml` gali talpinti viską: spalvas, terminalų permatomumą, langų išdėstymą, tarpus, kampus, šešėlius, animacijas, pavadinimo juostas ir paveikslų rėmelius, juostą, meniu ir skydelius, pelės žymeklius ir logotipą skiltyje About. Jis taip pat gali išdėstyti juostą, doką ir piktogramas darbalaukyje, o jūsų sugrįžta, kai perjungiate į kitą temą. Tada šalia jo lieka tik paveikslėliai, o senesni failai ignoruojami. Jame gali būti ir šviesi, ir tamsi temos versijos:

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
