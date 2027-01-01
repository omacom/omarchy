# Orka, svefn og dvala

Þessi kafli fjallar um hvernig tölvan þín sparar orku: orkustillinguna sem hún keyrir með, biðstöðu (svefn, þar sem lotunni þinni er haldið í minni) og dvala (lotan þín er vistuð á disk og slökkt er á tölvunni). Biðstaða er virk sjálfgefið. Það tekur eina skipun að setja upp dvala. Ef annað hvort hegðar sér illa á vélbúnaðinum þínum geturðu slökkt á því.

### Orkustillingar

Orkustilling vegur afköst á móti rafhlöðuendingu. Á fartölvu man Omarchy stillinguna þína sérstaklega fyrir þegar hún er tengd við rafmagn og þegar hún keyrir á rafhlöðu, og skiptir á milli þessara tveggja þegar þú tengir hana og aftengir. Úr kassanum þýðir það afköst á AC og jafnvægi á rafhlöðu.

Fljótlegasta leiðin til að breyta henni er orkuspjaldið í efstu stikunni (`Super + Ctrl + P`), sem listar þær stillingar sem tölvan þín býður upp á. Ef fartölvan þín er með afkastalykil fer hann í gegnum þær í röð. Á studdum fartölvum stillir það einnig hleðslumörk, með áfyllingu upp í 100% fyrir ferðalög.

![Orkuspjaldið sem sýnir hleðslu rafhlöðu, heilsu, rafhlöðusögu eins dags og orkustillingarnar þrjár](images/power-panel.webp)

Frá skipanalínunni:

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy powerprofiles list` | Sýnir þær stillingar sem tölvan þín býður upp á |
| `omarchy powerprofiles set autodetect power-saver` | Stillir orkustillinguna fyrir það ástand sem þú ert í núna |
| `omarchy powerprofiles set battery power-saver` | Stillir orkustillinguna fyrir ástand eftir nafni, án þess að taka neitt úr sambandi |

Það sem þú velur er það sem þú færð aftur næst þegar þú ert í því ástandi.

Á tölvu með mjög lítið minni, eða tölvu sem ætti að gefa allt sem hún hefur í eitt verk, geturðu keyrt Omarchy alveg án efstu stikunnar, spjalda og hreyfimynda. Sjá [Lítið](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Kveikja/slökkva á biðstöðu

Biðstaða er í kerfisvalmyndinni, undir _System_ í Omarchy-valmyndinni eða á `Super + Esc`. Það að loka loki fartölvu á rafhlöðu setur hana líka í biðstöðu (sjá [skjái](34-monitors.md#extending-and-mirroring-laptop-displays) um hvað lokið gerir þegar þú ert tengd/ur við rafmagn).

Ef biðstaða virkar ekki áreiðanlega á tölvunni þinni skaltu keyra `omarchy toggle suspend` í skipanalínunni til að fela valkostinn úr kerfisvalmyndinni. Sama skipun færir hann aftur til baka.

### Kveikja/slökkva á dvala

Dvali er ekki settur upp fyrr en þú biður um það:

1. Gakktu úr skugga um að þú hafir diskplássið. Dvali býr til `/swap` gagnageymslu á ræsidrifi tölvunnar á stærð við RAM-minnið þitt, þannig að á 32GB tölvu þarftu alltaf að hafa 32GB+ laus fyrir hann.
2. Keyrðu `omarchy hibernation setup` í skipanalínunni.
3. Leitaðu að dvalavalkostinum í kerfisvalmyndinni (_System_ eða `Super + Esc`) og athugaðu hvort hann virkar áreiðanlega á kerfinu þínu.

Ef hann gerir það ekki skaltu fjarlægja hann aftur með `omarchy hibernation remove`.

Dvali virkar með báðum ræsiforritunum (systemd-boot eða Limine), en ekki á meðan [Secure Boot](49-security.md#secure-boot) er virkt, og hann er ekki í boði á Apple Silicon Mac-tölvum.

### NVIDIA DGX Spark og aðrar GB10 tölvur

Á NVIDIA GB10 tölvum, eins og DGX Spark og ASUS Ascent GX10, er slökkt á biðstöðu og dvala, eins og í DGX OS frá NVIDIA, vegna þess að svefn hefur ekki enn verið sýndur fram á að virki á þeim vélbúnaði. Rofinn fyrir biðstöðu og uppsetning dvala eiga ekki við þar.

Til að kveikja á svefni aftur engu að síður skaltu fjarlægja `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` með `sudo rm`. Biðstaða birtist þá aftur í valmyndinni og hægt er að setja upp dvala eins og á öðrum tölvum. Að keyra `sudo omarchy apply hardware --install-user "$USER"` setur skrána aftur á sinn stað.
