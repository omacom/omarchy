# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle südameks on üks värvide fail, `colors.toml`, millest Omarchy teeb sobivad seadistused iga rakenduse jaoks, mida see kujundab. Kuni sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Selle tegemiseks on kolm viisi:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölaual, et näha menüüd ja paneele, ja uuesti, et näha ainult taustapilti, muuda ise mis tahes värvi või taustapilti ning vajuta _Apply theme_, kui see sulle meeldib. Märgi _A full theme_, et saada teema kõige sellega, mida üks teema sisaldada saab: hele ja tume, akna nurgad, vahed ja äärised, animatsioonid, läbipaistvad terminalid, menüüd, kursorid ja logod. _In this theme_ näitab, mis teemal olemas on, ja lisab selle, mis puudu on, nii et lihtne teema saab hiljem kasvada.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata `/usr/share/omarchy/themes`) ja kohanda seda siis oma rõõmuks.
- **Aetheriga.** Kaasas olev rakendus Aether laseb sul luua uue teema toreda graafilise liidesega, et mängida värvidega ja otsida taustasid. Käivita see rakenduste ruudustikust `Super + Alt + Space` abil.

### Mida colors.toml kujundab

Peamine fail, mida sul tuleb kohandada, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse seadistuste loomiseks järgmistele:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja muud Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraani jagamise valija
- Klaviatuuri taustvalgustus
- Mitu AI tööriista (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, pane oma `colors.toml` algusse `mode = "light"`. Siis seotakse see kõigi rakenduste puhul automaatselt heleda režiimiga. (Töötab ka see, kui paned oma teema juurkausta tühja faili nimega `light.mode`.)

### Alglaadimis- ja sisselogimiskuva

Kuva, mis küsib alglaadimisel draivi parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema `accent` värviga selle `background` peal, kusjuures parooliväli on selle `foreground` värviga ja vale parooli puhul `red` värviga. Nende jaoks pole vaja midagi lisaks kaasa panna ning teema `unlock.png` või `preview-unlock.png` ei kasutata. Apple Siliconiga Macidel säilitab draivi parooli kuva Omarchy vaikimisi välimuse, ükskõik milline teema on.

### Käivitusheli

Teema võib sind sisselogimisel heliga tervitada. Lisa oma teema juurkausta umbes kahe sekundi pikkune `startup.mp3`, `startup.ogg` või `startup.wav`; kõik, mis ületab kaks ja pool sekundit, lõigatakse ära. Käivitushelid on välja lülitatud, kuni lülitad need sisse kohas _Appearance > Sounds > Startup_, kus mängitakse ka praeguse teema heli, et saaksid seda kuulda. Selle uuesti kuulamiseks käivita `omarchy theme startup sound play`.

### Nende rakenduste kujundamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis pole, saad Omarchy selle kujundamise ise malliga selgeks õpetada. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi on selle seadistuse järgi, mille see loob, pluss laiend `.tpl`, ja kirjuta seadistus kohahoidjatega `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ning ülejäänud paletiga. Iga kord, kui teemat vahetad, luuakse fail selle teema värvidega uuesti.

Selles kaustas on täielikult kommenteeritud `alacritty.toml.tpl.sample`, millest saad kopeerida. See loetleb kõiki muutujaid, mida kasutada saad, ning modifikaatoreid `_strip` ja `_rgb` rakenduste jaoks, mis tahavad oma värve ilma `#` märgita või kümnendkujul RGB väärtustena. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka selleks, et muuta, kuidas sisseehitatud rakendust kujundatakse.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikku git serverisse, näiteks GitHubi. Siis saavad inimesed selle installida Omarchy menüüs (`Super + Space`) valiku _Appearance > Theme > Install_ kaudu selle URL-iga.

Pane repositooriumile nimeks `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` saab teema kataloogi nimi, nii et selle jaoks kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid, `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõigest muust, näiteks tühikust, jutumärgist või mitteinglise märgist, keeldutakse installimisel.

Nii installivad `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site repositooriumile](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema sisaldada võib

Kellegi teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab. Seetõttu kohtleb Omarchy neid kahte liiki teemasid erinevalt:

- **Teema, mille ise kirjutad** kaustas `~/.config/omarchy/themes`, võib sisaldada, mida iganes soovid. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõike.
- **Kellegi teise repost installitud teema** käsuga `omarchy theme install` säilitab kõik, mis on värv, ja kaotab need üksikud failid, mis sinu masinas koodi käivitaksid.

Mis installitud teemast välja jäetakse ja miks:

| Fail | Miks see välja jäetakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab |
| Terminali seadistused (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali seadistus nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kui teemal pole faili `theme.toml`, töötab kõik muu ikka täpselt nii, nagu teema autor selle kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad ja eelvaated säilitatakse kõik. Ainult see, mis välja jäeti, luuakse sinu masinas `colors.toml` põhjal uuesti. Nii et kui teemat levitad, ära ehita seda nende failide ümber. Pane sama välimus selle asemel faili `theme.toml` ja need töötavad kõigil, kes selle installivad.

Omarchy eristab neid kahte liiki selle järgi, kas teema sees on selle oma git repo, mille `omarchy theme install` kloonimisel sinna järele jätab.

## Üks fail kogu teema jaoks

Fail `theme.toml` võib sisaldada kõike: värve, terminalide läbipaistvust, akende paigutust, vahesid, nurki, varje ja animatsioone, riba, menüüd ja paneele, hiirekursoreid ning logo jaotises About. Siis on selle kõrval ainult pildid ja vanemaid faile eiratakse. See võib sisaldada ka teema heledat ja tumedat versiooni:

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

Vaheta nende vahel käsuga `omarchy theme mode light` ja `omarchy theme mode dark`. [Iga seadistus on siin loetletud](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
