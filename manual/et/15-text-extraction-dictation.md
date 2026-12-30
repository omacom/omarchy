# Teksti väljavõtmine ja dikteerimine

Kaks viisi teksti saamiseks ilma seda tippimata: võta see välja ükskõik millelt ekraanil või ütle see ette.

### Teksti väljavõtmine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil piirkond teksti väljavõtmiseks. Tesseract, avatud lähtekoodiga OCR (tekstituvastuse) mootor, teisendab seejärel valiku kiiresti tekstiks ja asetab selle lõikelauale. Siis vajutad lihtsalt `Super + V`, et kleepida. See on ka Omarchy menüüs jaotises _Käivita > Jäädvusta_ koos ülejäänud [jäädvustustööriistadega](14-screenshots-recording.md).

See on väga kasulik aadresside haaramiseks piltide jalustest või telefoninumbrite saamiseks veebilehtede pealkirjadesse põimitud tekstist.

![Teatis, mis kinnitab, et valikust saadud tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub fokuseeritud sisestusalasse. Või vajuta `Alt + Space`, et dikteerimine käivitada, ja uuesti, et see peatada.

Toetatud on neli dikteerimise taustaprogrammi (programmid, mis teevad transkriptsiooni) ja samad kiirklahvid töötavad igaühega neist. Vali üks Omarchy menüüs jaotise _Seadistus > Dikteerimine > Mootor_ kaudu. Taustaprogrammi valimine paigaldab selle vajaduse korral ja teeb sellest dikteerimise vaikeseade.

| Taustaprogramm | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Kõigis teistes keeltes värsketel paigaldustel vaikimisi, kasutab pilvetöötlust ilma võrguühenduseta mudelite allalaadimiseta | Selle enda seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Värsketel paigaldustel vaikimisi araabia, hiina, hollandi, inglise, prantsuse, saksa, kreeka, itaalia, jaapani, korea, poola, portugali, hispaania ja vietnami keeles ning see tunneb ise ära, millises neist sa räägid. Töötab täielikult sinu masinas, ilma konto või taustateenuseta. 430MB allalaadimine, lisaks umbes 440MB Intel Panther Lake'i puhul, kus see töötab NPU-l. Eemaldab ka „um“-id ja katkestatud alustused | Midagi seadistada pole. See tipib kõik korraga, kui lõpetad, või rääkimise ajal valikuga _Seadistus > Dikteerimine > Reaalajas_. Aknas, millesse dikteerid, olevad nimed tulevad õigesti välja, sest see loeb rääkimise ajal akent, ilma midagi salvestamata või kuhugi saatmata. Loetle teised nimed ja terminid, mida see valesti saab, jaotises _Seadistus > Dikteerimine > Sõnad_, üks reale. Kuulamise ajal peatuvad muusika ja videod, ülaribal kuvatakse mikrofoni ikoon ja akna allosas järgib kuma sinu häält |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinas. Laadib inglise keele baasmudeli, mis võtab 150MB | Muuda mudelit käsuga `voxtype setup model` ja muid seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinas. Laadib kõnemudeli seadistamise ajal alla ja töötab kasutajateenusena `hex.service` | Ava selle aken ülariba salveikoonilt või käivitades `hex`, et muuta mudelit ja muid seadeid |

Käivita `omarchy default dictation`, et näha, milline neist on valitud.

Mõned asjad, mida klahvide kohta teada:

- `Right Alt` käivitab dikteerimise ka koos teise muuteklahviga kasutades, seega kasuta Alt-klahvi vajavate kiirklahvide jaoks `Left Alt`.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas siis, kui selline paigutus on üks, millele sa ümber lülitud, hoia seda dikteerimiseks hetke üksinda all. Teise klahviga koos vajutatud AltGr tipib ikka oma märgi.
- Superwhisperi valimine keelab selle enda allhoidmise kiirklahvi ja seab selle enda lüliti kombinatsioonile `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt üht enda salvestuse kiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Kataloogis `~/.config/hypr/` pole Superwhisperi seadistust vaja.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikeseadeks, võib sul ikka olla `F9` rääkimiseks allhoidmiseks või `Super + Ctrl + X` dikteerimise lülitamiseks. Agentide paneel kasutab samuti kombinatsiooni `Super + Ctrl + X`. Nende klahvide vabastamiseks rakenduste ja paneeli jaoks eemalda kõik pärand-dikteerimise sidemed jaotisest _Seadistus > Klaviatuur > Klahvisidemed_.

Oma kiirklahvide ja skriptide jaoks kasuta käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustaprogramm tegeleb salvestamise ja transkriptsiooniga.

### Teise taustaprogrammi lisamine

Täiendavad taustaprogrammid saavad integreeruda Omarchyt muutmata:

- Paku `PATH`-il käivitatavat programmi nimega `omarchy-dictation-<backend>`, mis aktsepteerib argumente `start`, `stop` ja `toggle` ning tagastab kohe, rikke korral nullist erineva olekuga. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Paku seadistamiseks `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See seadistab pakkuja ja kutsub pärast edukat seadistust välja `omarchy-dictation-use <backend>`, mis peatab eelmise taustaprogrammi ja salvestab valiku.
- Taustaprogrammide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa menüükirje jaotise `setup.dictation.engine` alla Omarchy menüülaienduse kaudu, et kutsuda välja see valija.
- Valikuline töölaua integratsioon võib asuda failis `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
