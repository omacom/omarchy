# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle südameks on üks värvifail `colors.toml`, mille Omarchy muudab sobivateks seadistusteks iga rakenduse jaoks, mida see teemastab. Kuni sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Teema loomiseks on kolm võimalust:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Teema_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölaual, et näha menüüd ja paneele, ja uuesti, et näha ainult taustapilti, muuda ise mis tahes värvi või taustapilti ja vajuta _Rakenda teema_, kui oled rahul. Märgi _Täielik teema_, et saada teema, milles on kõik, mida teema sisaldada saab: hele ja tume režiim, akna nurgad, vahed ja äärised, animatsioonid, läbipaistvad terminalid, menüüd, kursorid ja logod. _Selles teemas_ näitab, mis teemal olemas on, ja lisab puuduva, nii et lihtne teema saab hiljem kasvada.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata kausta `/usr/share/omarchy/themes`) ja kohanda seda siis oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether laseb sul luua uue teema meeldiva graafilise kasutajaliidese abil, kus saad värvidega mängida ja taustapilte otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida colors.toml teemastab

Peamine fail, mida sul kohandada tuleb, on `colors.toml`. See määratleb värvikomplekti, mille põhjal luuakse seadistused järgmistele:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustusekraan) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraani jagamise valija
- Klaviatuuri taustvalgus
- Mitmed tehisintellekti tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, määra faili `colors.toml` alguses `mode = "light"`. Siis seotakse see kõigi rakenduste jaoks automaatselt heleda režiimiga. (Töötab ka see, kui paned teema juurkausta tühja faili nimega `light.mode`.)

### Käivitus- ja sisselogimisekraanid

Ekraan, mis küsib käivitamisel ketta parooli, ja sisselogimisekraan joonistavad Omarchy logo sinu teema värviga `accent` selle taustal `background`, kusjuures parooliväli on värviga `foreground` ja vale parooli korral `red`. Nende jaoks ei ole vaja midagi lisada ning teema faili `unlock.png` ega `preview-unlock.png` ei kasutata. Apple Siliconiga Macidel säilitab ketta parooli ekraan Omarchy vaikimisi välimuse, olenemata teemast.

### Käivitusheli

Teema võib sind sisselogimisel heliga tervitada. Lisa teema juurkausta umbes kahe sekundi pikkune fail `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis ületab kaht ja poolt sekundit, lõigatakse ära. Käivitushelid on välja lülitatud, kuni lülitad need sisse jaotises _Välimus > Helid > Käivitus_, kus mängitakse ka praeguse teema heli, et saaksid seda kuulda. Selle uuesti kuulmiseks käivita `omarchy theme startup sound play`.

### Ikoonid, kursorid, ekraanisäästja ja fondid

Teema võib minna värvidest kaugemale ja tuua igaüht neist kaasa oma variandi. Need on nähtavad, kuni sinu teema on kasutusel, ja see, mille inimesed ise valisid, tuleb järgmise teemaga tagasi:

- `icons/` sisaldab rakenduste ikoone, mis on paigutatud nagu [ikoonikomplekt](39-themes.md).
- `cursors/` sisaldab hiirekursoreid, mis on paigutatud nagu kursorikomplekt.
- `screensaver/` sisaldab korduvalt mängivat faili `screensaver.mp4` või varjutajat `screensaver.frag`, mida graafikakaart joonistab.
- `fonts/` sisaldab fonte riba, menüüde ja teavituste jaoks. Fondi valivad `family`, fondi nimi, ja `file`, selle fail kaustas: `colors.toml` failiga teema puhul jaotises `[font]` failis `shell.toml` või `theme.toml` failiga teema puhul jaotises `[shell.font]`; `theme.toml` sisaldab kogu teemat ja asendab faili `colors.toml`. Terminal säilitab fondi, mille inimesed ise valisid.

### Nende rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyt õpetada seda malliga ise teemastama. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi on selle seadistuse nimi, mida see loob, koos laiendiga `.tpl`, ja kirjuta seadistus kohatäidetega `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ning ülejäänud värvipaletiga. Iga kord, kui teemat vahetad, luuakse fail selle teema värvidega uuesti.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, millelt saad eeskuju võtta. See loetleb kõik muutujad, mida kasutada saad, ning lisaks modifikaatorid `_strip` ja `_rgb` rakenduste jaoks, mis tahavad oma värve ilma `#` märgita või kümnendsüsteemi RGB kujul. Sinu mallid on Omarchy enda mallidest tähtsamad, nii et saad seda kasutada ka sisseehitatud rakenduse teemastamise ülekirjutamiseks.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikku giti serverisse, näiteks GitHubi. Siis saavad inimesed selle selle URL-i abil installida Omarchy menüüs (`Super + Space`) valiku _Välimus > Teema > Installi_ kaudu.

Nimeta repo `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` osast saab teema kataloogi nimi, nii et sellele kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid, `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, näiteks tühik, jutumärk või mitteinglise märk, lükatakse installimisel tagasi.

Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installitakse kõik probleemideta.

Saad oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site reposse](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema sisaldada võib

Kellegi teise teema installimine peaks muutma seda, kuidas su töölaud välja näeb, mitte kunagi seda, mida see käivitab. Seetõttu käsitleb Omarchy kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kausta `~/.config/omarchy/themes`, võib sisaldada mida tahes. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõike.
- **Kellegi teise repost installitud teema**, mis installitakse käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis käivitaksid sinu masinas koodi.

Mis installitud teemast eemaldatakse ja miks:

| Fail | Miks see eemaldatakse |
| --- | --- |
| Iga `.lua` fail | Teema fail `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab |
| Terminali seadistusfailid (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali seadistusfail nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kui teemal ei ole faili `theme.toml`, töötab kõik muu täpselt nii, nagu teema autor selle kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustapildid, eelvaated ning kõik ikoonid, kursorid, ekraanisäästja ja fondid säilivad. Ainult eemaldatu luuakse sinu masinas faili `colors.toml` põhjal uuesti. Nii et kui levitad teemat, ära ehita seda nende failide ümber. Pane sama välimus selle asemel faili `theme.toml` ja need töötavad kõigil, kes selle installivad.

Omarchy eristab kahte liiki selle järgi, kas teema sees on selle oma giti repo, mille `omarchy theme install` kloonimisel sinna järele jätab.

## Üks fail kogu teema jaoks

Fail `theme.toml` võib sisaldada kõike: värve, terminalide läbipaistvust, akende paigutust, vahesid, nurki, varje ja animatsioone, riba, menüüd ja paneele, hiirekursoreid ning jaotises About olevat logo. Siis asuvad selle kõrval ainult pildid ja vanemaid faile eiratakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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
