# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle süda on üks värvifail, `colors.toml`, millest Omarchy teeb sobivad seadistused iga rakenduse jaoks, mida ta teemastab. Kuni sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Selle tegemiseks on kolm võimalust:

- **Agendiga.** Vali agentide paneelilt _Vibe Studios > Teema_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauna, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölauda, et näha taustapilti ilma akendeta, muuda ise ükskõik millist värvi või taustapilti ja vajuta _Rakenda teema_, kui see sulle meeldib.
- **Käsitsi.** Kopeeri aluseks mõni olemasolev teema (vaata kausta `/usr/share/omarchy/themes`) ja kohanda seda siis oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether laseb sul luua uue teema meeldiva graafilise kasutajaliidese abil, kus saad värvidega mängida ja taustapilte otsida. Käivita see rakenduste ruudustikust kiirklahvidega `Super + Alt + Space`.

### Mida colors.toml teemastab

Peamine fail, mida pead kohandama, on `colors.toml`. See määrab värvikomplekti, mille põhjal luuakse seadistused neile:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraani jagamise valija
- Klaviatuuri taustvalgus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimiga teemat, pane oma `colors.toml` faili algusesse `mode = "light"`. Siis seotakse see kõigi rakenduste puhul automaatselt heleda režiimiga. (Toimib ka see, kui paned teema juurkausta tühja faili nimega `light.mode`.)

### Alglaadimis- ja sisselogimiskuva

Kuva, mis küsib alglaadimisel draivi parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema värviga `accent` selle värvil `background`, kusjuures parooliväli on värviga `foreground` ja vale parooli puhul kasutatakse värvi `red`. Nende jaoks ei ole vaja midagi lisaks kaasa panna ning teema faili `unlock.png` ega `preview-unlock.png` ei kasutata. Apple Siliconiga Macidel säilitab draivi parooli kuva Omarchy vaikimisi välimuse, olenemata teemast.

### Nende rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyle õpetada, kuidas seda ise teemastada, kasutades malli. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi vastab selle loodavale seadistusfailile ja millele on lisatud laiend `.tpl`, ning kirjuta seadistus, kasutades kohatäiteid `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja paleti ülejäänud värve. Iga kord, kui teemat vahetad, luuakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, mille saad aluseks kopeerida. See loetleb kõik muutujad, mida saad kasutada, lisaks muutjad `_strip` ja `_rgb` rakenduste jaoks, mis tahavad oma värve ilma `#` märgita või kümnendkujul RGB väärtustena. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka selleks, et muuta, kuidas sisseehitatud rakendust teemastatakse.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikku giti serverisse, näiteks GitHubi. Siis saavad inimesed selle installida Omarchy menüüs (`Super + Space`) valiku _Välimus > Teema > Installi_ kaudu, kasutades seda URL-i.

Pane repole nimeks `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` osast saab teema katalooginimi, nii et sellele kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid ning märke `.`, `_`, `+` ja `-`.
- Suured tähed muudetakse sinu eest väikesteks.
- Kõik muu, näiteks tühik, jutumärk või mitteinglise tähemärk, lükatakse installimisel tagasi.

Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installivad kõik probleemideta.

Oma teema saad lisada [lisateemade lehele](https://omarchy.org/themes/), kui saadad pull requesti [omarchy-site reposse](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema võib sisaldada

Kellegi teise teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab. Seetõttu kohtleb Omarchy neid kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kausta `~/.config/omarchy/themes`, võib sisaldada mida iganes soovid. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõik.
- **Teema, mis on installitud kellegi teise repost** käsuga `omarchy theme install`, säilitab kõik, mis puudutab värve, ja kaotab need vähesed failid, mis käivitaksid sinu masinas koodi.

Millised failid installitud teemast ära jäetakse ja miks:

| Fail | Miks see ära jäetakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab |
| Terminali seadistused (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali seadistus nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kui teemal ei ole faili `theme.toml`, töötab kõik muu täpselt nii, nagu teema autor selle kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustapildid ja eelvaated säilivad kõik. Ainult ärajäetu luuakse sinu masinas uuesti faili `colors.toml` põhjal. Nii et kui levitad teemat, ära ehita seda nende failide ümber. Pane sama välimus selle asemel faili `theme.toml` ja see töötab kõigi puhul, kes selle installivad.

Omarchy eristab neid kahte liiki selle järgi, kas teema sees on selle oma giti repo, mille `omarchy theme install` kloonimisel sinna järele jätab.

## Kogu teema ühes failis

Fail `theme.toml` võib sisaldada kõike: värve, seda, kui läbipaistvad terminalid on, akende paigutust, vahesid, nurki, varje ja animatsioone, riba, menüüd ja paneele, hiirekursoreid ning jaotise About logo. Siis asuvad selle kõrval ainult pildid ja vanemaid faile eiratakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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

Nende vahel vahetamiseks kasuta käske `omarchy theme mode light` ja `omarchy theme mode dark`. [Kõik seadistused on loetletud siin](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
