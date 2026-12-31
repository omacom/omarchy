# Savo temos kūrimas

Tema yra aplankas `~/.config/omarchy/themes`. Jos šerdis yra vienas spalvų failas `colors.toml`, kurį Omarchy paverčia atitinkamomis konfigūracijomis kiekvienai programai, kuriai ji kuria temas. Kol jūsų tema yra tame aplanke, ji įtraukiama į temų pasirinkimo meniu.

Yra trys būdai ją sukurti:

- **Su agentu.** Agentų skydelyje pasirinkite _Vibe Studios > Theme_, programų paleidyklėje atidarykite Theme Studio arba paleiskite `omarchy studio theme` ir apibūdinkite išvaizdą, nuotaiką ar vietą. Theme Studio piešia temą kaip darbalaukį, kol jūsų agentas su ja dirba. Spustelėkite darbalaukį, kad pamatytumėte meniu ir skydelius, ir dar kartą, kad matytumėte tik ekrano foną, patys pakeiskite bet kurią spalvą ar ekrano foną ir paspauskite _Taikyti temą_, kai ji jums patiks. Pažymėkite _Visa tema_, kad gautumėte temą su viskuo, ką tema gali turėti: šviesia ir tamsia versijomis, langų kampais, tarpais ir kraštinėmis, animacijomis, permatomais terminalais, meniu, žymekliais ir logotipais. _Šioje temoje_ rodo, ką tema turi, ir prideda tai, ko jai trūksta, todėl paprasta tema vėliau gali išaugti.
- **Rankiniu būdu.** Nukopijuokite vieną iš esamų temų kaip pagrindą (pažiūrėkite `/usr/share/omarchy/themes`), tada keiskite, kiek širdis geidžia.
- **Su Aether.** Pridedama Aether programa leidžia sukurti naują temą naudojant mielą grafinę sąsają, kurioje galite žaisti su spalvomis ir ieškoti fonų. Paleiskite ją iš programų tinklelio paspaudę `Super + Alt + Space`.

### Ką tematiškai keičia `colors.toml`

Pagrindinis failas, kurį turite koreguoti, yra `colors.toml`. Jis apibrėžia spalvų rinkinį, naudojamą konfigūracijoms generuoti:

- Visai Omarchy sąsajai (viršutinei juostai, meniu, pranešimams, OSD ir užrakto ekranui) ir Hyprland
- Terminalui (Foot/Alacritty/Ghostty/Kitty) ir btop
- Chrome ir kitoms Chromium naršyklėms
- Neovim, Helix, VSCode ir Obsidian
- Qt programoms, programų piktogramoms, įvesties metodui ir ekrano bendrinimo pasirinkimo langui
- Klaviatūros apšvietimui
- Keliems AI įrankiams (Claude, Pi, Hermes, T3 Code, Herdr)

### Šviesusis režimas

Jei kuriate šviesiojo režimo temą, `colors.toml` viršuje nustatykite `mode = "light"`. Tada ji bus automatiškai susieta su šviesiuoju režimu visose programose. (Veikia ir tai, jei temos šakniniame aplanke paliksite tuščią failą pavadinimu `light.mode`.)

### Paleidimo ir prisijungimo ekranai

Ekranas, kuris paleidžiant kompiuterį prašo disko slaptažodžio, ir prisijungimo ekranas piešia Omarchy logotipą jūsų temos `accent` spalva jos `background` fone, o slaptažodžio lauką rodo `foreground` spalva ir `red` spalva, jei slaptažodis neteisingas. Jiems nereikia nieko papildomai pridėti, bet tema gali: `splash/unlock.png` užima logotipo vietą, o `splash/shutdown.png` — išjungimo ekrano piktogramos vietą. Maži vaizdai iki 320 x 200 pikselių traktuojami kaip pikselių grafika ir didinami sveikais žingsniais; didesni vaizdai sklandžiai atvaizduojami visa raiška (iki 1920 x 1200 atrakinimo atveju ir 960 x 540 išjungimo atveju). Kad vaizdas judėtų, šalia jo pridėkite kitus jo kadrus kaip `unlock-2.png`, `unlock-3.png` ir taip toliau (arba `shutdown-2.png`), iki 16 tokio pat dydžio kadrų: atrakinimo paveikslėlis groja, kol diskas atrakinamas, o išjungimo paveikslėlis — kol kompiuteris išsijungia. Šalia `colors.toml` esantis `unlock.png` arba `preview-unlock.png` nenaudojamas. Apple Silicon Mac kompiuteriuose disko slaptažodžio ekranas išlaiko numatytąją Omarchy išvaizdą, kad ir kokia būtų tema.

