# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle südameks on üks värvide fail `colors.toml`, millest Omarchy teeb sobivad seadistused iga rakenduse jaoks, mida see teemastab. Kuni sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Teema loomiseks on kolm võimalust:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Lülita seda akende, menüü ja paneelide ning ainult taustapildi vahel, muuda ise mis tahes värvi või taustapilti ja vajuta _Apply theme_, kui oled rahul. Vali _Full theme_, et saada teema kõige sellega, mida üks teema sisaldada saab: hele ja tume režiim, akna nurgad, vahed ja äärised, animatsioonid, läbipaistvad terminalid, menüüd, kursorid ja logod. _Add to this theme_ lisab selle, mis teemal puudu on, nii et lihtne teema saab hiljem kasvada.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata kausta `/usr/share/omarchy/themes`) ja siis kohanda seda oma rõõmuks.
- **Aetheriga.** Kaasas olev rakendus Aether laseb sul luua uue teema toreda graafilise liidese abil, kus saad värvidega mängida ja taustapilte otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida colors.toml teemastab

Peamine fail, mida pead kohandama, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse seadistuste loomiseks järgmistele:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraanijagamise valija
- Klaviatuuri taustvalgustus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimiga teemat, pane oma `colors.toml` faili algusesse `mode = "light"`. Siis seotakse see automaatselt kõigi rakenduste heleda režiimiga. (Töötab ka tühja faili nimega `light.mode` lisamine teema juurkausta.)

### Alglaadimis- ja sisselogimiskuva

Kuva, mis küsib alglaadimisel draivi parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema `accent` värviga selle `background` taustal, kusjuures parooliväli on `foreground` värviga ja vale parooli korral `red` värviga. Nende jaoks ei pea midagi lisaks kaasa panema, aga teema saab seda teha: `splash/unlock.png` asendab logo ja `splash/shutdown.png` väljalülitamiskuva ikooni. Kuni 320 korda 200 pikslit väikesed pildid loetakse pikslikunstiks ja neid suurendatakse täisarvuliste sammudega; suuremad pildid renderdatakse sujuvalt täisresolutsioonis (lukust avamiseks kuni 1920 korda 1200 ja väljalülitamiseks kuni 960 korda 540). Et pilt liiguks, lisa selle kõrvale järgmised kaadrid nimedega `unlock-2.png`, `unlock-3.png` ja nii edasi (või `shutdown-2.png`), kuni 16 sama suurusega kaadrit: lukust avamise pilt mängib, kuni draiv avaneb, ja väljalülitamise pilt seni, kuni masin on välja lülitatud. Fail `unlock.png` või `preview-unlock.png` faili `colors.toml` kõrval ei ole kasutuses. Apple Silicon Macidel säilitab draivi parooli kuva Omarchy vaikevälimuse, olenemata teemast.

### Käivituse heli

Teema saab sind sisselogimisel heliga tervitada. Lisa oma teema juurkausta umbes kahe sekundi pikkune `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis ületab kaht ja poolt sekundit, lõigatakse ära. Käivituse helid on välja lülitatud, kuni lülitad need sisse jaotises _Appearance > Sounds > Startup_, kus mängitakse ka praeguse teema heli, et saaksid seda kuulda. Et seda uuesti kuulda, käivita `omarchy theme startup sound play`.

### Ikoonid, kursorid, ekraanisäästja ja fondid

Teema võib minna värvidest kaugemale ja tuua igaüht neist kaasa oma versiooni. Need kuvatakse, kuni sinu teema on sees, ja see, mille inimesed ise valisid, tuleb järgmise teemaga tagasi:

- `icons/` sisaldab rakenduste ikoone, mis on paigutatud nagu [ikoonikomplekt](39-themes.md). Et kasutada komplekti, mis Omarchyl juba olemas on, nimeta see selle asemel failis `theme.toml`: `name = "Cutout"` jaotise `[icons]` all. Kui on mõlemad, lähevad sinu ikoonid selle komplekti peale.
- `cursors/` sisaldab hiirekursoreid, mis on paigutatud nagu kursorikomplekt.
- `screensaver/` sisaldab faili `screensaver.mp4`, mis käib ringiga, või varjundajat `screensaver.frag`, mille graafikakaart joonistab.
- `fonts/` sisaldab fonte riba, menüüde ja teavituste jaoks. `family`, fondi nimi, ja `file`, selle fail kaustas, valivad ühe: jaotise `[font]` all failis `shell.toml` teema puhul, millel on `colors.toml`, või jaotise `[shell.font]` all teema puhul, millel on `theme.toml`, mis sisaldab kogu teemat ja asendab faili `colors.toml`. Terminal säilitab fondi, mille inimesed valisid, välja arvatud juhul, kui failis `theme.toml` on jaotise `[terminal]` all `font`.

### Selliste rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyt õpetada seda ise teemastama malli abil. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi on selle seadistuse nimi, mida see loob, pluss laiend `.tpl`, ja kirjuta seadistus kohtäitjatega `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletiga. Iga kord, kui teemat vahetad, luuakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud `alacritty.toml.tpl.sample`, millest kopeerida. See loetleb kõik muutujad, mida saad kasutada, pluss modifikaatorid `_strip` ja `_rgb` rakenduste jaoks, mis tahavad oma värve ilma `#`-märgita või kümnendarvulise RGB-na. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka selleks, et muuta, kuidas sisseehitatud rakendust teemastatakse.

### Oma teema levitamine

Et oma teemat jagada, pane see avalikule git-serverile, nagu GitHub. Siis saavad inimesed selle installida Omarchy menüüs (_Super + Space_) valiku _Appearance > Theme > Install_ kaudu selle URL-iga.

Nimeta repo `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt nimega `[themename]`. Sellest `[themename]` saab teema kataloogi nimi, nii et sellele kehtivad reeglid:

- See peab algama tähe, numbri või alakriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid ning märke `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, nagu tühik, jutumärk või mitte-inglise märk, lükatakse installimisel tagasi.

Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installuvad kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site reposse](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema sisaldada võib

Kellegi teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab. Nii et Omarchy kohtleb kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kausta `~/.config/omarchy/themes`, võib sisaldada mida iganes soovid. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõike.
- **Teema, mis on installitud kellegi teise repost** käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis sinu masinas koodi käivitaksid.

Mis installitud teemast ära jäetakse ja miks:

| Fail | Miks see ära jäetakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab |
| Terminali seadistused (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali seadistus nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kui teemal ei ole faili `theme.toml`, töötab kõik muu täpselt nii, nagu teema autor kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustapildid, eelvaated ning kõik ikoonid, kursorid, ekraanisäästja ja fondid säilivad. Ainult see, mis ära jäeti, luuakse sinu masinas uuesti failist `colors.toml`. Nii et kui levitad teemat, ära ehita seda nende failide ümber. Pane samad välimused selle asemel faili `theme.toml` ja need töötavad kõigil, kes selle installivad.

Omarchy eristab kahte liiki selle järgi, kas teemal on sees oma git-repo, mille `omarchy theme install` kloonimisel maha jätab.

## Üks fail kogu teema jaoks

`theme.toml` võib sisaldada kõike: värve, seda, kui läbipaistvad terminalid on, akende paigutust, vahesid, nurki, varje, animatsioone, tiitliribasid ja pildiraame, riba, menüüd ja paneele, hiirekursoreid ning logo jaotises About. See saab paigutada ka riba, doki ja ikoonid töölauale ning sinu omad on tagasi, kui vahetad teisele teemale. Siis asuvad ainult pildid selle kõrval ja vanemaid faile eiratakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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
