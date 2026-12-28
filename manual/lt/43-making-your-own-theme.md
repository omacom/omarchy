# Savo temos kūrimas

Tema yra aplankas, esantis `~/.config/omarchy/themes`. Jos šerdis yra vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkamomis konfigūracijomis kiekvienai programai, kuriai ji kuria temas. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra trys būdai ją sukurti:

- **Su agentu.** Pasirinkite _Vibe Studios > Theme_ agentų skydelyje, atidarykite Theme Studio iš programų paleidyklės arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte meniu ir skydelius, ir dar kartą, kad matytumėte tik ekrano foną, patys pakeiskite bet kurią spalvą ar ekrano foną ir paspauskite _Apply theme_, kai jums patiks. Pažymėkite _A full theme_, kad gautumėte temą su viskuo, ką tema gali turėti: šviesiąja ir tamsiąja versijomis, langų kampais, tarpais ir kraštinėmis, animacijomis, permatomais terminalais, meniu, žymekliais ir logotipais. _In this theme_ parodo, ką tema turi, ir prideda tai, ko jai trūksta, todėl paprasta tema vėliau gali išaugti.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (pažiūrėkite `/usr/share/omarchy/themes`), paskui koreguokite, kiek norisi.
- **Su Aether.** Įtraukta Aether programa leidžia sukurti naują temą naudojant mielą GUI, žaisti su spalvomis ir ieškoti ekrano fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką apima colors.toml

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakto ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo pasirinkimo langui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesusis režimas

Jei kuriate šviesiojo režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji automatiškai bus susieta su šviesiuoju režimu visoms programoms. (Taip pat veikia tuščio failo, pavadinto `light.mode`, įmetimas į jūsų temos šakninį aplanką.)

### Įkrovos ir prisijungimo ekranai

Ekranas, kuris paleidžiant prašo disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva jos `background` fone, o slaptažodžio lauką — jos `foreground` spalva ir `red` spalva neteisingam slaptažodžiui. Jiems nereikia nieko papildomai pateikti, bet tema gali: `splash/unlock.png` užima logotipo vietą, o `splash/shutdown.png` — išjungimo ekrano piktogramos vietą. Pieškite juos kaip pikselių grafiką, ne didesnę kaip 320 by 200 pikselių ir 16 spalvų. Didesni sumažinami iki tokio dydžio. Šalia `colors.toml` esantis `unlock.png` arba `preview-unlock.png` nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia tema būtų.

### Pradžios garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Į savo temos šakninį aplanką įdėkite maždaug dviejų sekundžių `startup.mp3`, `startup.ogg` arba `startup.wav`; viskas, kas viršija dvi su puse sekundės, nutraukiama. Pradžios garsai išjungti, kol jų neįjungsite skiltyje _Appearance > Sounds > Startup_, kurioje taip pat grojamas dabartinės temos garsas, kad galėtumėte jį išgirsti. Kad išgirstumėte jį dar kartą, paleiskite `omarchy theme startup sound play`.

### Piktogramos, žymekliai, ekrano užsklanda ir šriftai

Tema gali neapsiriboti spalvomis ir atsinešti savus kiekvieną iš jų. Jie rodomi, kol jūsų tema įjungta, o tai, ką žmonės buvo pasirinkę patys, sugrįžta su kita tema:

- `icons/` saugo programų piktogramas, išdėstytas kaip [piktogramų rinkinys](39-themes.md).
- `cursors/` saugo pelės žymeklius, išdėstytus kaip žymeklių rinkinys.
- `screensaver/` saugo `screensaver.mp4`, kuris kartojamas, arba `screensaver.frag` šešėliuoklį, kurį piešia vaizdo plokštė.
- `fonts/` saugo juostos, meniu ir pranešimų šriftus. `family` — šrifto pavadinimas — ir `file` — jo failas aplanke — parenka vieną: skiltyje `[font]` faile `shell.toml`, jei tema turi `colors.toml`, arba skiltyje `[shell.font]`, jei tema turi `theme.toml`, kuriame yra visa tema ir kuris užima `colors.toml` vietą. Terminalas išlaiko žmonių pasirinktą šriftą, nebent `theme.toml` skiltyje `[terminal]` yra `font`.

