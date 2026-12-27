# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle süda on üks värvide fail, `colors.toml`, mille Omarchy muudab iga rakenduse jaoks sobivateks seadistusteks, mida see kujundab. Kuni sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Selle loomiseks on kolm võimalust:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölaual, et näha taustapilti ilma akendeta, muuda ise mis tahes värvi või taustapilti ja vajuta _Rakenda teema_, kui see sulle meeldib.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata asukohta `/usr/share/omarchy/themes`) ja kohanda seda siis oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether võimaldab sul luua uue teema toreda graafilise kasutajaliidese abil, et värvidega mängida ja taustu otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida colors.toml kujundab

Peamine fail, mida sul tuleb kohandada, on `colors.toml`. See määrab värvikomplekti, mille põhjal luuakse seadistused järgmistele:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ning Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraani jagamise valija
- Klaviatuuri taustvalgus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui lood heleda režiimi teemat, pane oma faili `colors.toml` ülaossa `mode = "light"`. Seejärel seotakse see kõigi rakenduste jaoks automaatselt heleda režiimiga. (Sama toimib ka siis, kui paned oma teema juurkausta tühja faili nimega `light.mode`.)

### Käivitus- ja sisselogimiskuva

Kuva, mis küsib käivitamisel draivi parooli, ning sisselogimiskuva joonistavad Omarchy logo sinu teema värviga `accent` selle värvil `background`, kusjuures parooliväli on värviga `foreground` ja vale parooli korral kasutatakse värvi `red`. Nende jaoks ei ole vaja midagi lisaks kaasa panna ning teema faili `unlock.png` ega `preview-unlock.png` ei kasutata. Apple Siliconiga Macidel säilitab draivi parooli kuva Omarchy vaikimisi välimuse, olenemata teemast.

### Käivitusheli

Teema võib sind sisselogimisel heliga tervitada. Lisa oma teema juurkausta umbes kahe sekundi pikkune fail `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis ületab kahte ja poolt sekundit, lõigatakse ära. Käivitushelid on välja lülitatud, kuni lülitad need sisse jaotises _Välimus > Helid > Käivitus_, kus esitatakse ka praeguse teema heli, et saaksid seda kuulda. Selle uuesti kuulamiseks käivita `omarchy theme startup sound play`.

### Nende rakenduste kujundamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyt seda ise kujundama õpetada malliga. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi koosneb selle seadistuse nimest, mida see loob, ja laiendist `.tpl`, ning kirjuta seadistus kohtäidetega `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ning ülejäänud värvipaletiga. Iga kord, kui teemat vahetad, luuakse fail selle teema värvidega uuesti.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, mille saad kopeerimise aluseks võtta. See loetleb iga muutuja, mida saad kasutada, ning lisaks modifikaatorid `_strip` ja `_rgb` rakenduste jaoks, mis soovivad oma värve ilma märgita `#` või kümnendkujul RGB väärtustena. Sinu mallid on Omarchy enda mallidest tähtsamad, nii et saad seda kasutada ka sisseehitatud rakenduse kujundamise ülekirjutamiseks.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikule git-serverile, näiteks GitHubi. Seejärel saavad inimesed selle installida selle URL-iga Omarchy menüüs (`Super + Space`) jaotises _Välimus > Teema > Installi_.

Nimeta repositoorium kujul `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest nimetusest `[themename]` saab teema katalooginimi, nii et sellele kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid, märke `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, näiteks tühik, jutumärk või mitteingliskeelne märk, lükatakse installimisel tagasi.

Seega installitakse `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` kõik probleemideta.

Saad lasta oma teema lisada [lisa teemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site repositooriumile](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema võib sisaldada

Kellegi teise teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab. Seetõttu kohtleb Omarchy neid kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kaustas `~/.config/omarchy/themes`, võib sisaldada kõike, mida soovid. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõike.
- **Teema, mis on installitud kellegi teise repositooriumist** käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis käivitaksid sinu masinas koodi.

Mis installitud teemast ära jäetakse ja miks:

| Fail | Miks see ära jäetakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema fail `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab |
| Terminali seadistused (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali seadistus nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode'i laienduse |

Kui teemal ei ole faili `theme.toml`, töötab kõik muu endiselt täpselt nii, nagu teema autor selle kirjutas: failid `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad ja eelvaated säilitatakse kõik. Ainult see, mis ära jäeti, luuakse sinu masinas faili `colors.toml` põhjal uuesti. Seega, kui levitad teemat, ära ehita seda nende failide ümber. Pane sama välimus selle asemel faili `theme.toml` ja see töötab kõigi jaoks, kes selle installivad.

Omarchy eristab neid kahte liiki selle järgi, kas teemal on selle sees oma git-repositoorium, mille `omarchy theme install` selle kloonimisel maha jätab.

## Üks fail kogu teema jaoks

Fail `theme.toml` võib sisaldada kõike: värve, seda, kui läbipaistvad terminalid on, akende paigutust, vahesid, nurki, varje ja animatsioone, riba, menüüd ja paneele, hiirekursoreid ning jaotises About olevat logo. Seejärel asuvad selle kõrval ainult pildid ja vanemaid faile eiratakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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
