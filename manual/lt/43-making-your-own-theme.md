# Savo temos kūrimas

Tema – tai aplankas, esantis `~/.config/omarchy/themes`. Jos šerdis – vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkančiomis konfigūracijomis kiekvienai programai, kuriai ji taiko temas. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Ją sukurti galite trimis būdais:

- **Su agentu.** Agentų skydelyje pasirinkite _Vibe Studios > Theme_, programų paleidyklėje atidarykite Theme Studio arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte meniu ir skydelius, ir dar kartą, kad matytumėte tik ekrano foną, patys pakeiskite bet kurią spalvą ar ekrano foną ir, kai jums patiks, paspauskite _Apply theme_. Pažymėkite _A full theme_, kad gautumėte temą su viskuo, ką tema gali turėti: šviesią ir tamsią versijas, langų kampus, tarpus ir kraštines, animacijas, permatomus terminalus, meniu, žymeklius ir logotipus. _In this theme_ parodo, ką tema turi, ir prideda tai, ko jai trūksta, todėl paprasta tema vėliau gali išaugti.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (žr. `/usr/share/omarchy/themes`), tada tobulinkite, kiek širdis geidžia.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant gražią GUI, žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką apima colors.toml

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, iš kurio generuojamos konfigūracijos, skirtos:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakinimo ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo parinkikliui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesus režimas

Jei kuriate šviesaus režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji bus automatiškai susieta su šviesiuoju režimu visose programose. (Tinka ir įmesti tuščią failą pavadinimu `light.mode` į savo temos šakninį aplanką.)

### Paleidimo ir prisijungimo ekranai

Ekranas, kuriame paleidžiant prašoma disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva jos `background` fone, slaptažodžio lauką – `foreground` spalva, o `red` – neteisingam slaptažodžiui. Jiems nereikia nieko papildomai pateikti, bet tema gali: `splash/unlock.png` užima logotipo vietą, o `splash/shutdown.png` – išjungimo ekrano piktogramos vietą. Maži vaizdai iki 320 by 200 pikselių laikomi pikselių grafika ir didinami sveikais žingsniais; didesni vaizdai sklandžiai atvaizduojami visa raiška (iki 1920 by 1200 atrakinimui ir 960 by 540 išjungimui). Greta `colors.toml` esantis `unlock.png` arba `preview-unlock.png` nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Paleidimo garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Į savo temos šakninį aplanką įdėkite maždaug dviejų sekundžių `startup.mp3`, `startup.ogg` arba `startup.wav`; viskas, kas viršija dvi su puse sekundės, nukerpama. Paleidimo garsai išjungti, kol jų neįjungsite skiltyje _Appearance > Sounds > Startup_, kurioje taip pat grojamas dabartinės temos garsas, kad galėtumėte jį išgirsti. Kad išgirstumėte jį dar kartą, paleiskite `omarchy theme startup sound play`.

### Piktogramos, žymekliai, ekrano užsklanda ir šriftai

Tema gali peržengti spalvas ir atsinešti savus kiekvieną iš jų. Jie rodomi, kol jūsų tema įjungta, o tai, ką žmonės buvo pasirinkę patys, grįžta su kita tema:

- `icons/` saugo programų piktogramas, išdėstytas kaip [piktogramų rinkinys](39-themes.md).
- `cursors/` saugo pelės žymeklius, išdėstytus kaip žymeklių rinkinys.
- `screensaver/` saugo ciklu kartojamą `screensaver.mp4` arba `screensaver.frag` šešėliavimo programą, kurią turi nupiešti vaizdo plokštė.
- `fonts/` saugo šriftus juostai, meniu ir pranešimams. `family` – šrifto pavadinimas, o `file` – jo failas aplanke – parenka vieną: skiltyje `[font]` faile `shell.toml`, jei tema turi `colors.toml`, arba skiltyje `[shell.font]`, jei ji turi `theme.toml`, kuriame yra visa tema ir kuris užima `colors.toml` vietą. Terminalas išlaiko žmonių pasirinktą šriftą, nebent `theme.toml` skiltyje `[terminal]` turi `font`.

