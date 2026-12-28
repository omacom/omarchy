# Savo temos kūrimas

Tema yra aplankas, esantis `~/.config/omarchy/themes`. Jos pagrindas yra vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkamomis konfigūracijomis kiekvienai programai, kuriai ji taiko temą. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra trys būdai ją sukurti:

- **Su agentu.** Pasirinkite _Vibe Studios > Theme_ agentų skydelyje, atidarykite Theme Studio iš programų paleidyklės arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Theme Studio nupiešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte meniu ir skydelius, ir dar kartą, kad matytumėte tik foną, patys pakeiskite bet kurią spalvą ar foną ir paspauskite _Taikyti temą_, kai jums patiks. Pažymėkite _Visa tema_, kad gautumėte temą su viskuo, ką tema gali turėti: šviesia ir tamsia versijomis, langų kampais, tarpais ir kraštinėmis, animacijomis, permatomais terminalais, meniu, žymekliais ir logotipais. _Šioje temoje_ parodo, ką tema turi, ir prideda tai, ko jai trūksta, todėl paprasta tema vėliau gali išaugti.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (pažiūrėkite į `/usr/share/omarchy/themes`), tada koreguokite, kiek širdis geidžia.
- **Su Aether.** Įtraukta Aether programa leidžia sukurti naują temą naudojant mielą GUI žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Kurioms programoms taikoma `colors.toml` tema

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti:

