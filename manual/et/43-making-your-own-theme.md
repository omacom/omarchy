# Oma teema loomine

Teema on kaust kaustas `~/.config/omarchy/themes`. Selle süda on üks värvifail `colors.toml`, millest Omarchy teeb iga teema alla kuuluva rakenduse jaoks sobivad seadistused. Kuni sinu teema on selles kaustas, on see teemavaliku menüüs sees.

Selle tegemiseks on kolm viisi:

- **Agendiga.** Vali agentide paneelis _Vibe Studios > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölaual, et näha menüüd ja paneele, ja uuesti, et näha ainult taustapilti, muuda ise mis tahes värvi või taustapilti ja vajuta _Apply theme_, kui see sulle meeldib. Märgi _A full theme_, et saada teema koos kõigega, mida üks teema sisaldada saab: hele ja tume režiim, akna nurgad, vahed ja äärised, animatsioonid, läbipaistvad terminalid, menüüd, kursorid ja logod. _In this theme_ näitab, mis teemal olemas on, ja lisab selle, mis puudu on, nii et lihtne teema saab hiljem kasvada.
- **Käsitsi.** Võta aluseks üks olemasolevatest teemadest (vaata kausta `/usr/share/omarchy/themes`), seejärel kohanda seda oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether võimaldab sul luua uue teema, kasutades mõnusat GUI-d, et värvidega mängida ja taustu otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida colors.toml kujundab

Peamine fail, mida sul tuleb kohandada, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse seadistuste loomiseks järgmistele:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraanijagamise valija
- Klaviatuuri taustvalgus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimiga teemat, pane oma faili `colors.toml` algusesse `mode = "light"`. Siis seotakse see automaatselt kõigi rakenduste heleda režiimiga. (Töötab ka tühja faili `light.mode` lisamine sinu teema juurkausta.)

### Käivitus- ja sisselogimiskuvad

Kuva, mis küsib käivitamisel ketta parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema värviga `accent` selle värvi `background` taustale, kusjuures parooliväli on värviga `foreground` ja vale parooli korral värviga `red`. Nende jaoks ei ole vaja midagi lisaks kaasa panna, kuid teema saab seda teha: `splash/unlock.png` asendab logo ja `splash/shutdown.png` väljalülituskuva ikooni. Joonista need pikslikunstina, mille suurus on kuni 320 korda 200 pikslit ja milles on 16 värvi. Suuremad vähendatakse sellele suurusele. Faili `colors.toml` kõrval olev `unlock.png` või `preview-unlock.png` ei ole kasutusel. Apple Silicon Macidel säilitab ketta parooli kuva Omarchy vaikevälimuse, olenemata teemast.

### Käivitusheli

Teema saab sind sisselogimisel heliga tervitada. Lisa oma teema juurkausta umbes kahe sekundi pikkune fail `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis ületab kahte ja poolt sekundit, lõigatakse ära. Käivitushelid on välja lülitatud, kuni lülitad need sisse jaotises _Appearance > Sounds > Startup_, kus mängitakse ka praeguse teema heli, et saaksid seda kuulda. Selle uuesti kuulmiseks käivita `omarchy theme startup sound play`.

### Ikoonid, kursorid, ekraanisäästja ja fondid

Teema saab minna värvidest kaugemale ja tuua kaasa omaenda igast neist. Need näitavad end, kuni sinu teema on sees, ja see, mille inimesed ise valisid, tuleb järgmise teemaga tagasi:

- `icons/` sisaldab rakenduste ikoone, mis on paigutatud nagu [ikoonikomplekt](39-themes.md).
- `cursors/` sisaldab hiirekursoreid, mis on paigutatud nagu kursorikomplekt.
- `screensaver/` sisaldab korduvat faili `screensaver.mp4` või varjutajat `screensaver.frag`, mille graafikakaart joonistab.
- `fonts/` sisaldab fonte riba, menüüde ja teavituste jaoks. `family`, fondi nimi, ja `file`, selle fail kaustas, valivad ühe: jaotise `[font]` all failis `shell.toml` teema puhul, millel on `colors.toml`, või jaotise `[shell.font]` all teema puhul, millel on `theme.toml`, mis sisaldab kogu teemat ja asendab faili `colors.toml`. Terminal säilitab fondi, mille inimesed valisid.

### Rakenduste kujundamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad õpetada Omarchyt seda malliga ise kujundama. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi on selle seadistuse järgi, mille see loob, pluss laiend `.tpl`, ja kirjuta seadistus kohatäidetega `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletiga. Iga kord, kui teemat vahetad, luuakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, millest kopeerida. See loetleb iga muutuja, mida kasutada saad, pluss modifikaatorid `_strip` ja `_rgb` rakenduste jaoks, mis soovivad oma värve ilma märgita `#` või kümnendarvulise RGB-na. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka selleks, et muuta, kuidas sisseehitatud rakendust kujundatakse.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikule git-serverile, näiteks GitHubi. Siis saavad inimesed selle installida, kasutades Omarchy menüüs valikut _Appearance > Theme > Install_ (`Super + Space`) selle URL-iga.

Nimeta repositoorium `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt nimega `[themename]`. Sellest nimest `[themename]` saab teema katalooginimi, nii et selle jaoks kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänu võib sisaldada tähti, numbreid, märke `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, näiteks tühik, jutumärk või mitteinglise märk, lükatakse installimisel tagasi.

Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installivad kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site repositooriumile](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema sisaldada võib

Kellegi teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab. Nii kohtleb Omarchy neid kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kausta `~/.config/omarchy/themes`, võib sisaldada kõike, mis sulle meeldib. See on sinu masin ja sinu fail ning Omarchy rakendab seda kõike.
- **Teema, mis on installitud kellegi teise repositooriumist** käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis käivitaksid sinu masinas koodi.

Mis installitud teemast ära jäetakse ja miks:

| Fail | Miks see ära jäetakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab |
| Terminali seadistused (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali seadistus nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kui teemal ei ole faili `theme.toml`, töötab kõik muu täpselt nii, nagu teema autor kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad, eelvaated ning kõik ikoonid, kursorid, ekraanisäästja ja fondid säilivad kõik. Ainult see, mis ära jäeti, luuakse sinu masinas uuesti failist `colors.toml`. Nii et kui levitad teemat, ära ehita seda nende failide ümber. Pane sama välimus selle asemel faili `theme.toml` ja need töötavad kõigil, kes selle installivad.

Omarchy eristab neid kahte liiki selle järgi, kas teemal on sees oma git-repositoorium, mille `omarchy theme install` selle kloonimisel järele jätab.

## Üks fail kogu teema jaoks

Fail `theme.toml` võib sisaldada kõike: värve, seda, kui läbipaistvad terminalid on, akende paigutust, vahesid, nurki, varje ja animatsioone, riba, menüüd ja paneele, hiirekursoreid ning jaotises About olevat logo. Siis on ainult pildid selle kõrval ja vanemad failid jäetakse tähelepanuta. See võib sisaldada ka teema heledat ja tumedat versiooni:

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

Lülitu nende vahel käskudega `omarchy theme mode light` ja `omarchy theme mode dark`. [Kõik seaded on loetletud siin](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
