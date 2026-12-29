# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle süda on üks värvide fail `colors.toml`, mille Omarchy muudab sobivateks seadistusteks iga rakenduse jaoks, mida see teemastab. Kuni sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Selle tegemiseks on kolm viisi:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölauda, et näha menüüd ja paneele, ja uuesti, et näha ainult taustapilti, muuda ise mis tahes värvi või taustapilti ja vajuta _Apply theme_, kui see sulle meeldib. Märgi _A full theme_, et saada teema koos kõigega, mida üks teema sisaldada saab: hele ja tume, akna nurgad, vahed ja äärised, animatsioonid, läbipaistvad terminalid, menüüd, kursorid ja logod. _In this theme_ näitab, mis teemal olemas on, ja lisab selle, mis puudu on, nii et lihtne teema saab hiljem kasvada.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata kausta `/usr/share/omarchy/themes`), seejärel kohanda seda oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether laseb sul luua uue teema meeldiva GUI abil, et värvidega mängida ja taustu otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida `colors.toml` teemastab

Peamine fail, mida kohandama pead, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse seadistuste genereerimiseks järgmistele:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraani jagamise valija
- Klaviatuuri taustvalgus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, määra oma faili `colors.toml` alguses `mode = "light"`. Siis seotakse see automaatselt kõigi rakenduste heleda režiimiga. (Ka tühja faili nimega `light.mode` panemine oma teema juurkausta toimib.)

### Käivitus- ja sisselogimiskuva

Kuva, mis küsib käivitamisel ketta parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema värviga `accent` selle taustale `background`, kusjuures parooliväli on värviga `foreground` ja vale parooli korral `red`. Nende jaoks ei pea midagi lisaks kaasa panema, aga teema võib: fail `splash/unlock.png` astub logo asemele ja `splash/shutdown.png` väljalülituskuva ikooni asemele. Kuni 320 korda 200 pikslit väikseid pilte käsitletakse pikslikunstina ja suurendatakse täissammudega; suuremad pildid renderdatakse sujuvalt täisresolutsioonis (avamiseks kuni 1920 korda 1200 ja väljalülitamiseks kuni 960 korda 540). Faili `colors.toml` kõrval olev `unlock.png` või `preview-unlock.png` ei lähe kasutusse. Apple Siliconiga Macidel säilitab ketta parooli kuva Omarchy vaikevälimuse, olgu teema milline tahes.

### Käivitusheli

Teema saab sind sisselogimisel heliga tervitada. Lisa oma teema juurkausta umbes kahe sekundi pikkune fail `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis ületab kaht ja poolt sekundit, lõigatakse ära. Käivitushelid on välja lülitatud, kuni lülitad need sisse jaotises _Appearance > Sounds > Startup_, mis mängib ka praeguse teema heli, et saaksid seda kuulda. Selle uuesti kuulamiseks käivita `omarchy theme startup sound play`.

### Ikoonid, kursorid, ekraanisäästja ja fondid

Teema saab minna värvidest kaugemale ja tuua kaasa igaüht neist oma. Need on näha, kuni sinu teema on kasutusel, ja see, mille inimesed ise valinud olid, tuleb järgmise teemaga tagasi:

- Kaustas `icons/` on rakenduste ikoonid, paigutatud nagu [ikoonikomplekt](39-themes.md).
- Kaustas `cursors/` on hiirekursorid, paigutatud nagu kursorikomplekt.
- Kaustas `screensaver/` on korduvalt mängiv `screensaver.mp4` või graafikakaardi joonistatav varjutaja `screensaver.frag`.
- Kaustas `fonts/` on riba, menüüde ja teavituste fondid. `family`, fondi nimi, ja `file`, selle fail kaustas, valivad ühe: teema puhul, millel on `colors.toml`, jaotise `[font]` all failis `shell.toml`, või teema puhul, millel on `theme.toml`, jaotise `[shell.font]` all; `theme.toml` sisaldab kogu teemat ja võtab `colors.toml` koha üle. Terminal säilitab inimeste valitud fondi, välja arvatud juhul, kui failis `theme.toml` on jaotise `[terminal]` all `font`.

### Nende rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyle malliga ise õpetada, kuidas seda teemastada. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi on selle seadistuse järgi, mille see genereerib, pluss laiend `.tpl`, ja kirjuta seadistus, kasutades kohahoidjatena `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletti. Iga kord, kui teemat vahetad, genereeritakse fail selle teema värvidega uuesti.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, millelt kopeerida. See loetleb iga muutuja, mida kasutada saad, pluss modifikaatorid `_strip` ja `_rgb` rakenduste jaoks, mis tahavad oma värve ilma `#`-ta või kümnendarvulise RGB-na. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka selleks, et alistada, kuidas sisseehitatud rakendust teemastatakse.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikku git-serverisse, näiteks GitHubi. Siis saavad inimesed selle selle URL-iga installida Omarchy menüüs (`Super + Space`) jaotise _Appearance > Theme > Install_ kaudu.

Anna hoidlale nimeks `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` saab teema kataloogi nimi, nii et sellele kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid, `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, nagu tühik, jutumärk või mitteinglise märk, lükatakse installimisel tagasi.

Nii installivad `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [hoidlasse omarchy-site](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema sisaldada võib

Kellegi teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab. Nii kohtleb Omarchy neid kahte liiki teemasid erinevalt:

- **Teema, mille ise kirjutad** kaustas `~/.config/omarchy/themes`, võib sisaldada mida tahes. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõik.
- **Teema, mis on installitud kellegi teise hoidlast** käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis sinu masinas koodi käivitaksid.

Mis installitud teemast ära jäetakse ja miks:

| Fail | Miks see ära jäetakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema fail `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab |
| Terminali seadistused (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali seadistus nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kui teemal ei ole faili `theme.toml`, töötab kõik muu endiselt täpselt nii, nagu teema autor kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad, eelvaated ning kõik ikoonid, kursorid, ekraanisäästja ja fondid säilivad. Ainult see, mis ära jäeti, genereeritakse sinu masinas uuesti failist `colors.toml`. Nii et kui levitad teemat, ära ehita seda nende failide ümber. Pane sama välimus selle asemel faili `theme.toml` ja see töötab kõigile, kes selle installivad.

Omarchy eristab neid kahte liiki selle järgi, kas teema sees on selle oma git-hoidla, mille `omarchy theme install` kloonimisel maha jätab.

## Üks fail kogu teema jaoks

Fail `theme.toml` võib sisaldada kõike: värve, seda, kui läbipaistvad terminalid on, akende paigutust, vahesid, nurki, varje, animatsioone, tiitliribasid ja pildiraame, riba, menüüd ja paneele, hiirekursoreid ning jaotises About olevat logo. See saab korraldada ka riba, dokki ja töölaual olevaid ikoone ning sinu omad on tagasi, kui vahetad teisele teemale. Siis on selle kõrval ainult pildid ja vanemaid faile eiratakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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

Vaheta nende vahel käskudega `omarchy theme mode light` ja `omarchy theme mode dark`. [Iga seadistus on loetletud siin](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