### Programų, kurių Omarchy neapima, temos

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy kurti jai temą naudodami šabloną. Įmeskite failą į `~/.config/omarchy/themed/`, pavadintą pagal konfigūraciją, kurią jis generuoja, pridėdami plėtinį `.tpl`, ir rašykite konfigūraciją su `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusia palete kaip vietženklius. Kiekvieną kartą, kai perjungiate temas, failas iš naujo generuojamas su tos temos spalvomis.

Tame aplanke yra išsamiai pakomentuotas `alacritty.toml.tpl.sample`, nuo kurio galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat modifikatoriai `_strip` ir `_rgb`, skirti programoms, kurios nori spalvų be `#` arba dešimtainiu RGB formatu. Jūsų šablonai turi pirmenybę prieš pačios Omarchy šablonus, todėl taip taip pat galite perrašyti, kaip kuriama integruotos programos tema.

### Temos platinimas

Kad pasidalytumėte savo tema, įkelkite ją į viešą git serverį, pavyzdžiui, GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) pasirinkę _Appearance > Theme > Install_ ir nurodę tą URL.

Saugyklą pavadinkite `omarchy-[themename]-theme`, ir po įdiegimo tema temų pasirinkimo meniu bus teisingai rodoma tik kaip `[themename]`. Tas `[themename]` tampa temos aplanko pavadinimu, todėl jam taikomos taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo ženklu.
- Likusioje dalyje gali būti raidžių, skaitmenų, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums automatiškai paverčiamos mažosiomis.
- Visa kita, pavyzdžiui, tarpas, kabutė ar ne angliškas simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` įsidiegia be problemų.

Savo temą į [papildomų temų puslapį](https://omarchy.org/themes/) galite įtraukti pateikdami pull request [omarchy-site saugyklai](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kieno nors temos diegimas turėtų keisti tai, kaip atrodo jūsų darbalaukis, bet niekada tai, ką jis paleidžia. Todėl Omarchy su abiejų rūšių temomis elgiasi skirtingai:

- **Tema, kurią parašote patys** aplanke `~/.config/omarchy/themes`, gali turėti ką tik norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy pritaiko viską.
- **Tema, įdiegta iš kieno nors kito saugyklos** komanda `omarchy theme install`, išlaiko viską, kas susiję su spalvomis, ir praranda saujelę failų, kurie jūsų kompiuteryje paleistų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet koks `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius paleidžia prisijungiant |
| Terminalų konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią paleidžia jūsų terminalas |
| `vscode.json` | Jis nurodo įdiegtiną VSCode plėtinį |

Nebent tema turi `theme.toml`, visa kita veikia lygiai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai, peržiūros ir visos piktogramos, žymekliai, ekrano užsklanda bei šriftai išlieka. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo generuojama iš `colors.toml`. Todėl, jei platinsite temą, nekurkite jos remdamiesi tais failais. Tokią pačią išvaizdą vietoj jų įdėkite į `theme.toml`, ir ji veiks visiems, kurie ją įsidiegs.

Omarchy abi rūšis atskiria pagal tai, ar tema turi savo git saugyklą viduje — tai yra tai, ką `omarchy theme install` palieka klonuodama.

## Vienas failas visai temai

`theme.toml` gali turėti viską: spalvas, terminalų permatomumą, langų išdėstymą, tarpus, kampus, šešėlius, animacijas, pavadinimų juostas ir paveikslų rėmus, juostą, meniu ir skydelius, pelės žymeklius ir logotipą skiltyje About. Tada šalia jo yra tik paveikslėliai, o senesni failai ignoruojami. Jame taip pat gali būti šviesioji ir tamsioji temos versijos:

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

Perjunkite tarp jų komandomis `omarchy theme mode light` ir `omarchy theme mode dark`. [Visos nuostatos išvardytos čia](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
