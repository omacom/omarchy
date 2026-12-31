# Teksti väljavõtmine ja dikteerimine

Kaks viisi teksti saamiseks ilma seda tippimata: võta see välja ükskõik millelt ekraanil või ütle see valjusti.

### Teksti väljavõtmine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil teksti väljavõtmiseks piirkond. Tesseract, avatud lähtekoodiga OCR (tekstitundmise) mootor, teisendab seejärel selle valiku kiiresti tekstiks ja asetab selle lõikelauale. Seejärel vajuta lihtsalt `Super + V`, et kleepida. See on ka Omarchy menüüs _Trigger > Capture_ all koos ülejäänud [ekraanipildi tööriistadega](14-screenshots-recording.md).

See on väga kasulik aadresside haaramiseks piltide jalustest või veebisaitide pealkirjadesse peidetud telefoninumbritest.

![Teatis, mis kinnitab, et valikust pärit tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub fookuses olevasse sisestusalasse. Või vajuta `Alt + Space`, et dikteerimist alustada, ja uuesti, et see peatada.

Toetatud on kolm dikteerimise taustaprogrammi (programmid, mis transkribeerimise teevad) ja samad kiirklahvid töötavad igaühega. Vali üks Omarchy menüüs _Setup > Dictation > Engine_ kaudu. Taustaprogrammi valimine installib selle vajadusel ja teeb sellest dikteerimise vaikevaliku.

| Taustaprogramm | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Vaikevalik uutel installidel kõigis muudes keeltes, kus `Alt + Space` esmakordne vajutamine selle installib (65MB allalaadimine). Kasutab pilvetöötlust ilma võrguühenduseta mudelite allalaadimiseta | Selle oma seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Vaikevalik uutel installidel araabia, hiina, hollandi, inglise, prantsuse, saksa, kreeka, itaalia, jaapani, korea, poola, portugali, hispaania ja vietnami keeles ning see kuuleb ise, millises neist sa räägid. Töötab täielikult sinu masinas, ilma konto või taustateenuseta. 430MB allalaadimine, pluss umbes 440MB Intel Panther Lake puhul, kus see töötab NPU peal. Eemaldab ka "um"-id ja valestardid | Pole midagi seadistada. See tipib kõik korraga, kui sa peatad, või rääkimise ajal valikuga _Setup > Dictation > Live_. Nimed aknas, kuhu sa dikteerid, tulevad õigesti välja, kuna see loeb rääkimise ajal akent, ilma midagi salvestamata või saatmata. Loetle muud nimed ja terminid, mida see valesti saab, valikus _Setup > Dictation > Words_, üks rea kohta. Kuulamise ajal muusika ja videod peatuvad, ülaribal kuvatakse mikrofoni ikoon ja akna alumises servas liigub kuma sinu hääle järgi |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinas. Laadib seadistamise ajal alla oma kõnemudeli ja töötab `hex.service` kasutajateenusena | Ava selle aken ülaribal oleva salveikooni kaudu või käivitades `hex`, et muuta mudelit ja muid seadeid |

Käivita `omarchy default dictation`, et näha, milline neist on valitud.

Mõned asjad, mida klahvide kohta teada:

- `Right Alt` käivitab dikteerimise ka siis, kui seda kasutatakse koos teise modifikaatoriga, seega kasuta Alt-i vajavate kiirklahvide puhul `Left Alt`-i.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas juhul, kui selline paigutus on üks neist, millele sa ümber lülitud, hoia seda dikteerimiseks hetke üksinda all. AltGr koos teise klahviga vajutatuna tipib endiselt selle märki.
- Superwhisperi valimine keelab selle enda allhoidmise kiirklahvi ja seab selle enda lülitiks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt ühte enda salvestamise kiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Superwhisperi konfiguratsiooni pole vaja kaustas `~/.config/hypr/`.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikevalikuks, võib sul endiselt olla `F9` push-to-talk jaoks või `Super + Ctrl + X` dikteerimise sisse-välja lülitamiseks. Agentide paneel kasutab samuti `Super + Ctrl + X`. Nende klahvide vabastamiseks rakenduste ja paneeli jaoks eemalda kõik pärand-dikteerimise seosed valikust _Setup > Keyboard > Keybindings_.

Oma kiirklahvide ja skriptide jaoks kasuta käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustaprogramm tegeleb salvestamise ja transkribeerimisega.

### Teise taustaprogrammi lisamine

Täiendavad taustaprogrammid saavad integreeruda ilma Omarchy-t muutmata:

- Esita `PATH`-is käivitatav fail nimega `omarchy-dictation-<backend>`, mis aktsepteerib käske `start`, `stop` ja `toggle` ning naaseb kohe, vea korral nullist erineva olekuga. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Esita seadistamiseks `omarchy-install-dictation-<backend>`; selle käivitab `omarchy default dictation <backend>`. See konfigureerib pakkuja ja kutsub pärast edukat seadistamist `omarchy-dictation-use <backend>`, mis peatab eelmise taustaprogrammi ja salvestab valiku.
- Taustaprogrammide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüülaienduse kaudu menüükirje jaotise `setup.dictation.engine` alla, et seda valijat kutsuda.
- Valikuline töölauaintegratsioon võib asuda asukohas `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
