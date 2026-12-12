# Afl, svefn og dvali

Þessi kafli fjallar um hvernig vélin þín sparar orku: orkusniðið sem hún keyrir á, biðstöðu (svefn, með lotuna þína geymda í minni) og dvala (lotan þín er vistuð á disk og slökkt er á vélinni). Biðstaða er sjálfgefið virk. Það tekur eina skipun að setja dvala upp. Ef annað hvort virkar illa á vélbúnaðinum þínum geturðu slökkt á því.

### Orkusnið

Orkusnið vegur afköst á móti rafhlöðuendingu. Á fartölvu man Omarchy sniðið þitt sérstaklega fyrir tengt við rafmagn og fyrir keyrslu á rafhlöðu og skiptir á milli þeirra tveggja þegar þú tengir og aftengir. Úr kassanum þýðir það afköst á AC og jafnvægi á rafhlöðu.

Fljótlegasta leiðin til að breyta því er orkuspjaldið í efstu stikunni (`Super + Ctrl + P`), sem listar sniðin sem vélin þín býður upp á. Á studdum fartölvum stillir það líka hleðslumörk, með áfyllingu upp í 100% fyrir ferðalög.

![Orkuspjaldið sem sýnir hleðslu rafhlöðu, heilsu, eins dags sögu rafhlöðunnar og þrjú orkusnið](images/power-panel.webp)

Frá útstöðinni:

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy powerprofiles list` | Sýnir sniðin sem vélin þín býður upp á |
| `omarchy powerprofiles set autodetect power-saver` | Stillir sniðið fyrir ástandið sem þú ert í núna |
| `omarchy powerprofiles set battery power-saver` | Stillir sniðið fyrir ástand eftir nafni, án þess að aftengja neitt |

Það sem þú velur er það sem þú færð aftur næst þegar þú ert í því ástandi.

Á vél með mjög lítið minni, eða vél sem á að gefa allt sem hún hefur í eitt einasta verk, geturðu keyrt Omarchy án efstu stikunnar, spjalda og hreyfimynda yfirleitt. Sjá [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Kveikja/slökkva á biðstöðu

Biðstaða er í kerfisvalmyndinni, undir _System_ í Omarchy valmyndinni eða með `Super + Esc`. Að loka loki fartölvu á rafhlöðu fer líka í biðstöðu (sjá [skjái](34-monitors.md#extending-and-mirroring-laptop-displays) um hvað lokið gerir þegar vélin er tengd við rafmagn).

Ef biðstaða virkar ekki áreiðanlega á vélinni þinni skaltu keyra `omarchy toggle suspend` í útstöðinni til að fela valkostinn í kerfisvalmyndinni. Sama skipun færir hann til baka.

### Kveikja/slökkva á dvala

Dvali er ekki settur upp fyrr en þú biður um það:

1. Gakktu úr skugga um að þú hafir diskapláss. Dvali býr til `/swap` bindi á ræsidrifi þínu á stærð við vinnsluminni þitt, svo á 32GB vél þarftu alltaf 32GB+ laust fyrir það.
2. Keyrðu `omarchy hibernation setup` í útstöðinni.
3. Leitaðu að dvalavalkostinum í kerfisvalmyndinni (_System_ eða `Super + Esc`) og athugaðu hvort hann virki áreiðanlega á kerfinu þínu.

Ef ekki, fjarlægðu hann aftur með `omarchy hibernation remove`.

Dvali virkar með báðum ræsiforritum (systemd-boot eða Limine), en ekki á meðan [Secure Boot](49-security.md#secure-boot) er virkt, og hann er ekki í boði á Apple Silicon Mac tölvum.

### NVIDIA DGX Spark og aðrar GB10 vélar

Á NVIDIA GB10 vélum, eins og DGX Spark og ASUS Ascent GX10, er slökkt á biðstöðu og dvala, eins og í DGX OS frá NVIDIA, vegna þess að svefn hefur ekki enn sýnt sig að virka á þeim vélbúnaði. Rofinn fyrir biðstöðu og uppsetning dvala eiga ekki við þar.

Til að kveikja á svefni aftur samt sem áður skaltu fjarlægja `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` með `sudo rm`. Biðstaða birtist þá aftur í valmyndinni og hægt er að setja dvala upp eins og á öðrum vélum. Að keyra `sudo omarchy apply hardware --install-user "$USER"` setur skrána til baka.
