# Energia, alvás és hibernálás

Ez a fejezet azt tárgyalja, hogyan takarít meg energiát a géped: milyen energiaprofilban fut, a felfüggesztést (alvás, amikor a munkameneted a memóriában marad), és a hibernálást (a munkameneted lemezre mentve, a gép pedig kikapcsolva). A felfüggesztés alapértelmezetten be van kapcsolva. A hibernálás beállítása egyetlen parancs. Ha bármelyik rosszul működik a hardvereden, kikapcsolhatod.

### Energiaprofilok

Egy energiaprofil a teljesítményt mérlegeli az akkumulátor-üzemidővel szemben. Laptopon az Omarchy külön megjegyzi a profilodat a hálózatra dugott és az akkumulátorról működő állapothoz, és vált a kettő között, ahogy bedugod és kihúzod. Alapból ez teljesítményt jelent hálózati áramon, és kiegyensúlyozottat akkumulátoron.

A leggyorsabb módja a megváltoztatásának a felső sávban lévő energiapanel (`Super + Ctrl + P`), amely felsorolja a géped által kínált profilokat. Támogatott laptopokon töltési korlátot is beállít, 100%-ra feltöltéssel arra az esetre, amikor utazol.

![Az energiapanel, amely az akkumulátor töltöttségét, állapotát, egy nap akkumulátor-előzményeit és a három energiaprofilt mutatja](images/power-panel.webp)

A terminálból:

| Parancs | Mit csinál |
| --- | --- |
| `omarchy powerprofiles list` | Megmutatja a géped által kínált profilokat |
| `omarchy powerprofiles set autodetect power-saver` | Beállítja a profilt arra az állapotra, amelyben éppen vagy |
| `omarchy powerprofiles set battery power-saver` | Beállítja a profilt egy állapothoz név alapján, anélkül hogy bármit kihúznál |

Bármit választasz, azt kapod vissza legközelebb, amikor abban az állapotban vagy.

Nagyon kevés memóriával rendelkező gépen, vagy olyanon, amelynek mindenét egyetlen feladatra kell adnia, futtathatod az Omarchy-t felső sáv, panelek és animációk nélkül is. Lásd: [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Felfüggesztés ki-/bekapcsolása

A felfüggesztés a rendszermenüben található, a _System_ alatt az Omarchy menüben, vagy a `Super + Esc` billentyűvel. A laptop fedelének lecsukása akkumulátoron szintén felfüggeszt (lásd a [monitorok](34-monitors.md#extending-and-mirroring-laptop-displays) részt arról, mit csinál a fedél, amikor hálózatra vagy dugva).

Ha a felfüggesztés nem működik megbízhatóan a gépeden, futtasd a `omarchy toggle suspend` parancsot a terminálban, hogy elrejtsd az opciót a rendszermenüből. Ugyanez a parancs visszahozza.

### Hibernálás ki-/bekapcsolása

A hibernálás nincs beállítva, amíg nem kéred:

1. Győződj meg róla, hogy van lemezterületed. A hibernálás létrehoz egy `/swap` kötetet a rendszerindító meghajtódon a RAM-od méretében, tehát egy 32GB-os gépen mindig 32GB+ szabad helyre lesz szükséged hozzá.
2. Futtasd a `omarchy hibernation setup` parancsot a terminálban.
3. Keresd meg a hibernálás opciót a rendszermenüben (_System_ vagy `Super + Esc`), és nézd meg, megbízhatóan működik-e a rendszereden.

Ha nem, távolítsd el újra a `omarchy hibernation remove` paranccsal.

A hibernálás mindkét bootloaderrel (systemd-boot vagy Limine) működik, de nem, amíg a [Secure Boot](49-security.md#secure-boot) be van kapcsolva, és nem elérhető Apple Silicon Mac gépeken.

### NVIDIA DGX Spark és más GB10 gépek

Az NVIDIA GB10 gépeken, mint a DGX Spark és az ASUS Ascent GX10, a felfüggesztés és a hibernálás ki van kapcsolva, ahogy az NVIDIA DGX OS rendszerében is, mert az alvás még nem bizonyult működőképesnek azon a hardveren. A felfüggesztés kapcsolója és a hibernálás beállítása ott nem alkalmazható.

Ha mégis visszakapcsolnád az alvást, távolítsd el a `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` fájlt a `sudo rm` paranccsal. A felfüggesztés ezután visszatér a menübe, és a hibernálás beállítható, mint más gépeken. A `sudo omarchy apply hardware --install-user "$USER"` futtatása visszateszi a fájlt.
