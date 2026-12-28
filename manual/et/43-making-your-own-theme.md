# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle südameks on üks värvide fail `colors.toml`, mille Omarchy muudab sobivateks konfiguratsioonideks iga rakenduse jaoks, mida see teemastab. Kuni sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Selle loomiseks on kolm viisi:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölauda, et näha menüüd ja paneele, ja uuesti, et näha ainult taustapilti, muuda ise mis tahes värvi või taustapilti ja vajuta _Apply theme_, kui see sulle meeldib. Märgi _A full theme_, et saada teema kõige sellega, mida üks teema sisaldada saab: hele ja tume režiim, akna nurgad, vahed ja äärised, animatsioonid, läbipaistvad terminalid, menüüd, kursorid ja logod. _In this theme_ näitab, mis teemal olemas on, ja lisab selle, mis puudu on, nii et lihtne teema saab hiljem kasvada.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata kausta `/usr/share/omarchy/themes`), seejärel kohanda seda oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether võimaldab sul luua uue teema armsa graafilise kasutajaliidese abil, et värvidega mängida ja taustu otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida colors.toml teemastab

Peamine fail, mida sul tuleb kohandada, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse konfiguratsioonide genereerimiseks järgmiste jaoks:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muud Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraanijagamise valija
- Klaviatuuri taustvalgustus
- Mitmed tehisintellekti tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, pane oma faili `colors.toml` algusesse `mode = "light"`. Siis seotakse see automaatselt kõigi rakenduste heleda režiimiga. (Töötab ka tühja faili nimega `light.mode` lisamine oma teema juurkausta.)

### Käivitus- ja sisselogimiskuva

Kuva, mis küsib käivitamisel ketta parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema värviga `accent` selle taustal `background`, parooliväljaga värvis `foreground` ja värviga `red` vale parooli korral. Nende jaoks ei ole vaja midagi lisada, aga teema võib: fail `splash/unlock.png` asendab logo ja fail `splash/shutdown.png` väljalülituskuva ikooni. Joonista need pikslikunstina, mille suurus on kuni 320 korda 200 pikslit ja 16 värvi. Suuremad kahandatakse sellele suurusele. Faili `unlock.png` või `preview-unlock.png` faili `colors.toml` kõrval ei kasutata. Apple Silicon Macidel säilitab ketta parooli kuva Omarchy vaikimisi välimuse olenemata teemast.

### Käivitusheli

Teema võib sind sisselogimisel heliga tervitada. Lisa oma teema juurkausta umbes kahe sekundi pikkune fail `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis ületab kaht ja poolt sekundit, lõigatakse ära. Käivitushelid on välja lülitatud, kuni lülitad need sisse kohas _Appearance > Sounds > Startup_, mis esitab ka praeguse teema heli, et saaksid seda kuulda. Selle uuesti kuulmiseks käivita `omarchy theme startup sound play`.

### Ikoonid, kursorid, ekraanisäästja ja fondid

Teema võib minna värvidest kaugemale ja tuua kaasa igaüht neist oma versiooni. Need kuvatakse, kuni sinu teema on aktiivne, ja see, mille inimesed ise valisid, tuleb järgmise teemaga tagasi:

- `icons/` sisaldab rakenduste ikoone, mis on paigutatud nagu [ikoonikomplekt](39-themes.md).
- `cursors/` sisaldab hiirekursoreid, mis on paigutatud nagu kursorikomplekt.
- `screensaver/` sisaldab korduvalt esitatavat faili `screensaver.mp4` või varjutajat `screensaver.frag`, mida graafikakaart joonistab.
- `fonts/` sisaldab fonte riba, menüüde ja teavituste jaoks. `family` ehk fondi nimi ja `file` ehk selle fail kaustas valivad ühe: teema puhul, millel on `colors.toml`, jaotise `[font]` all failis `shell.toml`, või teema puhul, millel on `theme.toml`, jaotise `[shell.font]` all; `theme.toml` sisaldab kogu teemat ja asendab faili `colors.toml`. Terminal säilitab fondi, mille inimesed valisid.

### Nende rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyle ise malli abil õpetada, kuidas seda teemastada. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi on selle konfiguratsiooni järgi, mida see genereerib, pluss laiend `.tpl`, ja kirjuta konfiguratsioon, kasutades kohatäidetena `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletti. Iga kord, kui teemat vahetad, genereeritakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, millest kopeerida. See loetleb iga muutuja, mida kasutada saad, pluss modifikaatorid `_strip` ja `_rgb` rakenduste jaoks, mis soovivad oma värve ilma märgita `#` või kümnendarvulise RGB-na. Sinu mallidel on Omarchy enda mallide ees prioriteet, nii et saad seda kasutada ka sisseehitatud rakenduse teemastamise ülekirjutamiseks.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikku giti serverisse, näiteks GitHubi. Seejärel saavad inimesed selle installida Omarchy menüüs (`Super + Space`) valiku _Appearance > Theme > Install_ kaudu, kasutades seda URL-i.

Nimeta repo `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` saab teema kataloogi nimi, nii et selle jaoks kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid, `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, näiteks tühik, jutumärk või mitte-inglise märk, lükatakse installimisel tagasi.

Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installivad kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site reposse](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema sisaldada võib

Kellegi teise teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab. Nii et Omarchy kohtleb kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kausta `~/.config/omarchy/themes`, võib sisaldada mida iganes soovid. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõik.
- **Kellegi teise repost käsuga `omarchy theme install` installitud teema** säilitab kõik, mis on värv, ja kaotab need üksikud failid, mis käivitaksid sinu masinas koodi.

Mis installitud teemast eemaldatakse ja miks:

| Fail | Miks see eemaldatakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema fail `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab |
| Terminali konfiguratsioonid (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali konfiguratsioon nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kui teemal ei ole faili `theme.toml`, töötab kõik muu endiselt täpselt nii, nagu teema autor kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad, eelvaated ning kõik ikoonid, kursorid, ekraanisäästja ja fondid säilitatakse. Ainult eemaldatu genereeritakse sinu masinas failist `colors.toml` uuesti. Nii et kui levitad teemat, ära ehita seda nende failide ümber. Pane sama välimus selle asemel faili `theme.toml` ja see töötab kõigi jaoks, kes selle installivad.

Omarchy eristab kahte liiki selle järgi, kas teema sees on selle oma giti repo, mille `omarchy theme install` kloonimisel maha jätab.

## Üks fail kogu teema jaoks

Fail `theme.toml` võib sisaldada kõike: värve, seda, kui läbipaistvad terminalid on, akende paigutust, vahesid, nurki, varje, animatsioone, tiitliribasid ja pildiraame, riba, menüüd ja paneele, hiirekursoreid ning logo jaotises About. Siis on selle kõrval ainult pildid ja vanemaid faile ignoreeritakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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

Vaheta nende vahel käskudega `omarchy theme mode light` ja `omarchy theme mode dark`. [Iga säte on loetletud siin](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