- Visai Omarchy aplinkai (viršutinei juostai, meniu, pranešimams, OSD ir užrakinimo ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo parinkikliui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesus režimas

Jei kuriate šviesaus režimo temą, nustatykite `mode = "light"` savo `colors.toml` viršuje. Tada ji bus automatiškai susieta su šviesiu režimu visoms programoms. (Taip pat veikia tuščio failo, pavadinto `light.mode`, numetimas temos šakniniame aplanke.)

### Paleidimo ir prisijungimo ekranai

Ekranas, kuris paleidžiant prašo disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva jos `background` fone, slaptažodžio lauką piešia `foreground` spalva, o `red` naudoja neteisingam slaptažodžiui. Jiems nereikia nieko papildomai pateikti, bet tema gali: `splash/unlock.png` užima logotipo vietą, o `splash/shutdown.png` – išjungimo ekrano piktogramos vietą. Pieškite juos kaip pikselių grafiką iki 320 by 200 pikselių ir 16 spalvų. Didesni sumažinami iki to dydžio. `unlock.png` arba `preview-unlock.png` šalia `colors.toml` nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Paleidimo garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Pridėkite maždaug dviejų sekundžių `startup.mp3`, `startup.ogg` arba `startup.wav` į temos šakninį aplanką; viskas, kas viršija dvi su puse sekundės, nukerpama. Paleidimo garsai išjungti, kol jų neįjungsite skiltyje _Išvaizda > Garsai > Paleidimas_, kurioje taip pat grojamas dabartinės temos garsas, kad galėtumėte jį išgirsti. Norėdami išgirsti jį dar kartą, paleiskite `omarchy theme startup sound play`.

### Piktogramos, žymekliai, ekrano užsklanda ir šriftai

Tema gali peržengti spalvas ir atsinešti savo kiekvieną iš jų. Jie rodomi, kol jūsų tema įjungta, o tai, ką žmonės buvo pasirinkę patys, grįžta su kita tema:

- `icons/` saugo programų piktogramas, išdėstytas kaip [piktogramų rinkinys](39-themes.md).
- `cursors/` saugo pelės žymeklius, išdėstytus kaip žymeklių rinkinys.
- `screensaver/` saugo `screensaver.mp4`, kuris kartojasi ciklu, arba `screensaver.frag` shader, kurį turi nupiešti GPU.
- `fonts/` saugo šriftus juostai, meniu ir pranešimams. `family`, šrifto pavadinimas, ir `file`, jo failas aplanke, pasirenka vieną: skiltyje `[font]` faile `shell.toml` temai su `colors.toml` arba skiltyje `[shell.font]` temai su `theme.toml`, kuris apima visą temą ir užima `colors.toml` vietą. Terminalas išlaiko žmonių pasirinktą šriftą, nebent `theme.toml` turi `font` skiltyje `[terminal]`.

### Temų taikymas programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy jai taikyti temą naudodami šabloną. Įmeskite failą į `~/.config/omarchy/themed/`, pavadintą pagal jo generuojamą konfigūraciją su papildomu `.tpl` plėtiniu, ir rašykite konfigūraciją naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę kaip vietos rezervavimo ženklus. Kaskart keičiant temas, failas iš naujo generuojamas su tos temos spalvomis.

Tame aplanke yra visiškai pakomentuotas `alacritty.toml.tpl.sample`, iš kurio galite kopijuoti. Jis išvardija kiekvieną kintamąjį, kurį galite naudoti, taip pat `_strip` ir `_rgb` modifikatorius programoms, kurios nori savo spalvų be `#` arba kaip dešimtainių RGB reikšmių. Jūsų šablonai turi pirmenybę prieš Omarchy savuosius, todėl taip pat galite tai naudoti norėdami perrašyti, kaip integruotai programai taikoma tema.

### Savo temos platinimas

Norėdami bendrinti savo temą, įdėkite ją į viešą git serverį, pvz., GitHub. Tada žmonės gali ją įdiegti naudodami _Išvaizda > Tema > Įdiegti_ Omarchy meniu (`Super + Space`) su tuo URL.

Pavadinkite saugyklą `omarchy-[themename]-theme`, ir po įdiegimo tema temų pasirinkimo meniu bus teisingai rodoma tik kaip `[themename]`. Tas `[themename]` tampa temos katalogo pavadinimu, todėl jam galioja taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimo brūkšniu.
- Likusioje dalyje gali būti raidžių, skaitmenų, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums paverčiamos mažosiomis.
- Visa kita, pvz., tarpas, kabutė ar ne anglų kalbos simbolis, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visi įdiegiami be problemų.

Galite įtraukti savo temą į [papildomų temų puslapį](https://omarchy.org/themes/) siųsdami pull request į [omarchy-site saugyklą](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kieno nors temos diegimas turėtų keisti tai, kaip jūsų darbalaukis atrodo, bet niekada – ką jis paleidžia. Todėl Omarchy šias dvi temų rūšis traktuoja skirtingai:

- **Tema, kurią patys parašote** aplanke `~/.config/omarchy/themes`, gali turėti ką tik norite. Tai jūsų kompiuteris ir jūsų failas, ir Omarchy taiko viską.
- **Tema, įdiegta iš kieno nors kito saugyklos** naudojant `omarchy theme install`, išlaiko viską, kas susiję su spalvomis, ir praranda saujelę failų, kurie jūsų kompiuteryje paleistų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet kuris `.lua` failas | Temos `hyprland.lua` yra Lua, kurią jūsų kompozitorius paleidžia prisijungus |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią jūsų terminalas paleidžia |
| `vscode.json` | Jis nurodo įdiegtiną VSCode plėtinį |

Nebent tema turi `theme.toml`, visa kita vis tiek veikia tiksliai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai, peržiūros ir visos piktogramos, žymekliai, ekrano užsklanda ir šriftai išsaugomi. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo generuojama iš `colors.toml`. Taigi, jei platinate temą, nekurkite jos remdamiesi tais failais. Vietoj to įdėkite tą pačią išvaizdą į `theme.toml`, ir ji veiks visiems, kas ją įdiegs.

Omarchy atskiria šias dvi rūšis pagal tai, ar tema turi savo git saugyklą jos viduje, kurią `omarchy theme install` palieka klonuodamas.

## Vienas failas visai temai

`theme.toml` gali apimti viską: spalvas, tai, kiek permatomi terminalai, langų išdėstymą, tarpus, kampus, šešėlius, animacijas, pavadinimo juostas ir paveikslų rėmelius, juostą, meniu ir skydelius, pelės žymeklius ir logotipą skiltyje About. Jis taip pat gali išdėstyti juostą, doką ir piktogramas darbalaukyje, o jūsų išdėstymas grįžta, kai perjungiate į kitą temą. Tada šalia jo lieka tik paveikslėliai, o senesni failai ignoruojami. Jis taip pat gali turėti šviesią ir tamsią temos versijas:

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
