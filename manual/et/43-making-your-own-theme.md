# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle südameks on üks värvide fail, `colors.toml`, mille Omarchy muudab iga temaatikaga rakenduse jaoks sobivateks seadistusteks. Kuni sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Selle loomiseks on kolm võimalust:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ja kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölaual, et näha menüüd ja paneele, ja uuesti, et näha ainult taustapilti, muuda ise mis tahes värvi või taustapilti ja vajuta _Apply theme_, kui see meeldib sulle. Märgi _A full theme_, et saada teema kõigega, mida üks teema sisaldada saab: hele ja tume, akna nurgad, vahed ja äärised, animatsioonid, läbipaistvad terminalid, menüüd, kursorid ja logod. _In this theme_ näitab, mis teemal olemas on, ja lisab selle, mis puudu on, nii et lihtne teema saab hiljem kasvada.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata kausta `/usr/share/omarchy/themes`), seejärel kohanda oma rõõmuks.
- **Aetheriga.** Kaasas olev rakendus Aether võimaldab sul luua uue teema meeldiva graafilise kasutajaliidese abil, et värvidega mängida ja taustapilte otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida colors.toml kujundab

Peamine fail, mida sul tuleb kohandada, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse seadistuste loomiseks:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraanijagamise valija
- Klaviatuuri taustvalgustus
- Mitu AI tööriista (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, määra `colors.toml` faili ülaosas `mode = "light"`. Seejärel seotakse see automaatselt kõigi rakenduste heleda režiimiga. (Töötab ka tühja faili `light.mode` lisamine teema juurkausta.)

### Alglaadimise ja sisselogimise kuvad

Kuva, mis küsib alglaadimisel draivi parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema värviga `accent` selle värvil `background`, kusjuures parooliväli on värviga `foreground` ja vale parooli korral `red`. Nende jaoks ei ole vaja midagi lisada, kuid teema saab seda teha: `splash/unlock.png` asendab logo ja `splash/shutdown.png` väljalülituskuva ikooni. Joonista need pikslikunstina, mille suurus on kuni 320 korda 200 pikslit ja 16 värvi. Suuremad vähendatakse sellele suurusele. Faili `unlock.png` või `preview-unlock.png` faili `colors.toml` kõrval ei kasutata. Apple Silicon Macidel säilitab draivi parooli kuva Omarchy vaikevälimuse, olenemata teemast.

### Käivitusheli

Teema saab sind sisselogimisel heliga tervitada. Lisa teema juurkausta umbes kahe sekundi pikkune `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis ületab kaht ja poolt sekundit, lõigatakse ära. Käivitushelid on välja lülitatud, kuni lülitad need sisse jaotises _Appearance > Sounds > Startup_, mis esitab ka praeguse teema heli, et saaksid seda kuulda. Selle uuesti kuulmiseks käivita `omarchy theme startup sound play`.

### Ikoonid, kursorid, ekraanisäästja ja fondid

Teema saab minna värvidest kaugemale ja tuua kaasa oma variandi igast neist. Need kuvatakse, kuni sinu teema on sisse lülitatud, ja see, mille inimesed ise valisid, tuleb järgmise teemaga tagasi:

- `icons/` sisaldab rakenduste ikoone, mis on paigutatud nagu [ikoonikomplekt](39-themes.md).
- `cursors/` sisaldab hiirekursoreid, mis on paigutatud nagu kursorikomplekt.
- `screensaver/` sisaldab korduvat faili `screensaver.mp4` või varjutajat `screensaver.frag`, mida graafikakaart joonistab.
- `fonts/` sisaldab fonte ribale, menüüdele ja teavitustele. `family`, fondi nimi, ja `file`, selle fail kaustas, valivad ühe: jaotise `[font]` all failis `shell.toml` teema puhul, millel on `colors.toml`, või jaotise `[shell.font]` all teema puhul, millel on `theme.toml`, mis sisaldab kogu teemat ja asendab faili `colors.toml`. Terminal säilitab fondi, mille inimesed valisid, välja arvatud juhul, kui failis `theme.toml` on jaotise `[terminal]` all `font`.

### Nende rakenduste kujundamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyle õpetada, kuidas seda ise kujundada, kasutades malli. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi on selle seadistuse nimi, mida see loob, millele on lisatud laiend `.tpl`, ja kirjuta seadistus, kasutades kohatäidetena `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletti. Iga kord, kui teemat vahetad, luuakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud `alacritty.toml.tpl.sample`, mida saad kopeerimise aluseks võtta. See loetleb kõiki muutujaid, mida saad kasutada, ning modifikaatoreid `_strip` ja `_rgb` rakenduste jaoks, mis soovivad oma värve ilma märgita `#` või kümnendsüsteemi RGB-na. Sinu mallid on Omarchy enda mallidest tähtsamad, nii et saad seda kasutada ka selleks, et muuta, kuidas sisseehitatud rakendust kujundatakse.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikule git-serverile, näiteks GitHubi. Seejärel saavad inimesed selle installida Omarchy menüüs (`Super + Space`) valikuga _Appearance > Theme > Install_, kasutades seda URL-i.

Nimeta hoidla `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` saab teema katalooginimi, seega kehtivad sellele reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid ning märke `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, näiteks tühik, jutumärk või mitte-inglise tähemärk, lükatakse installimisel tagasi.

Nii installitakse `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull request'i [omarchy-site hoidlasse](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema võib sisaldada

Kellegi teise teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab. Seetõttu käsitleb Omarchy kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kaustas `~/.config/omarchy/themes`, võib sisaldada kõike, mida soovid. See on sinu masin ja sinu fail ning Omarchy rakendab seda kõike.
- **Teema, mis on installitud kellegi teise hoidlast** käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis käivitaksid sinu masinal koodi.

Mis installitud teemast eemaldatakse ja miks:

| Fail | Miks see eemaldatakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema fail `hyprland.lua` on Lua, mille sinu komposiitor käivitab sisselogimisel |
| Terminali seadistused (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali seadistus nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kui teemal ei ole faili `theme.toml`, töötab kõik muu täpselt nii, nagu teema autor selle kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustapildid, eelvaated ning kõik ikoonid, kursorid, ekraanisäästja ja fondid säilivad. Ainult eemaldatu luuakse sinu masinal uuesti failist `colors.toml`. Nii et kui levitad teemat, ära ehita seda nende failide ümber. Pane sama välimus selle asemel faili `theme.toml` ja need töötavad kõigil, kes selle installivad.

Omarchy eristab neid kahte liiki selle järgi, kas teemal on enda sees oma git-hoidla, mille `omarchy theme install` kloonimisel sinna jätab.

## Üks fail kogu teema jaoks

Fail `theme.toml` võib sisaldada kõike: värve, terminalide läbipaistvust, akende paigutust, vahesid, nurki, varje, animatsioone, tiitliribasid ja pildiraame, riba, menüüd ja paneele, hiirekursoreid ning logo jaotises About. See saab paigutada ka riba, doki ja ikoonid töölaual ning sinu omad tulevad tagasi, kui vahetad teisele teemale. Seejärel on selle kõrval ainult pildid ja vanemaid faile eiratakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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

Vaheta nende vahel käskudega `omarchy theme mode light` ja `omarchy theme mode dark`. [Kõik seaded on loetletud siin](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
