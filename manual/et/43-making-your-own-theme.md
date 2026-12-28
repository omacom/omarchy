# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle süda on üks värvide fail `colors.toml`, millest Omarchy teeb sobivad seadistused iga rakenduse jaoks, mida ta teemastab. Kuni sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Selle loomiseks on kolm viisi:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ja kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölauda, et näha menüüd ja paneele, ja uuesti, et näha ainult taustapilti, muuda ise mis tahes värvi või taustapilti ja vajuta _Apply theme_, kui see sulle meeldib. Märgi _A full theme_, et saada teema, milles on kõik, mida üks teema võib sisaldada: hele ja tume, akna nurgad, vahed ja äärised, animatsioonid, läbipaistvad terminalid, menüüd, kursorid ja logod. _In this theme_ näitab, mis teemas olemas on, ja lisab selle, mis puudu on, nii et lihtne teema saab hiljem kasvada.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata kausta `/usr/share/omarchy/themes`), seejärel kohanda seda oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether laseb sul luua uue teema toreda GUI abil, et värvidega mängida ja taustu otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida colors.toml teemastab

Peamine fail, mida sul on vaja kohandada, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse seadistuste loomiseks järgmiste jaoks:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraani jagamise valija
- Klaviatuuri taustvalgus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, pane oma faili `colors.toml` algusse `mode = "light"`. Siis seotakse see automaatselt kõigi rakenduste heleda režiimiga. (Töötab ka tühja faili nimega `light.mode` panemine oma teema juurkausta.)

### Alglaadimis- ja sisselogimiskuva

Kuva, mis küsib alglaadimisel ketta parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema värviga `accent` selle värvil `background`, kusjuures parooliväli on värviga `foreground` ja vale parooli korral `red`. Nende jaoks ei ole vaja midagi lisaks kaasa panna, aga teema võib: `splash/unlock.png` asendab logo ja `splash/shutdown.png` väljalülituskuva ikooni. Joonista need piksligraafikana suurusega kuni 320 korda 200 pikslit ja 16 värviga. Suuremad kahandatakse selliseks. Faili `unlock.png` või `preview-unlock.png` faili `colors.toml` kõrval ei kasutata. Apple Silicon Macidel säilitab ketta parooli kuva Omarchy vaikevälimuse, olenemata teemast.

### Käivitusheli

Teema võib sind sisselogimisel heliga tervitada. Lisa oma teema juurkausta umbes kahe sekundi pikkune fail `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis on pikem kui kaks ja pool sekundit, lõigatakse ära. Käivitushelid on välja lülitatud, kuni lülitad need sisse jaotises _Appearance > Sounds > Startup_, mis mängib ka praeguse teema heli, et saaksid seda kuulda. Selle uuesti kuulmiseks käivita `omarchy theme startup sound play`.

### Ikoonid, kursorid, ekraanisäästja ja fondid

Teema võib minna värvidest kaugemale ja tuua igaüht neist kaasa oma. Need paistavad, kuni sinu teema on peal, ja see, mille inimesed olid ise valinud, tuleb järgmise teemaga tagasi:

- `icons/` sisaldab rakenduste ikoone, paigutatud nagu [ikoonikomplekt](39-themes.md).
- `cursors/` sisaldab hiirekursoreid, paigutatud nagu kursorikomplekt.
- `screensaver/` sisaldab faili `screensaver.mp4`, mis käib ringiga, või varjutajat `screensaver.frag`, mida graafikakaart joonistab.
- `fonts/` sisaldab fonte riba, menüüde ja teavituste jaoks. `family`, fondi nimi, ja `file`, selle fail kaustas, valivad ühe: jaotise `[font]` all failis `shell.toml` teema puhul, millel on `colors.toml`, või jaotise `[shell.font]` all teema puhul, millel on `theme.toml`, mis sisaldab kogu teemat ja asendab faili `colors.toml`. Terminal säilitab fondi, mille inimesed valisid, välja arvatud juhul, kui failis `theme.toml` on jaotise `[terminal]` all `font`.

### Nende rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyle ise õpetada, kuidas seda malli abil teemastada. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi on selle seadistuse järgi, mille see loob, pluss laiend `.tpl`, ja kirjuta seadistus kohatäidetega `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletiga. Iga kord, kui teemat vahetad, luuakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, millest kopeerida. See loetleb kõik muutujad, mida saad kasutada, pluss muutjad `_strip` ja `_rgb` rakenduste jaoks, mis tahavad oma värve ilma märgita `#` või kümnendsüsteemi RGB kujul. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka selleks, et määrata ümber, kuidas sisseehitatud rakendust teemastatakse.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikku git serverisse, näiteks GitHubi. Siis saavad inimesed selle installida Omarchy menüüs (`Super + Space`) jaotise _Appearance > Theme > Install_ kaudu selle URL-iga.

Nimeta repo `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` saab teema kataloogi nimi, nii et selle jaoks kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osas võivad olla tähed, numbrid, `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, näiteks tühik, jutumärk või mitte-inglise tähemärk, lükatakse installimisel tagasi.

Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installivad kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site reposse](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema võib sisaldada

Kellegi teise teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab. Nii kohtleb Omarchy kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kaustas `~/.config/omarchy/themes`, võib sisaldada kõike, mida soovid. See on sinu masin ja sinu fail ning Omarchy rakendab seda kõike.
- **Teema, mis on installitud kellegi teise repost** käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis käivitaksid sinu masinas koodi.

Mis installitud teemast ära jäetakse ja miks:

| Fail | Miks see ära jäetakse |
| --- | --- |
| Kõik `.lua` failid | Teema fail `hyprland.lua` on Lua, mida sinu komposiitor sisselogimisel käivitab |
| Terminali seadistused (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali seadistus nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kui teemal ei ole faili `theme.toml`, töötab kõik muu täpselt nii, nagu teema autor kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad, eelvaated ning kõik ikoonid, kursorid, ekraanisäästja ja fondid säilivad kõik. Ainult see, mis ära jäeti, luuakse sinu masinas uuesti failist `colors.toml`. Nii et kui levitad teemat, ära ehita seda nende failide ümber. Pane sama välimus selle asemel faili `theme.toml` ja need töötavad kõigil, kes selle installivad.

Omarchy eristab kahte liiki selle järgi, kas teema sees on selle oma git repo, mille `omarchy theme install` kloonimisel maha jätab.

## Üks fail kogu teema jaoks

Fail `theme.toml` võib sisaldada kõike: värve, seda, kui läbipaistvad terminalid on, akende paigutust, vahesid, nurki, varje, animatsioone, tiitliribasid ja pildiraame, riba, menüüd ja paneele, hiirekursoreid ning logo jaotises About. Siis on selle kõrval ainult pildid ja vanemaid faile eiratakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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

Vaheta nende vahel käskudega `omarchy theme mode light` ja `omarchy theme mode dark`. [Kõik seadistused on loetletud siin](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
