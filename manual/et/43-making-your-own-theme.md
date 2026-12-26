# Oma teema loomine

Teema on kaust kaustas `~/.config/omarchy/themes`. Selle südameks on üks värvide fail `colors.toml`, mille Omarchy muudab iga kujundatava rakenduse jaoks sobivateks konfiguratsioonideks. Niikaua kui sinu teema on selles kaustas, kuulub see teemavaliku menüüsse.

Selle loomiseks on kolm võimalust:

- **Agendiga.** Vali agentide paneelil _Vibe Studios > Theme_, ava rakenduste käivitusmenüüst Theme Studio või käivita `omarchy studio theme` ning kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui sinu agent selle kallal töötab. Klõpsa töölaual, et näha taustapilti ilma akendeta, muuda ise mis tahes värvi või taustapilti ja vajuta _Apply theme_, kui see sulle meeldib.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata `/usr/share/omarchy/themes`), seejärel kohanda seda oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether laseb sul luua uue teema lovely GUI abil, et värvidega mängida ja taustu otsida. Käivita see rakenduste ruudustikust `Super + Alt + Space` abil.

### Mida colors.toml kujundab

Peamine fail, mida pead kohandama, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse konfiguratsioonide loomiseks järgmiste jaoks:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraani jagamise valija
- Klaviatuuri taustvalgustus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui lood heleda režiimi teemat, määra oma `colors.toml` faili ülaosas `mode = "light"`. Siis seotakse see kõigi rakenduste puhul automaatselt heleda režiimiga. (Tühja faili nimega `light.mode` lisamine teema juurkausta toimib samuti.)

### Käivitus- ja sisselogimiskuvad

Kuva, mis küsib käivitamisel draivi parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema värviga `accent` selle värvil `background`, kusjuures parooliväli on värviga `foreground` ja vale parooli korral `red`. Nende jaoks ei ole vaja midagi lisada ja teema faili `unlock.png` ega `preview-unlock.png` ei kasutata. Apple Silicon Macidel säilitab draivi parooli kuva Omarchy vaikimisi välimuse, olenemata teemast.

### Rakenduste kujundamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyle õpetada, kuidas seda ise malliga kujundada. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi koosneb selle loodava konfiguratsiooni nimest ja laiendist `.tpl`, ning kirjuta konfiguratsioon, kasutades kohahoidjatena `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletti. Iga kord, kui teemat vahetad, luuakse fail selle teema värvidega uuesti.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, mille saad aluseks kopeerida. See loetleb kõik muutujad, mida saad kasutada, lisaks modifikaatorid `_strip` ja `_rgb` rakenduste jaoks, mis soovivad oma värve ilma `#`-märgita või kümnendsüsteemi RGB-väärtustena. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka selleks, et määrata ümber, kuidas sisseehitatud rakendust kujundatakse.

### Teema levitamine

Oma teema jagamiseks pane see avalikku git-serverisse, näiteks GitHubi. Seejärel saavad inimesed selle installida selle URL-i abil Omarchy menüüs (`Super + Space`) valiku _Appearance > Theme > Install_ kaudu.

Nimeta repositoorium `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` osast saab teema kataloogi nimi, seega kehtivad sellele järgmised reeglid:

- See peab algama tähe, numbri või alakriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid, `.`, `_`, `+` ja `-`.
- Suurtähed teisendatakse sinu eest väiketähtedeks.
- Kõik muu, näiteks tühik, jutumärk või mitte-inglise märk, lükatakse installimisel tagasi.

Seega installitakse `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` kõik probleemideta.

Saad lasta oma teema lisada [täiendavate teemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site repositooriumile](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema võib sisaldada

Kellegi teise teema installimine peaks muutma seda, kuidas su töölaud välja näeb, mitte kunagi seda, mida see käivitab. Seetõttu käsitleb Omarchy neid kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kausta `~/.config/omarchy/themes`, võib sisaldada kõike, mida soovid. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõik.
- **Kellegi teise repositooriumist** käsuga `omarchy theme install` installitud teema säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis käivitaksid sinu masinas koodi.

Mida installitud teemast eemaldatakse ja miks:

| Fail | Miks see eemaldatakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema fail `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab |
| Terminali konfiguratsioonid (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali konfiguratsioon nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kõik muu töötab endiselt täpselt nii, nagu teema autor selle kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustapildid ja eelvaated säilivad kõik. Ainult eemaldatu luuakse sinu masinas uuesti faili `colors.toml` põhjal. Seega, kui levitad teemat, ära ehita seda nende failide ümber.

Omarchy eristab neid kahte liiki selle järgi, kas teema sees on selle oma git-repositoorium, mille `omarchy theme install` kloonimisel sinna jätab.
