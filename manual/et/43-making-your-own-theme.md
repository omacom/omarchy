# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle süda on üks värvide fail `colors.toml`, mille Omarchy muudab sobivateks konfiguratsioonideks iga rakenduse jaoks, mida see teemastab. Niikaua kui sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Selle tegemiseks on kolm võimalust:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ja kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölaual, et näha menüüd ja paneele, ja uuesti, et näha ainult taustapilti, muuda ise mis tahes värvi või taustapilti ja vajuta _Apply theme_, kui see sulle meeldib. Märgi _A full theme_, et saada teema kõigega, mida üks teema võib sisaldada: hele ja tume, akna nurgad, vahed ja äärised, animatsioonid, läbipaistvad terminalid, menüüd, kursorid ja logod. _In this theme_ näitab, mis teemal olemas on, ja lisab selle, mis puudu on, nii et lihtne teema saab hiljem kasvada.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata `/usr/share/omarchy/themes`), seejärel kohanda oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether võimaldab sul luua uue teema armsa GUI abil, et värvidega mängida ja taustu otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida colors.toml teemastab

Peamine fail, mida pead kohandama, on `colors.toml`. See määratleb värvikomplekti, mida kasutatakse konfiguratsioonide genereerimiseks:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromium brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraani jagamise valija
- Klaviatuuri taustvalgus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, sea oma `colors.toml` faili ülaosas `mode = "light"`. Seejärel seotakse see kõigi rakenduste puhul automaatselt heleda režiimiga. (Toimib ka see, kui paned oma teema juurkausta tühja faili nimega `light.mode`.)

### Käivitus- ja sisselogimiskuva

Kuva, mis küsib käivitamisel ketta parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema värviga `accent` selle värvil `background`, kusjuures parooliväli on värviga `foreground` ja vale parooli korral `red`. Nende jaoks ei ole vaja midagi lisaks kaasa panna, aga teema saab: `splash/unlock.png` asendab logo ja `splash/shutdown.png` väljalülitamiskuva ikooni. Väikseid pilte kuni 320 korda 200 pikslit käsitletakse pikslikunstina ja suurendatakse täisarvuliste sammudega; suuremad pildid renderdatakse sujuvalt täisresolutsioonis (kuni 1920 korda 1200 avamise puhul ja 960 korda 540 väljalülitamise puhul). Et panna üks liikuma, lisa selle järgmised kaadrid selle kõrvale nimedega `unlock-2.png`, `unlock-3.png` ja nii edasi (või `shutdown-2.png`), kuni 16 sama suurusega kaadrit: avamispilt mängib, kuni ketas avaneb, ja väljalülitamispilt, kuni masin on väljas. Faili `unlock.png` või `preview-unlock.png` faili `colors.toml` kõrval ei kasutata. Apple Silicon Macidel säilitab ketta parooli kuva Omarchy vaikevälimuse, olenemata teemast.

### Käivitusheli

Teema võib sind sisselogimisel heliga tervitada. Lisa oma teema juurkausta umbes kahe sekundi pikkune `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis ületab kaks ja pool sekundit, lõigatakse ära. Käivitushelid on väljas, kuni lülitad need sisse jaotises _Appearance > Sounds > Startup_, mis mängib ka praeguse teema heli, et saaksid seda kuulda. Et seda uuesti kuulda, käivita `omarchy theme startup sound play`.

### Ikoonid, kursorid, ekraanisäästja ja fondid

Teema võib minna värvidest kaugemale ja tuua igaüht neist oma. Need kuvatakse, kuni sinu teema on peal, ja see, mille inimesed ise valisid, tuleb järgmise teemaga tagasi:

- `icons/` sisaldab rakenduste ikoone, paigutatud nagu [ikoonikomplekt](39-themes.md).
- `cursors/` sisaldab hiirekursoreid, paigutatud nagu kursorikomplekt.
- `screensaver/` sisaldab faili `screensaver.mp4`, mis kordub, või `screensaver.frag` varjutajat, mille graafikakaart joonistab.
- `fonts/` sisaldab fonte ribale, menüüdele ja teavitustele. `family`, fondi nimi, ja `file`, selle fail kaustas, valivad ühe: jaotise `[font]` all failis `shell.toml` teema puhul, millel on `colors.toml`, või jaotise `[shell.font]` all teema puhul, millel on `theme.toml`, mis sisaldab kogu teemat ja asendab faili `colors.toml`. Terminal säilitab fondi, mille inimesed valisid, välja arvatud juhul, kui failis `theme.toml` on `[terminal]` all `font`.

### Nende rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyle ise õpetada, kuidas seda malliga teemastada. Pane fail kausta `~/.config/omarchy/themed/` nimega, mis vastab selle loodavale konfiguratsioonile pluss laiend `.tpl`, ja kirjuta konfiguratsioon, kasutades kohatäidetena `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletti. Iga kord, kui teemat vahetad, genereeritakse fail selle teema värvidega uuesti.

Selles kaustas on täielikult kommenteeritud `alacritty.toml.tpl.sample`, millest kopeerida. See loetleb iga muutuja, mida saad kasutada, pluss modifikaatorid `_strip` ja `_rgb` rakenduste jaoks, mis tahavad oma värve ilma `#`-ta või kümnend-RGB-na. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka selleks, et tühistada, kuidas sisseehitatud rakendust teemastatakse.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikku git-serverisse, näiteks GitHubi. Seejärel saavad inimesed selle installida Omarchy menüüs (`Super + Space`) valikuga _Appearance > Theme > Install_ selle URL-i abil.

Nimeta repo `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` saab teema katalooginimi, nii et selle jaoks on reeglid:

- See peab algama tähe, numbri või alakriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid, `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, näiteks tühik, jutumärk või mitte-inglise tähemärk, lükatakse installimisel tagasi.

Nii installivad `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site reposse](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema võib sisaldada

Kellegi teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käitab. Seega käsitleb Omarchy kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kaustas `~/.config/omarchy/themes`, võib sisaldada mida iganes soovid. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõik.
- **Teema, mis on installitud kellegi teise repost** käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis käitaksid sinu masinas koodi.

Mis installitud teemast maha jäetakse ja miks:

| Fail | Miks see maha jäetakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käitab |
| Terminali konfiguratsioonid (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali konfiguratsioon nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kui teemal ei ole faili `theme.toml`, töötab kõik muu endiselt täpselt nii, nagu teema autor selle kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad, eelvaated ning kõik ikoonid, kursorid, ekraanisäästja ja fondid säilivad kõik. Ainult see, mis maha jäeti, genereeritakse sinu masinas failist `colors.toml` uuesti. Nii et kui levitad teemat, ära ehita seda nende failide ümber. Pane sama välimus selle asemel faili `theme.toml` ja need toimivad kõigile, kes selle installivad.

Omarchy eristab kahte liiki selle järgi, kas teema sees on oma git-repo, mille `omarchy theme install` kloonimisel maha jätab.

## Üks fail kogu teema jaoks

`theme.toml` võib sisaldada kõike: värve, kui läbipaistvad terminalid on, akende paigutust, vahesid, nurki, varje, animatsioone, tiitliribasid ja pildiraame, riba, menüüd ja paneele, hiirekursoreid ja logo jaotises About. See võib paigutada ka riba, doki ja ikoonid töölauale ning sinu omad on tagasi, kui vahetad teisele teemale. Seejärel asuvad selle kõrval ainult pildid ja vanemaid faile ignoreeritakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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

Vaheta nende vahel käskudega `omarchy theme mode light` ja `omarchy theme mode dark`. [Iga seade on loetletud siin](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