### Temų taikymas programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra pirmiau pateiktame sąraše, galite patys išmokyti Omarchy jai taikyti temą naudodami šabloną. Įdėkite failą į `~/.config/omarchy/themed/`, pavadintą pagal konfigūraciją, kurią jis generuoja, pridėdami `.tpl` plėtinį, ir įrašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip vietos rezervavimo žymes. Kaskart, kai perjungiate temas, failas iš naujo generuojamas su tos temos spalvomis.

Tame aplanke yra išsamiai komentuotas `alacritty.toml.tpl.sample`, iš kurio galite kopijuoti. Jame išvardyti visi kintamieji, kuriuos galite naudoti, taip pat `_strip` ir `_rgb` modifikatoriai programoms, kurios nori savo spalvų be `#` arba dešimtainiu RGB formatu. Jūsų šablonai turi pirmenybę prieš Omarchy šablonus, todėl tai galite naudoti ir norėdami pakeisti, kaip temą gauna integruota programa.

### Savo temos platinimas

Norėdami pasidalyti savo tema, įdėkite ją į viešą git serverį, pvz., GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) pasirinkę _Appearance > Theme > Install_ ir nurodę tą URL.

Pavadinkite saugyklą `omarchy-[themename]-theme`, ir po įdiegimo tema temų pasirinkimo meniu bus teisingai rodoma tiesiog kaip `[themename]`. Tas `[themename]` tampa temos aplanko pavadinimu, todėl jam taikomos taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo brūkšniu.
- Likusioje dalyje gali būti raidžių, skaitmenų, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums bus paverstos mažosiomis.
- Visa kita, pavyzdžiui, tarpas, kabutė arba ne angliškas simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` įsidiegia be problemų.

Galite įtraukti savo temą į [papildomų temų puslapį](https://omarchy.org/themes/) atsiųsdami pull request į [omarchy-site saugyklą](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kieno nors temos diegimas turėtų keisti tai, kaip atrodo jūsų darbalaukis, bet niekada – tai, ką jis vykdo. Todėl Omarchy šias dvi temų rūšis vertina skirtingai:

- **Tema, kurią patys parašote** aplanke `~/.config/omarchy/themes`, gali turėti viską, ko norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy taiko viską.
- **Tema, įdiegta iš kieno nors kito saugyklos** naudojant `omarchy theme install`, išlaiko viską, kas susiję su spalvomis, ir praranda saujelę failų, kurie jūsų kompiuteryje vykdytų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet koks `.lua` failas | Temos `hyprland.lua` yra Lua, kurį jūsų kompozitorius vykdo prisijungiant |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracijoje nurodoma programa, kurią paleidžia jūsų terminalas |
| `vscode.json` | Jame nurodomas diegtinas VSCode plėtinys |

Nebent tema turi `theme.toml`, visa kita veikia lygiai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai, peržiūros ir visos piktogramos, žymekliai, ekrano užsklanda ir šriftai išlieka. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo generuojama iš `colors.toml`. Todėl, jei platinate temą, nekurkite jos remdamiesi tais failais. Vietoj to tas pačias išvaizdas įdėkite į `theme.toml`, ir jos veiks visiems, kas ją įdiegs.

Omarchy šias dvi rūšis atskiria pagal tai, ar tema turi savo git saugyklą viduje – būtent tai `omarchy theme install` palieka po klonavimo.

## Vienas failas visai temai

`theme.toml` gali turėti viską: spalvas, terminalų permatomumą, langų išdėstymą, tarpus, kampus, šešėlius, animacijas, antraščių juostas ir paveikslų rėmus, juostą, meniu ir skydelius, pelės žymeklius ir logotipą skiltyje About. Jis taip pat gali išdėstyti juostą, doką ir piktogramas darbalaukyje, o jūsiškės grįžta, kai perjungiate į kitą temą. Tada šalia jo yra tik paveikslėliai, o senesni failai ignoruojami. Jame taip pat gali būti šviesi ir tamsi temos versijos:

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

Perjunkite tarp jų naudodami `omarchy theme mode light` ir `omarchy theme mode dark`. [Čia išvardyti visi nustatymai](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
