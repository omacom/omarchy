# Energiakezelés, alvás és hibernálás

Ez a fejezet azt mutatja be, hogyan takarékoskodik a géped az energiával: milyen energiaprofilban fut, hogyan működik a felfüggesztés (alvás, amikor a munkameneted a memóriában marad), és a hibernálás (amikor a munkameneted lemezre mentődik, a gép pedig kikapcsol). A felfüggesztés alapból be van kapcsolva. A hibernálást egyetlen paranccsal beállíthatod. Ha bármelyik rosszul viselkedik a hardvereden, kikapcsolhatod.

### Energiaprofilok

Egy energiaprofil a teljesítményt mérlegeli az akkumulátor üzemidejével szemben. Laptopon az Omarchy külön megjegyzi a profilodat hálózatra dugva és akkumulátorról futva, és vált a kettő között, ahogy bedugod vagy kihúzod a gépet. Alapból ez hálózati áramon teljesítményt, akkumulátoron kiegyensúlyozottat jelent.

A leggyorsabb módja a módosításnak a felső sávban lévő energiapanel (`Super + Ctrl + P`), amely felsorolja a géped által kínált profilokat. Ha a laptopodon van teljesítménygomb, az végigléptet rajtuk. Támogatott laptopokon töltési korlátot is beállít, 100%-ra feltöltéssel arra az esetre, amikor utazol.

![Az energiapanel az akkumulátor töltöttségével, állapotával, egy napnyi akkumulátortörténettel és a három energiaprofillel](images/power-panel.webp)

A terminálból:

| Parancs | Mit csinál |
| --- | --- |
| `omarchy powerprofiles list` | Megmutatja a géped által kínált profilokat |
| `omarchy powerprofiles set autodetect power-saver` | Beállítja a profilt arra az állapotra, amelyben éppen vagy |
| `omarchy powerprofiles set battery power-saver` | Név alapján állítja be egy állapot profilját, anélkül hogy bármit kihúznál |

Bármit választasz, azt kapod vissza legközelebb, amikor abban az állapotban vagy.

Nagyon kevés memóriával rendelkező gépen, vagy olyanon, amelynek mindenét egyetlen feladatra kell adnia, az Omarchy futtatható felső sáv, panelek és animációk nélkül is. Lásd: [Kicsi](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Felfüggesztés ki-/bekapcsolása

A felfüggesztés a rendszermenüben található, az Omarchy menü _System_ pontja alatt, vagy a `Super + Esc` billentyűkombinációval. A laptop fedelének lehajtása akkumulátorról szintén felfüggeszt (lásd a [monitorok](34-monitors.md#extending-and-mirroring-laptop-displays) részt arról, mit tesz a fedél, amikor hálózatra vagy dugva).

Ha a felfüggesztés nem működik megbízhatóan a gépeden, futtasd a terminálban az `omarchy toggle suspend` parancsot, hogy elrejtsd a lehetőséget a rendszermenüből. Ugyanez a parancs hozza vissza.

### Hibernálás ki-/bekapcsolása

A hibernálás nincs beállítva, amíg nem kéred:

1. Győződj meg róla, hogy van elég lemezhelyed. A hibernálás létrehoz egy `/swap` kötetet a rendszerindító meghajtódon a RAM-od méretében, tehát egy 32GB-os gépen mindig szükséged lesz 32GB+ szabad helyre hozzá.
2. Futtasd a terminálban az `omarchy hibernation setup` parancsot.
3. Keresd meg a hibernálás lehetőséget a rendszermenüben (_System_ vagy `Super + Esc`), és nézd meg, megbízhatóan működik-e a rendszereden.

Ha nem, távolítsd el újra az `omarchy hibernation remove` paranccsal.

A hibernálás mindkét rendszertöltővel működik (systemd-boot vagy Limine), de nem működik, amíg a [Secure Boot](49-security.md#secure-boot) be van kapcsolva, és Apple Silicon Mac gépeken nem érhető el.

### NVIDIA DGX Spark és más GB10-es gépek

Az NVIDIA GB10-es gépeken, például a DGX Spark és az ASUS Ascent GX10 esetében a felfüggesztés és a hibernálás ki van kapcsolva, ahogy az NVIDIA DGX OS rendszerében is, mert az alvásról még nem bizonyosodott be, hogy működik azon a hardveren. A felfüggesztés kapcsolója és a hibernálás beállítása ott nem érvényes.

Ha mégis vissza akarod kapcsolni az alvást, távolítsd el a `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` fájlt a `sudo rm` paranccsal. A felfüggesztés ezután visszakerül a menübe, a hibernálás pedig ugyanúgy beállítható, mint más gépeken. A `sudo omarchy apply hardware --install-user "$USER"` futtatása visszaállítja a fájlt.