### Paleidimo garsas

Tema gali pasveikinti jus garsu, kai prisijungiate. Į temos šakninį aplanką pridėkite maždaug dviejų sekundžių `startup.mp3`, `startup.ogg` arba `startup.wav`; viskas, kas viršija dvi su puse sekundės, nukerpama. Paleidimo garsai išjungti, kol jų neįjungsite skiltyje _Išvaizda > Garsai > Paleistis_, kurioje taip pat grojamas dabartinės temos garsas, kad galėtumėte jį išgirsti. Kad išgirstumėte jį dar kartą, paleiskite `omarchy theme startup sound play`.

### Piktogramos, žymekliai, ekrano užsklanda ir šriftai

Tema gali peržengti spalvų ribas ir atsinešti savus kiekvieną iš šių dalykų. Jie rodomi, kol jūsų tema įjungta, o tai, ką žmonės buvo pasirinkę patys, sugrįžta su kita tema:

- `icons/` laiko programų piktogramas, išdėstytas kaip [piktogramų rinkinys](39-themes.md). Kad naudotumėte rinkinį, kurį Omarchy jau turi, vietoj to pavadinkite jį `theme.toml`: `name = "Cutout"` po `[icons]`. Kai yra abu, jūsų piktogramos dedamos ant to rinkinio viršaus.
- `cursors/` laiko pelės žymeklius, išdėstytus kaip žymeklių rinkinys.
- `screensaver/` laiko ciklu grojantį `screensaver.mp4` arba `screensaver.frag` šešėliuoklį, kurį turi nupiešti vaizdo plokštė.
- `fonts/` laiko šriftus juostai, meniu ir pranešimams. `family`, šrifto pavadinimas, ir `file`, jo failas aplanke, pasirenka vieną: po `[font]` faile `shell.toml`, jei tema turi `colors.toml`, arba po `[shell.font]`, jei ji turi `theme.toml`, kuris laiko visą temą ir užima `colors.toml` vietą. Terminalas išlaiko šriftą, kurį žmonės pasirinko, nebent `theme.toml` po `[terminal]` turi `font`.

### Temų kūrimas programoms, kurių Omarchy neapima

Jei naudojate programą, kurios nėra aukščiau pateiktame sąraše, galite patys išmokyti Omarchy kurti jai temą naudodami šabloną. Į `~/.config/omarchy/themed/` įdėkite failą, pavadintą pagal konfigūraciją, kurią jis generuoja, pridėjus `.tpl` plėtinį, ir parašykite konfigūraciją, kaip vietos rezervavimo ženklus naudodami `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, nuo `{{ color0 }}` iki `{{ color15 }}` ir likusią paletę. Kiekvieną kartą, kai perjungiate temas, failas iš naujo generuojamas su tos temos spalvomis.

Tame aplanke yra išsamiai komentuotas `alacritty.toml.tpl.sample`, nuo kurio galite kopijuoti. Jame išvardytas kiekvienas kintamasis, kurį galite naudoti, ir `_strip` bei `_rgb` modifikatoriai programoms, kurios nori savo spalvų be `#` arba kaip dešimtainio RGB. Jūsų šablonai turi pirmenybę prieš paties Omarchy šablonus, todėl taip pat galite tai naudoti norėdami pakeisti, kaip kuriamos temos įtaisytajai programai.

### Savo temos platinimas

