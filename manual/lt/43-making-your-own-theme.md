# Savo temos kūrimas

Tema yra aplankas `~/.config/omarchy/themes`. Jos širdis yra vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkamomis konfigūracijomis kiekvienai programai, kuriai ji kuria temas. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra trys būdai tokią sukurti:

- **Su agentu.** Pasirinkite _Vibe Studios > Theme_ agentų skydelyje, atidarykite Theme Studio iš programų paleidyklės arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką arba vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte meniu ir skydelius, ir dar kartą, kad matytumėte tik foną, patys pakeiskite bet kurią spalvą ar foną ir paspauskite _Apply theme_, kai jums patiks. Pažymėkite _A full theme_, kad gautumėte temą su viskuo, ką tema gali turėti: šviesia ir tamsia versija, langų kampais, tarpais ir kraštinėmis, animacijomis, permatomais terminalais, meniu, žymekliais ir logotipais. _In this theme_ rodo, ką tema turi, ir prideda tai, ko jai trūksta, todėl paprasta tema vėliau gali išaugti.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (ieškokite `/usr/share/omarchy/themes`), tada koreguokite iki malonumo.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant mielą GUI žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Kam temas kuria colors.toml

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakinimo ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo pasirinkikliui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesus režimas

Jei kuriate šviesaus režimo temą, savo `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji automatiškai bus susieta su šviesiu režimu visoms programoms. (Taip pat veikia tuščio failo pavadinimu `light.mode` įmetimas į temos šakninį aplanką.)

### Įkrovos ir prisijungimo ekranai

Ekranas, kuris įkrovos metu prašo disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva jos `background` fone, su slaptažodžio lauku jos `foreground` spalva ir `red` spalva neteisingam slaptažodžiui. Jiems nereikia nieko papildomai pateikti, bet tema gali: `splash/unlock.png` užima logotipo vietą, o `splash/shutdown.png` — išjungimo ekrano piktogramos vietą. Pieškite juos kaip pikselių grafiką iki 320 per 200 pikselių ir 16 spalvų. Didesni sumažinami iki tokio dydžio. `unlock.png` arba `preview-unlock.png`, esantis šalia `colors.toml`, nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko Omarchy numatytąją išvaizdą, kad ir kokia būtų tema.

### Paleidimo garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Į temos šakninį aplanką pridėkite maždaug dviejų sekundžių `startup.mp3`, `startup.ogg` arba `startup.wav`; viskas, kas viršija dvi su puse sekundės, nukerpama. Paleidimo garsai išjungti, kol jų neįjungiate skiltyje _Appearance > Sounds > Startup_, kuri taip pat paleidžia dabartinės temos garsą, kad galėtumėte jį išgirsti. Norėdami išgirsti jį dar kartą, paleiskite `omarchy theme startup sound play`.

### Piktogramos, žymekliai, ekrano užsklanda ir šriftai

Tema gali neapsiriboti spalvomis ir atsinešti savus kiekvieną iš šių dalykų. Jie rodomi, kol jūsų tema įjungta, o tai, ką žmonės buvo pasirinkę patys, grįžta su kita tema:

- `icons/` saugo programų piktogramas, išdėstytas kaip [piktogramų rinkinys](39-themes.md).
- `cursors/` saugo pelės žymeklius, išdėstytus kaip žymeklių rinkinys.
- `screensaver/` saugo `screensaver.mp4`, kuris kartojamas, arba `screensaver.frag` šešėliuoklį, kurį piešia GPU.
- `fonts/` saugo šriftus juostai, meniu ir pranešimams. `family`, šrifto pavadinimas, ir `file`, jo failas aplanke, pasirenka vieną: po `[font]` faile `shell.toml`, jei tema turi `colors.toml`, arba po `[shell.font]`, jei ji turi `theme.toml`, kuriame yra visa tema ir kuris užima `colors.toml` vietą. Terminalas išlaiko šriftą, kurį žmonės pasirinko.

### Programų, kurių Omarchy neapima, temų kūrimas

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy kurti jai temą naudodami šabloną. Įmeskite failą į `~/.config/omarchy/themed/`, pavadintą pagal konfigūraciją, kurią jis generuoja, pridėjus plėtinį `.tpl`, ir parašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip vietos rezervavimo žymes. Kaskart, kai perjungiate temas, failas iš naujo generuojamas su tos temos spalvomis.

Tame aplanke yra išsamiai pakomentuotas `alacritty.toml.tpl.sample`, iš kurio galite kopijuoti. Jis išvardija kiekvieną kintamąjį, kurį galite naudoti, taip pat modifikatorius `_strip` ir `_rgb`, skirtus programoms, kurios nori savo spalvų be `#` arba kaip dešimtainio RGB. Jūsų šablonai turi pirmenybę prieš Omarchy šablonus, todėl taip pat galite tai naudoti norėdami pakeisti, kaip kuriama integruotos programos tema.

### Savo temos platinimas

Norėdami pasidalyti savo tema, įdėkite ją į viešą git serverį, pavyzdžiui, GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) skiltyje _Appearance > Theme > Install_ naudodami tą URL.

Saugyklą pavadinkite `omarchy-[themename]-theme`, ir tema po įdiegimo temų pasirinkimo meniu bus teisingai rodoma tik kaip `[themename]`. Tas `[themename]` tampa temos aplanko pavadinimu, todėl jam taikomos taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo ženklu.
- Likusią dalį gali sudaryti raidės, skaitmenys, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums pakeičiamos mažosiomis.
- Visa kita, pavyzdžiui, tarpas, kabutė arba neangliškas simbolis, įdiegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` įsidiegia be problemų.

Savo temą galite įtraukti į [papildomų temų puslapį](https://omarchy.org/themes/) atsiųsdami pull request į [omarchy-site repo](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kieno nors temos įdiegimas turėtų pakeisti tai, kaip jūsų darbalaukis atrodo, bet niekada tai, ką jis paleidžia. Todėl Omarchy su dviejų rūšių temomis elgiasi skirtingai:

- **Tema, kurią rašote patys** aplanke `~/.config/omarchy/themes`, gali turėti ką tik norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy pritaiko viską.
- **Tema, įdiegta iš kieno nors kito repo** naudojant `omarchy theme install`, išlaiko viską, kas yra spalvos, ir praranda saujelę failų, kurie jūsų kompiuteryje paleistų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet koks `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius paleidžia prisijungus |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią jūsų terminalas paleidžia |
| `vscode.json` | Jis nurodo įdiegtiną VSCode plėtinį |

Jei tema neturi `theme.toml`, visa kita vis tiek veikia tiksliai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai, peržiūros ir bet kokios piktogramos, žymekliai, ekrano užsklanda ir šriftai išsaugomi. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo generuojama iš `colors.toml`. Taigi, jei platinate temą, nekurkite jos remdamiesi tais failais. Vietoj to tas pačias išvaizdas įdėkite į `theme.toml`, ir jos veiks visiems, kas ją įdiegs.

Omarchy šias dvi rūšis atskiria pagal tai, ar tema turi savo git repo jos viduje, o būtent tai `omarchy theme install` palieka po savęs, kai klonuoja.

## Vienas failas visai temai

`theme.toml` gali turėti viską: spalvas, kiek permatomi terminalai, langų išdėstymą, tarpus, kampus, šešėlius ir animacijas, juostą, meniu ir skydelius, pelės žymeklius ir logotipą skiltyje About. Tada šalia jo yra tik paveikslėliai, o senesni failai ignoruojami. Jame taip pat gali būti šviesi ir tamsi temos versijos:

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
