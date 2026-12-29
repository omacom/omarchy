# Kerfissvefn

Omarchy virkjar biðstöðu sjálfgefið, og dvala þegar hann hefur verið settur upp, en ef þú lendir í vandræðum með annaðhvort á vélinni þinni geturðu slökkt á þeim.

Á NVIDIA GB10 vélum, eins og DGX Spark og ASUS Ascent GX10, er slökkt á biðstöðu og dvala, eins og í DGX OS frá NVIDIA, því ekki hefur verið sýnt fram á að svefn virki á þeim vélbúnaði ennþá. Rofinn fyrir biðstöðu og uppsetning dvala eiga ekki við þar. Til að kveikja aftur á svefni skaltu fjarlægja `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` með `sudo rm`; þá birtist biðstaða aftur í valmyndinni og hægt er að setja upp dvala eins og á öðrum vélum. Með því að keyra `sudo omarchy apply hardware --install-user "$USER"` seturðu skrána aftur á sinn stað.

### Orkusnið

Á fartölvu man Omarchy orkusniðið þitt sérstaklega fyrir það þegar hún er tengd við rafmagn og þegar hún gengur fyrir rafhlöðu, og skiptir á milli þeirra tveggja eftir því sem þú tengir og aftengir. Sjálfgefið þýðir það afköst á AC og jafnvægi á rafhlöðu.

Hraðasta leiðin til að breyta því er orkuspjaldið í efstu stikunni (`Super + Ctrl + P`), sem listar sniðin sem vélin þín býður upp á. Á fartölvum sem styðja það stillir það einnig hleðslumörk, með fyllingu upp í 100% fyrir ferðalög.

Þú getur séð hvað vélin þín býður upp á með `omarchy powerprofiles list`, og stillt það sem þú vilt fyrir ástandið sem þú ert í núna með `omarchy powerprofiles set autodetect power-saver`. Til að stilla hitt ástandið án þess að taka neitt úr sambandi skaltu nefna það beint: `omarchy powerprofiles set battery power-saver`. Það sem þú velur er það sem þú færð aftur næst þegar þú ert í því ástandi.

### Kveikja og slökkva á biðstöðu

Þú kveikir og slekkur á biðstöðu með því að keyra `omarchy toggle suspend` í terminal. Það sýnir/felur bara valkostinn undir _Kerfi_ (eða `Super + Esc`), og þá geturðu séð hvort hann virkar áreiðanlega á kerfinu þínu. Ef ekki geturðu falið hann aftur með sömu skipun.

### Kveikja og slökkva á dvala

Þú setur upp dvala með því að keyra `omarchy hibernation setup` í terminal (hann er ekki í boði á Apple Silicon Macs). Dvali býr til /swap undirrúmmál á ræsidrifi þínu sem er jafnstórt og úthlutað vinnsluminni þitt, svo vertu viss um að þú hafir nóg laust pláss. Á 32GB vél þarftu alltaf 32GB+ laus fyrir þetta rúmmál. Dvali virkar bæði með systemd-boot og Limine, en ekki á meðan [Secure Boot](48-security.md#secure-boot) er kveikt.

Þegar hann hefur verið settur upp sérðu dvalavalkostinn undir _Kerfi_ (eða `Super + Esc`), og þá geturðu séð hvort hann virkar áreiðanlega á kerfinu þínu. Ef ekki geturðu fjarlægt hann aftur með því að keyra `omarchy hibernation remove`.
