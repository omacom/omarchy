# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle südameks on üks värvifail `colors.toml`, mille Omarchy muudab sobivateks seadistusteks iga rakenduse jaoks, mida see teemastab. Niikaua kui su teema on selles kaustas, on see teemavaliku menüüs olemas.

Seda saab teha kolmel viisil:

- **Agendiga.** Vali agentide paneelil _Make something cool > Theme_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui su agent selle kallal töötab. Klõpsa töölaual, et näha taustapilti ilma akendeta, muuda ise mis tahes värvi või taustapilti ja vajuta _Apply theme_, kui see sulle meeldib.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata kausta `/usr/share/omarchy/themes`), seejärel kohanda seda oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether võimaldab sul luua uue teema armsa graafilise kasutajaliidese abil, kus saad värvidega mängida ja taustu otsida. Käivita see rakenduste ruudustikust klahvikombinatsiooniga `Super + Alt + Space`.

### Mida colors.toml teemastab

Peamine fail, mida pead kohandama, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse seadistuste loomiseks:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustusekraan) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraani jagamise valija
- Klaviatuuri taustvalgustus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, määra `colors.toml` faili alguses `mode = "light"`. Siis seotakse see kõigi rakenduste jaoks automaatselt heleda režiimiga. (Töötab ka tühja faili nimega `light.mode` lisamine teema juurkausta.)

### Käivitus- ja sisselogimisekraanid

Ekraan, mis küsib käivitamisel ketta parooli, ja sisselogimisekraan joonistavad Omarchy logo sinu teema värviga `accent` selle värvil `background`, parooliväli on värviga `foreground` ja vale parooli korral `red`. Nende jaoks ei ole vaja midagi lisaks kaasa panna ning teema faili `unlock.png` ega `preview-unlock.png` ei kasutata. Apple Siliconiga Macidel säilitab ketta parooli ekraan Omarchy vaikevälimuse, olenemata teemast.

### Nende rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyle malliga õpetada, kuidas seda teemastada. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi vastab selle loodavale seadistusele ja millele on lisatud laiend `.tpl`, ning kirjuta seadistus kohatäidetega `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja paleti ülejäänud värvidega. Iga kord, kui teemat vahetad, luuakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, mille saad aluseks kopeerida. Seal on loetletud kõik muutujad, mida saad kasutada, ning lisaks muutjad `_strip` ja `_rgb` rakenduste jaoks, mis soovivad värve ilma `#` märgita või kümnendsüsteemi RGB kujul. Sinu mallid on Omarchy enda mallidest tähtsamad, nii et saad seda kasutada ka selleks, et alistada, kuidas sisseehitatud rakendust teemastatakse.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikku giti serverisse, näiteks GitHubi. Seejärel saavad inimesed selle selle URL-iga installida Omarchy menüüs (`Super + Space`) valiku _Appearance > Theme > Install_ kaudu.

Pane repositooriumile nimeks `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` osast saab teema katalooginimi, nii et sellele kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid, `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, näiteks tühik, jutumärk või mitte-inglise tähemärk, lükatakse installimisel tagasi.

Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installivad kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site repositooriumile](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema võib sisaldada

Kellegi teise teema installimine peaks muutma seda, kuidas su töölaud välja näeb, mitte kunagi seda, mida see käivitab. Seetõttu kohtleb Omarchy neid kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kausta `~/.config/omarchy/themes`, võib sisaldada mida tahes. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõik.
- **Teema, mis on installitud kellegi teise repositooriumist** käsuga `omarchy theme install`, säilitab kõik, mis puudutab värve, ja kaotab need üksikud failid, mis käivitaksid sinu masinas koodi.

Mis installitud teemast eemaldatakse ja miks:

| Fail | Miks see eemaldatakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema fail `hyprland.lua` on Lua, mille sinu komposiitor käivitab sisselogimisel |
| Terminali seadistused (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali seadistus nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode'i laienduse |

Kõik muu töötab endiselt täpselt nii, nagu teema autor kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad ja eelvaated säilitatakse kõik. Ainult eemaldatu luuakse sinu masinas uuesti faili `colors.toml` põhjal. Nii et kui levitad teemat, ära ehita seda nende failide ümber.

Omarchy eristab neid kahte liiki selle järgi, kas teema sees on selle enda giti repositoorium, mille `omarchy theme install` kloonimisel maha jätab.
