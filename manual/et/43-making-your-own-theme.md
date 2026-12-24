# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle südameks on üks värvifail `colors.toml`, mille Omarchy muudab iga tema teemastatava rakenduse jaoks sobivateks konfiguratsioonideks. Niikaua kui su teema on selles kaustas, on see teemavaliku menüüs.

Selle loomiseks on kolm võimalust:

- **Agendiga.** Vali agentide paneelil _Loo midagi lahedat > Teema_, ava rakenduste käivitajast Theme Studio või käivita `omarchy studio theme` ja kirjelda välimust, meeleolu või kohta. Theme Studio joonistab teema töölauana, samal ajal kui su agent selle kallal töötab. Klõpsa töölaual, et näha taustapilti ilma akendeta, muuda ise ükskõik millist värvi või taustapilti ja vajuta _Rakenda teema_, kui see sulle meeldib.
- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata asukohta `/usr/share/omarchy/themes`), seejärel kohanda seda oma rõõmuks.
- **Aetheriga.** Kaasasolev rakendus Aether võimaldab sul luua uue teema, kasutades kena GUI-d värvidega mängimiseks ja taustade otsimiseks. Käivita see rakenduste ruudustikust klahvikombinatsiooniga `Super + Alt + Space`.

### Mida colors.toml teemastab

Peamine fail, mida pead kohandama, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse konfiguratsioonide loomiseks järgmiste jaoks:

- Kogu Omarchy shell (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromiumi brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraani jagamise valija
- Klaviatuuri taustvalgustus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, määra oma `colors.toml` faili ülaosas `mode = "light"`. Seejärel seotakse see automaatselt kõigi rakenduste heleda režiimiga. (Töötab ka see, kui paned oma teema juurkausta tühja faili nimega `light.mode`.)

### Käivitamise ja sisselogimise kuvad

Kuva, mis küsib käivitamisel ketta parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema `accent` värviga selle `background` taustale, kusjuures parooliväli on selle `foreground` värviga ja vale parooli korral `red` värviga. Nende jaoks ei ole vaja midagi lisaks kaasa panna ning teema faili `unlock.png` või `preview-unlock.png` ei kasutata. Apple Silicon Macidel säilitab ketta parooli kuva Omarchy vaikimisi välimuse, olenemata teemast.

### Nende rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad õpetada Omarchy seda malliga ise teemastama. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi vastab selle loodavale konfiguratsioonile koos laiendiga `.tpl`, ja kirjuta konfiguratsioon, kasutades kohatäidetena `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletti. Iga kord, kui teemat vahetad, luuakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, millelt kopeerida. See loetleb kõik muutujad, mida saad kasutada, lisaks modifikaatorid `_strip` ja `_rgb` rakenduste jaoks, mis soovivad oma värve ilma `#` märgita või kümnendvormingus RGB väärtustena. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka selleks, et muuta seda, kuidas sisseehitatud rakendust teemastatakse.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikku git-serverisse, näiteks GitHubi. Seejärel saavad inimesed selle installida Omarchy menüüs (`Super + Space`) valiku _Install > Style > Theme_ kaudu, kasutades seda URL-i.

Nimeta hoidla `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` osast saab teema kataloogi nimi, nii et sellele kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid, `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõik muu, näiteks tühik, jutumärk või mitte-ingliskeelne märk, lükatakse installimisel tagasi.

Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installivad kõik probleemideta.

Saad oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site hoidlasse](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema võib sisaldada

Kellegi teise teema installimine peaks muutma seda, kuidas su töölaud välja näeb, mitte kunagi seda, mida see käitab. Seega kohtleb Omarchy kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** asukohas `~/.config/omarchy/themes`, võib sisaldada ükskõik mida. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõik.
- **Teema, mis on installitud kellegi teise hoidlast** käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need vähesed failid, mis käitaksid sinu masinas koodi.

Mis installitud teemast välja jäetakse ja miks:

| Fail | Miks see välja jäetakse |
| --- | --- |
| Ükskõik milline `.lua` fail | Teema `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käitab |
| Terminali konfiguratsioonid (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali konfiguratsioon nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kõik muu töötab endiselt täpselt nii, nagu teema autor selle kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad ja eelvaated säilivad kõik. Ainult see, mis välja jäeti, luuakse sinu masinas uuesti faili `colors.toml` põhjal. Nii et kui levitad teemat, ära ehita seda nende failide ümber.

Omarchy eristab neid kahte liiki selle järgi, kas teema sees on selle oma git-hoidla, mille `omarchy theme install` kloonimisel sinna järele jätab.
