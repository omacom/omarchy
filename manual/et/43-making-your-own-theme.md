# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle süda on üks värvifail, `colors.toml`, mille Omarchy muudab iga teema alla kuuluva rakenduse jaoks sobivateks konfiguratsioonideks. Kuni sinu teema on selle kausta sees, on see teemavaliku menüüs olemas.

Teema loomiseks on kolm viisi:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölauda, et näha menüüd ja paneele, ja veel kord, et näha ainult taustapilti, muuda ise mis tahes värvi või taustapilti ja vajuta _Apply theme_, kui see sulle meeldib. Märgi _A full theme_, et saada teema kõigega, mida üks teema sisaldada saab: hele ja tume, akna nurgad, vahed ja äärised, animatsioonid, läbipaistvad terminalid, menüüd, kursorid ja logod. _In this theme_ näitab, mis teemal olemas on, ja lisab selle, mis puudu on, nii et lihtne teema saab hiljem kasvada.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata kausta `/usr/share/omarchy/themes`), seejärel kohanda seda oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether laseb sul luua uue teema meeldiva GUI abil, et värvidega mängida ja taustu otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida colors.toml kujundab

Peamine fail, mida sul kohandada tuleb, on `colors.toml`. See määratleb värvikomplekti, mida kasutatakse konfiguratsioonide loomiseks järgmiste jaoks:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraani jagamise valija
- Klaviatuuri taustvalgustus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, sea faili `colors.toml` algusse `mode = "light"`. Siis seotakse see automaatselt kõigi rakenduste heleda režiimiga. (Toimib ka tühja faili nimega `light.mode` lisamine teema juurkausta.)

### Käivitus- ja sisselogimiskuva

Kuva, mis küsib käivitamisel draivi parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema värviga `accent` selle värvil `background`, kusjuures parooliväli on värviga `foreground` ja vale parool värviga `red`. Nende jaoks ei ole vaja midagi lisada, aga teema saab seda teha: `splash/unlock.png` asendab logo ja `splash/shutdown.png` väljalülituskuva ikooni. Kuni 320 korda 200 pikslit väikeseid pilte käsitletakse pikselkunstina ja suurendatakse täisarvuliste kordajatena; suuremad pildid renderdatakse sujuvalt täisresolutsioonis (kuni 1920 korda 1200 avamiseks ja 960 korda 540 väljalülitamiseks). Et üks pilt liiguks, lisa selle järgmised kaadrid selle kõrvale nimedega `unlock-2.png`, `unlock-3.png` jne (või `shutdown-2.png`), kuni 16 samas suuruses pilti: avamispilt mängib, kuni draiv avaneb, ja väljalülituspilt, kuni masin on väljas. Faili `unlock.png` või `preview-unlock.png` faili `colors.toml` kõrval ei kasutata. Apple Silicon Macidel säilitab draivi paroolikuva Omarchy vaikevälimuse, olenemata teemast.

### Käivitusheli

