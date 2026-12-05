# Rendszeralvás

Az Omarchy alapértelmezés szerint engedélyezi a felfüggesztést, a hibernálást pedig amint beállítottad, de ha bármelyikkel gondod van a gépeden, kikapcsolhatod őket.

NVIDIA GB10-es gépeken, például a DGX Spark és az ASUS Ascent GX10 esetén a felfüggesztés és a hibernálás ki van kapcsolva, ahogyan az NVIDIA DGX OS rendszerében is, mert még nem bizonyított, hogy az alvás működik ezen a hardveren. A felfüggesztés kapcsolója és a hibernálás beállítása ott nem érvényes. Az alvás visszakapcsolásához távolítsd el a `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` fájlt a `sudo rm` paranccsal; a Felfüggesztés ezután visszakerül a menübe, és a hibernálás a többi géphez hasonlóan beállítható. A `sudo omarchy apply hardware --install-user "$USER"` parancs futtatása visszateszi a fájlt.

### Energiaprofilok

Laptopon az Omarchy külön megjegyzi az energiaprofilodat a hálózatra csatlakoztatott és az akkumulátoros működéshez, és csatlakoztatáskor, illetve kihúzáskor vált a kettő között. Alapból ez azt jelenti, hogy hálózati áramról teljesítmény, akkumulátorról pedig kiegyensúlyozott mód működik.

A leggyorsabb módja a módosításnak a felső sávban található energi panel (`Super + Ctrl + P`), amely felsorolja a géped által kínált profilokat. Támogatott laptopokon töltési korlátot is beállít, 100%-ra való feltöltéssel arra az esetre, amikor utazol.

A `omarchy powerprofiles list` paranccsal megnézheted, mit kínál a géped, az `omarchy powerprofiles set autodetect power-saver` paranccsal pedig beállíthatod a kívánt profilt ahhoz az állapothoz, amelyben éppen vagy. A másik állapot beállításához anélkül, hogy bármit kihúznál, nevezd meg közvetlenül: `omarchy powerprofiles set battery power-saver`. Amit választasz, azt kapod vissza legközelebb is, amikor abban az állapotban vagy.

### A felfüggesztés átkapcsolása

A felfüggesztést a terminálból futtatott `omarchy toggle suspend` paranccsal kapcsolhatod át. Ez csak megjeleníti/elrejti a lehetőséget a _Rendszer_ alatt (vagy a `Super + Esc` alatt), és ezután megnézheted, megbízhatóan működik-e a rendszereden. Ha nem, ugyanezzel a paranccsal újra elrejtheted.

### A hibernálás átkapcsolása

A hibernálást a terminálból futtatott `omarchy hibernation setup` paranccsal állíthatod be (Apple Silicon Maceken nem érhető el). A hibernálás létrehoz egy /swap alkötetet a rendszerindító meghajtódon a fizikai RAM méretével megegyező méretben, ezért gondoskodj arról, hogy bőven legyen szabad helyed. Egy 32GB-os gépen ehhez a kötethez mindig 32GB+ szabad helyre lesz szükséged. A hibernálás systemd-boot és Limine mellett is működik, de nem olyankor, amikor a [Secure Boot](48-security.md#secure-boot) be van kapcsolva.

Beállítás után a hibernálás lehetősége a _Rendszer_ alatt (vagy a `Super + Esc` alatt) jelenik meg, és ezután megnézheted, megbízhatóan működik-e a rendszereden. Ha nem, az `omarchy hibernation remove` parancs futtatásával újra eltávolíthatod.
