# Oma teema loomine

Teema on kaust asukohas `~/.config/omarchy/themes`. Selle südameks on üks värvide fail `colors.toml`, mille Omarchy muudab sobivateks konfiguratsioonideks iga rakenduse jaoks, mida see teemastab. Niikaua kui su teema on selles kaustas sees, on see teemavaliku menüüs olemas.

Teema loomiseks on kaks võimalust:

- **Käsitsi.** Kopeeri aluseks üks olemasolevatest teemadest (vaata kausta `/usr/share/omarchy/themes`), seejärel kohanda seda oma rõõmuks meelepäraseks.
- **Aetheriga.** Kaasasolev Aether rakendus võimaldab sul luua uue teema, kasutades mõnusat GUI-d, et värvidega mängida ja taustapilte otsida. Käivita see rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida colors.toml teemastab

Peamine fail, mida sul on vaja kohandada, on `colors.toml`. See määratleb värvikomplekti, mida kasutatakse konfiguratsioonide loomiseks:

- Kogu Omarchy kest (ülemine riba, menüü, teavitused, OSD ja lukustuskuva) ja Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) ja btop
- Chrome ja teised Chromium brauserid
- Neovim, Helix, VSCode ja Obsidian
- Qt rakendused, rakenduste ikoonid, sisestusmeetod ja ekraanijagamise valija
- Klaviatuuri taustvalgustus
- Mitmed AI tööriistad (Claude, Pi, Hermes, T3 Code, Herdr)

### Hele režiim

Kui teed heleda režiimi teemat, määra oma `colors.toml` faili ülaosas `mode = "light"`. Seejärel seotakse see automaatselt kõigi rakenduste puhul heleda režiimiga. (Toimib ka see, kui paned oma teema juurkausta tühja faili nimega `light.mode`.)

### Käivitamis- ja sisselogimiskuvad

Kuva, mis küsib käivitamisel draivi parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema `accent` värviga selle `background` taustale, kusjuures parooliväli on selle `foreground` värviga ja vale parooli korral `red` värviga. Nende jaoks ei ole vaja midagi lisaks kaasa panna ning teema `unlock.png` ega `preview-unlock.png` ei lähe kasutusse. Apple Silicon Macidel säilitab draivi parooli kuva Omarchy vaikeilme olenemata teemast.

### Nende rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida ülaltoodud loendis ei ole, saad Omarchyle ise õpetada, kuidas seda malli abil teemastada. Pane fail kausta `~/.config/omarchy/themed/` nimega, mis vastab selle loodavale konfiguratsioonile pluss `.tpl` laiend, ja kirjuta konfiguratsioon, kasutades kohatäitjatena `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletti. Iga kord, kui teemat vahetad, luuakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud `alacritty.toml.tpl.sample`, millest kopeerida. See loetleb kõik muutujad, mida saad kasutada, pluss `_strip` ja `_rgb` modifikaatorid rakenduste jaoks, mis tahavad oma värve ilma `#` märgita või kümnendarvulise RGB-na. Sinu mallidel on Omarchy enda omade ees eelisseisund, nii et saad seda kasutada ka sisseehitatud rakenduse teemastamise ülekirjutamiseks.

### Oma teema levitamine

Oma teema jagamiseks pane see avalikku git serverisse, näiteks GitHubi. Seejärel saavad inimesed selle installida, kasutades Omarchy menüüs (`Super + Space`) valikut _Install > Style > Theme_ selle URL-iga.

Nimeta repo `omarchy-[themename]-theme` ja teema kuvatakse pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`. Sellest `[themename]` osast saab teema kataloogi nimi, nii et selle jaoks kehtivad reeglid:

- See peab algama tähe, numbri või allkriipsuga.
- Ülejäänud osa võib sisaldada tähti, numbreid, `.`, `_`, `+` ja `-`.
- Suurtähed muudetakse sinu eest väiketähtedeks.
- Kõigest muust, näiteks tühikust, jutumärgist või mitte-inglise tähest, keeldutakse installimise ajal.

Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installivad kõik probleemideta.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site reposse](https://github.com/omacom-io/omarchy-site).

### Mida installitud teema võib sisaldada

Kellegi teema installimine peaks muutma seda, kuidas su töölaud välja näeb, mitte kunagi seda, mida see käitab. Seega kohtleb Omarchy kahte liiki teemasid erinevalt:

- **Teema, mille kirjutad ise** kaustas `~/.config/omarchy/themes`, võib sisaldada mida iganes soovid. See on sinu masin ja sinu fail ning Omarchy rakendab selle kõike.
- **Teema, mis on installitud kellegi teise repost** käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab käputäie faile, mis käitaksid sinu masinas koodi.

Mis installitud teemast välja jäetakse ja miks:

| Fail | Miks see välja jäetakse |
| --- | --- |
| Mis tahes `.lua` fail | Teema `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käitab |
| Terminali konfiguratsioonid (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminali konfiguratsioon nimetab programmi, mille sinu terminal käivitab |
| `vscode.json` | See nimetab installitava VSCode laienduse |

Kõik muu töötab endiselt täpselt nii, nagu teema autor selle kirjutas: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustapildid ja eelvaated säilivad kõik. Ainult see, mis välja jäeti, luuakse sinu masinas uuesti `colors.toml` põhjal. Nii et kui levitad teemat, ära ehita seda nende failide ümber.

Omarchy eristab kahte liiki selle järgi, kas teemal on enda sees oma git repo, mille `omarchy theme install` kloonimisel maha jätab.