Kad pasidalytumėte savo tema, įdėkite ją į viešą git serverį, pavyzdžiui, GitHub. Tada žmonės galės ją įdiegti Omarchy meniu (`Super + Space`) naudodami _Išvaizda > Tema > Įdiegti_ su tuo URL.

Saugyklą pavadinkite `omarchy-[themename]-theme`, ir po įdiegimo tema temų pasirinkimo meniu teisingai rodoma tiesiog kaip `[themename]`. Tas `[themename]` tampa temos aplanko pavadinimu, todėl jam taikomos taisyklės:

- Jis turi prasidėti raide, skaitmeniu arba pabraukimu.
- Likusioje dalyje gali būti raidžių, skaitmenų, `.`, `_`, `+` ir `-`.
- Didžiosios raidės jums paverčiamos mažosiomis.
- Visa kita, pavyzdžiui, tarpas, kabutė arba ne anglų kalbos rašmuo, diegimo metu atmetama.

Taigi `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ir `omarchy-c++-theme` visos įdiegiamos be problemų.

Savo temą į [papildomų temų puslapį](https://omarchy.org/themes/) galite pridėti nusiuntę pull request į [omarchy-site saugyklą](https://github.com/omacom-io/omarchy-site).

### Ką gali turėti įdiegta tema

Kažkieno temos įdiegimas turėtų keisti tai, kaip jūsų darbalaukis atrodo, bet niekada tai, ką jis paleidžia. Todėl Omarchy šias dvi temų rūšis traktuoja skirtingai:

- **Tema, kurią patys parašote** `~/.config/omarchy/themes`, gali turėti ką tik norite. Tai jūsų kompiuteris ir jūsų failas, o Omarchy pritaiko viską.
- **Tema, įdiegta iš kažkieno kito saugyklos** naudojant `omarchy theme install`, išlaiko viską, kas yra spalvos, ir praranda tą saujelę failų, kurie jūsų kompiuteryje paleistų kodą.

Kas pašalinama iš įdiegtos temos ir kodėl:

| Failas | Kodėl jis pašalinamas |
| --- | --- |
| Bet kuris `.lua` failas | Temos `hyprland.lua` yra Lua, kurią jūsų kompozitorius paleidžia prisijungiant |
| Terminalo konfigūracijos (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminalo konfigūracija nurodo programą, kurią jūsų terminalas paleidžia |
| `vscode.json` | Jis nurodo įdiegtiną VSCode plėtinį |

Jei tema neturi `theme.toml`, visa kita vis tiek veikia tiksliai taip, kaip temos autorius parašė: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, fonai, peržiūros ir visos piktogramos, žymekliai, ekrano užsklanda bei šriftai išlieka. Tik tai, kas buvo pašalinta, jūsų kompiuteryje iš naujo generuojama iš `colors.toml`. Taigi, jei platinate temą, nekurkite jos aplink tuos failus. Vietoj to tas pačias išvaizdas įdėkite į `theme.toml`, ir jos veiks visiems, kas ją įdiegs.

Omarchy šias dvi rūšis atskiria pagal tai, ar tema viduje turi savo git saugyklą, kurią `omarchy theme install` palieka po klonavimo.

## Vienas failas visai temai

`theme.toml` gali laikyti viską: spalvas, kiek permatomi terminalai, langų išdėstymą, tarpus, kampus, šešėlius, animacijas, pavadinimo juostas ir paveikslų rėmus, juostą, meniu ir skydelius, pelės žymeklius ir logotipą skiltyje Apie. Jis taip pat gali sutvarkyti juostą, doką ir piktogramas darbalaukyje, o jūsiškiai sugrįžta, kai perjungiate į kitą temą. Tada šalia jo yra tik paveikslėliai, o senesni failai ignoruojami. Jis taip pat gali laikyti šviesią ir tamsią temos versijas:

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

Tarp jų perjunkite naudodami `omarchy theme mode light` ir `omarchy theme mode dark`. [Kiekvienas nustatymas išvardytas čia](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
