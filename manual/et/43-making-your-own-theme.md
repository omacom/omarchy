# Oma teema tegemine

Saad oma teemad lisada kausta `~/.config/omarchy/themes`. Võta lihtsalt aluseks üks olemasolevatest (vaata kausta `/usr/share/omarchy/themes`) ja kohanda seda siis oma maitse järgi. Niikaua kui sinu teema on selles kaustas, on see teemavaliku menüüs olemas.

Peamine fail, mida sul on vaja kohandada, on `colors.toml`. See määrab värvikomplekti, mida kasutatakse seejärel konfiguratsioonide loomiseks terminalile (Foot/Alacritty/Ghostty/Kitty), btopile, Chrome'ile ja teistele Chromiumi brauseritele, Hyprlandile, Neovimile, Helixile, VSCode'ile, Obsidianile, Qt rakendustele, klaviatuuri taustvalgustusele, sisendmeetodile, ekraanijagamise valijale, rakenduste ikoonidele, mitmele AI tööriistale (Claude, Pi, Hermes, T3 Code, Herdr) ja kogu Omarchy kestale (ülemine riba, menüü, teavitused, OSD ja lukustuskuva).

Uue teema loomiseks saad kasutada ka kaasasolevat rakendust Aether, millel on kena GUI liides värvidega mängimiseks ja taustade otsimiseks. Käivita see lihtsalt rakenduste ruudustikust klahvidega `Super + Alt + Space`.

### Mida installitud teema võib sisaldada

Teema, mille sa ise kausta `~/.config/omarchy/themes` kirjutad, võib sisaldada mida iganes soovid — see on sinu masin ja sinu fail ning Omarchy rakendab selle kõik.

Teema, mille installid kellegi teise repositooriumist käsuga `omarchy theme install`, säilitab kõik, mis on värv, ja kaotab need üksikud failid, mis käivitaksid sinu masinas koodi: iga `.lua` faili, terminali konfiguratsioonid (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) ja faili `vscode.json`. Teema fail `hyprland.lua` on Lua, mille sinu komposiitor sisselogimisel käivitab, terminali konfiguratsioon nimetab programmi, mille sinu terminal käivitab, ja `vscode.json` nimetab installitava VSCode'i laienduse. Kellegi teema installimine peaks muutma seda, kuidas sinu töölaud välja näeb, mitte kunagi seda, mida see käivitab.

Kõik muu töötab endiselt täpselt nii, nagu teema autor selle kirjutas — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, taustad ja eelvaated säilivad kõik. Ainult see, mis ära visati, luuakse sinu masinas uuesti failist `colors.toml`.

Omarchy teeb neil kahel vahet selle järgi, kas teema sees on oma git repositoorium, mille `omarchy theme install` kloonimisel sinna järele jätab. Nii jääb teema, mille sa ise kirjutasid, sinu omaks, ja teema, mille internetist tõmbasid, jääb ainult värvideks.

### Hele režiim

Kui teed heleda režiimi teemat, pane oma faili `colors.toml` ülaossa `mode = "light"`. Seejärel seotakse see kõigi rakenduste puhul automaatselt heleda režiimiga. (Vana viis, kus panid oma teema juurkausta tühja faili nimega `light.mode`, töötab ka endiselt.)

### Alglaadimis- ja sisselogimiskuvad

Kuva, mis küsib alglaadimisel draivi parooli, ja sisselogimiskuva joonistavad Omarchy logo sinu teema värviga `accent` selle taustale `background`, kusjuures parooliväli on värviga `foreground` ja vale parooli korral `red`. Nende jaoks ei ole vaja midagi lisaks kaasa panna: Omarchy ei kasuta enam teema faile `unlock.png` ega `preview-unlock.png`. Apple Silicon Macidel säilitab draivi parooli kuva Omarchy vaikeilme, mis tahes teema puhul.

### Nende rakenduste teemastamine, mida Omarchy ei kata

Kui kasutad rakendust, mida selles loendis ei ole, saad Omarchyle ise õpetada, kuidas seda teemastada, kasutades malli. Pane kausta `~/.config/omarchy/themed/` fail, mille nimi on selle konfiguratsiooni järgi, mille see loob, pluss laiend `.tpl`, ja kirjuta konfiguratsioon, kasutades kohatäidetena `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kuni `{{ color15 }}` ja ülejäänud paletti. Iga kord, kui teemat vahetad, luuakse fail uuesti selle teema värvidega.

Selles kaustas on täielikult kommenteeritud fail `alacritty.toml.tpl.sample`, mille saad aluseks võtta — seal on loetletud iga muutuja, mida saad kasutada, pluss modifikaatorid `_strip` ja `_rgb` rakendustele, mis tahavad oma värve ilma `#` märgita või kümnendarvulise RGB-na. Sinu mallid on Omarchy enda omadest tähtsamad, nii et saad seda kasutada ka selleks, et alistada, kuidas sisseehitatud rakendust teemastatakse.

### Oma teema levitamine

Kui soovid oma teemat levitada, et teised saaksid seda kasutada, pead selle panema avalikku git serverisse, näiteks GitHubi. Seejärel saavad inimesed selle installida Omarchy menüüs valiku _Install > Style > Theme_ kaudu, kasutades seda URL-i. Soovitatav on järgida nimetamistava `omarchy-[themename]-theme`, sest siis kuvatakse teema pärast installimist teemavaliku menüüs õigesti lihtsalt kujul `[themename]`.

See järelejääv `[themename]` saab teema katalooginimeks, nii et see peab olema nimi, mida Omarchy saab turvaliselt ringi jagada: see peab algama tähe, numbri või alakriipsuga ning ülejäänud osa võib sisaldada tähti, numbreid, märke `.`, `_`, `+` ja `-`. Suurtähed teisendatakse sinu eest väiketähtedeks, kuid kõigest muust — tühikust, jutumärgist, mitteingliskeelsest tähemärgist — keeldutakse installimisel, selle asemel et see katalooginimeks muuta. Nii et `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` ja `omarchy-c++-theme` installivad kõik probleemideta.

Pea meeles, et kui see on repositooriumist installitud, visatakse iga sellega kaasas olev `.lua`, terminali konfiguratsioon või `vscode.json` ära, nii et ära ehita teemat nende ümber.

Saad lasta oma teema lisada [lisateemade lehele](https://omarchy.org/themes/), saates pull requesti [omarchy-site repositooriumile](https://github.com/omacom-io/omarchy-site).
