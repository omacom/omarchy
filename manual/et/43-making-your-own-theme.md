# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle südameks on üks värvide fail, `colors.toml`, millest Omarchy teeb sobivad seadistused igale rakendusele, mida ta teemastab. Kuni sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Selle loomiseks on kolm võimalust:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölaual, et näha menüüd ja paneele, ja uuesti, et näha ainult taustapilti, muuda ise mis tahes värvi või taustapilti ja vajuta _Apply theme_, kui see sulle meeldib. Märgi _A full theme_, et saada teema koos kõigega, mida üks teema võib sisaldada: hele ja tume, akna nurgad, vahed ja äärised, animatsioonid, läbipaistvad terminalid, menüüd, kursorid ja logod. _In this theme_ näitab, mis teemal olemas on, ja lisab selle, mis puudu on, nii et lihtne teema saab hiljem kasvada.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata kausta `/usr/share/omarchy/themes`), seejärel kohanda seda oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether võimaldab sul luua uue teema armsa GUI abil, et värvidega mängida ja taustu otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida colors.toml teemastab

Peamine fail, mida pead kohandama, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse seadistuste loomiseks järgmistele:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromium brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraanijagamise valija
- Klaviatuuri taustvalgustus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, määra `colors.toml` faili alguses `mode = "light"`. Siis seotakse see automaatselt kõigi rakenduste heleda režiimiga. (Töötab ka tühja faili nimega `light.mode` lisamine sinu teema juurkausta.)

### Käivitus- ja sisselogimiskuvad

Kuva, mis küsib käivitamisel draivi parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema `accent` värviga selle `background` värvil, kusjuures parooliväli on selle `foreground` värviga ja `red` valesti sisestatud parooli puhul. Nende jaoks ei pea midagi lisaks kaasa panema, kuid teema võib: `splash/unlock.png` asendab logo ja `splash/shutdown.png` väljalülitamiskuva ikooni. Kuni 320 korda 200 piksli suuruseid väikeseid pilte käsitletakse pikselkunstina ja neid suurendatakse täisarvuliste sammudega; suuremad pildid renderdatakse sujuvalt täisresolutsioonis (kuni 1920 korda 1200 avamise puhul ja 960 korda 540 väljalülitamise puhul). Et üks pilt liiguks, lisa selle järgmised kaadrid selle kõrvale nimedega `unlock-2.png`, `unlock-3.png` ja nii edasi (või `shutdown-2.png`), kuni 16 samas suuruses kaadrit: avamispilt mängib, kuni draiv avatakse, ja väljalülitamispilt, kuni masin on välja lülitatud. Fail `unlock.png` või `preview-unlock.png` faili `colors.toml` kõrval ei ole kasutusel. Apple Silicon Macidel säilitab draivi parooli kuva Omarchy vaikimisi välimuse, olenemata teemast.

### Käivitusheli

Teema võib sind sisselogimisel heliga tervitada. Lisa oma teema juurkausta umbes kahe sekundi pikkune `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis ületab kahe ja poole sekundi, lõigatakse ära. Käivitushelid on välja lülitatud, kuni lülitad need sisse jaotises _Appearance > Sounds > Startup_, kus mängitakse ka praeguse teema heli, et saaksid seda kuulda. Et seda uuesti kuulda, käivita `omarchy theme startup sound play`.

### Ikoonid, kursorid, ekraanisäästja ja fondid

Teema võib minna värvidest kaugemale ja tuua kaasa omaenda igast neist. Need kuvatakse, kuni sinu teema on sees, ja see, mille inimesed ise valisid, tuleb järgmise teemaga tagasi:

- `icons/` sisaldab rakenduste ikoone, paigutatud nagu [ikoonikomplekt](39-themes.md). Et kasutada komplekti, mis Omarchyl juba olemas on, nimeta see hoopis failis `theme.toml`: `name = "Cutout"` jaotise `[icons]` all. Mõlema olemasolul lähevad sinu ikoonid selle komplekti peale.
- `cursors/` sisaldab hiirekursoreid, paigutatud nagu kursorikomplekt.
- `screensaver/` sisaldab korduvalt mängivat faili `screensaver.mp4` või `screensaver.frag` varjutajat, mida graafikakaart joonistab.
- `fonts/` sisaldab fonte riba, menüüde ja teavituste jaoks. `family`, fondi nimi, ja `file`, selle fail kaustas, valivad ühe: jaotise `[font]` all failis `shell.toml` teema puhul, millel on `colors.toml`, või jaotise `[shell.font]` all teema puhul, millel on `theme.toml`, mis sisaldab kogu teemat ja asendab faili `colors.toml`. Terminal säilitab inimeste valitud fondi, välja arvatud juhul, kui failis `theme.toml` on `font` jaotise `[terminal]` all.

### Nende rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyt õpetada seda ise teemastama malliga. Pane fail kausta `~/.config/omarchy/themed/` nimega, mis vastab selle loodavale seadistusele pluss laiend `.tpl`, ja kirjuta seadistus kohtäitjatega `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletiga. Iga kord, kui teemat vahetad, luuakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud `alacritty.toml.tpl.sample`, millest kopeerida. See loetleb kõiki muutujaid, mida saad kasutada, lisaks modifikaatoreid `_strip` ja `_rgb` rakenduste jaoks, mis soovivad oma värve ilma `#`-ta või kümnend-RGB väärtustena. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka selleks, et muuta, kuidas sisseehitatud rakendus teemastatakse.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikule git serverile, näiteks GitHubi. Seejärel saavad inimesed selle installida Omarchy menüüs (_Super + Space_) jaotise _Appearance > Theme > Install_ kaudu selle URL-iga.

Nimeta repo `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` saab teema kataloogi nimi, nii et selle jaoks kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid, `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, näiteks tühik, jutumärk või inglise keelde mittekuuluv märk, lükatakse installimisel tagasi.

Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installitakse kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site reposse](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema võib sisaldada

Kellegi teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab. Seega kohtleb Omarchy kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kaustas `~/.config/omarchy/themes`, võib sisaldada mida iganes soovid. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõik.
- **Teema, mis on installitud kellegi teise repost** käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis käivitaksid sinu masinas koodi.

Mis installitud teemast ära jäetakse ja miks:

| Fail | Miks see ära jäetakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab |
| Terminali seadistused (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali seadistus nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Välja arvatud juhul, kui teemal on `theme.toml`, töötab kõik muu endiselt täpselt nii, nagu teema autor kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad, eelvaated ning kõik ikoonid, kursorid, ekraanisäästja ja fondid säilitatakse kõik. Ainult ärajäetud failid luuakse sinu masinas uuesti faili `colors.toml` põhjal. Nii et kui levitad teemat, ära ehita seda nende failide ümber. Pane sama välimus hoopis faili `theme.toml` ja need töötavad kõigil, kes selle installivad.

Omarchy eristab neid kahte liiki selle järgi, kas teema sees on oma git repo, mille `omarchy theme install` kloonimisel sinna jätab.

## Üks fail kogu teema jaoks

`theme.toml` võib sisaldada kõike: värve, seda, kui läbipaistvad terminalid on, akende paigutust, vahesid, nurki, varje, animatsioone, tiitliribasid ja pildiraame, riba, menüüd ja paneele, hiirekursoreid ning logo jaotises About. See võib korraldada ka riba, doki ja ikoone töölaual ning sinu omad on tagasi, kui vahetad teisele teemale. Seejärel on ainult pildid selle kõrval ja vanemaid faile ignoreeritakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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