Teema saab sind sisselogimisel heliga tervitada. Lisa teema juurkausta umbes kahe sekundi pikkune fail `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis ületab kaks ja pool sekundit, lõigatakse ära. Käivitushelid on välja lülitatud, kuni lülitad need sisse jaotises _Appearance > Sounds > Startup_, mis mängib ka praeguse teema heli, et saaksid seda kuulda. Et seda uuesti kuulda, käivita `omarchy theme startup sound play`.

### Ikoonid, kursorid, ekraanisäästja ja fondid

Teema saab minna värvidest kaugemale ja tuua kaasa omaenda igast neist. Need kuvatakse, kuni sinu teema on sees, ja see, mille inimesed ise valisid, tuleb järgmise teemaga tagasi:

- Kaust `icons/` sisaldab rakenduste ikoone, mis on paigutatud nagu [ikoonikomplekt](39-themes.md). Et kasutada komplekti, mis Omarchyl juba olemas on, nimeta see hoopis failis `theme.toml`: `name = "Cutout"` jaotise `[icons]` all.
- Kaust `cursors/` sisaldab hiirekursoreid, mis on paigutatud nagu kursorikomplekt.
- Kaust `screensaver/` sisaldab faili `screensaver.mp4`, mis kordub, või varjutajat `screensaver.frag`, mille graafikakaart joonistab.
- Kaust `fonts/` sisaldab fonte riba, menüüde ja teavituste jaoks. `family`, fondi nimi, ja `file`, selle fail kaustas, valivad ühe: jaotise `[font]` all failis `shell.toml` teema puhul, millel on `colors.toml`, või jaotise `[shell.font]` all teema puhul, millel on `theme.toml`, mis sisaldab kogu teemat ja asendab faili `colors.toml`. Terminal säilitab fondi, mille inimesed valisid, välja arvatud juhul, kui failil `theme.toml` on jaotise `[terminal]` all `font`.

### Rakenduste kujundamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad õpetada Omarchyt seda ise kujundama malliga. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi on selle konfiguratsiooni järgi, mille see loob, pluss laiend `.tpl`, ja kirjuta konfiguratsioon kohatäidetega `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletiga. Iga kord, kui teemat vahetad, luuakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, millest kopeerida. See loetleb kõik muutujad, mida saad kasutada, pluss muutjad `_strip` ja `_rgb` rakenduste jaoks, mis soovivad oma värve ilma märgita `#` või kümnend-RGB kujul. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka sisseehitatud rakenduse kujundamise ümberkirjutamiseks.

### Teema levitamine

Teema jagamiseks pane see avalikku git-serverisse, näiteks GitHubi. Siis saavad inimesed selle installida selle URL-iga Omarchy menüüs (`Super + Space`) valiku _Appearance > Theme > Install_ kaudu.

Pane repositooriumile nimeks `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt nimena `[themename]`. Sellest `[themename]` saab teema katalooginimi, nii et selle jaoks kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osas võivad olla tähed, numbrid, `.`, `_`, `+` ja `-`.
- Suured tähed muudetakse sinu eest väikesteks.
- Kõik muu, nagu tühik, jutumärk või mitteinglise märk, lükatakse installimisel tagasi.

Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installivad kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site repositooriumile](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema sisaldada võib

Kellegi teise teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab. Nii kohtleb Omarchy kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kausta `~/.config/omarchy/themes`, võib sisaldada kõike, mida soovid. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõike.
- **Teema, mis on installitud kellegi teise repositooriumist** käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis käivitaksid sinu masinas koodi.

Mis installitud teemast ära jäetakse ja miks:

| Fail | Miks see ära jäetakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab |
| Terminali konfiguratsioonid (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali konfiguratsioon nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kui teemal ei ole faili `theme.toml`, töötab kõik muu täpselt nii, nagu teema autor selle kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad, eelvaated ning kõik ikoonid, kursorid, ekraanisäästja ja fondid säilivad. Ainult see, mis ära jäeti, luuakse sinu masinas uuesti failist `colors.toml`. Nii et kui levitad teemat, ära ehita seda nende failide ümber. Pane sama välimus hoopis faili `theme.toml` ja see töötab kõigil, kes selle installivad.

Omarchy eristab kahte liiki selle järgi, kas teema sees on selle oma git-repositoorium, mille `omarchy theme install` kloonimisel maha jätab.

## Üks fail kogu teema jaoks

Fail `theme.toml` võib sisaldada kõike: värve, seda, kui läbipaistvad terminalid on, akende paigutust, vahesid, nurki, varje, animatsioone, tiitliribasid ja pildiraame, riba, menüüd ja paneele, hiirekursoreid ning logo jaotises About. See saab ka korraldada riba, dokki ja ikoone töölaual ning sinu omad on tagasi, kui vahetad teisele teemale. Siis asuvad ainult pildid selle kõrval ja vanemaid faile ignoreeritakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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
