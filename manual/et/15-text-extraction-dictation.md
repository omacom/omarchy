# Teksti väljavõtmine ja dikteerimine

Kaks võimalust teksti saamiseks ilma seda tippimata: võta see välja ükskõik mille pealt ekraanil või ütle see ette.

### Teksti väljavõtmine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil teksti väljavõtmiseks piirkond. Tesseract, avatud lähtekoodiga OCR (tekstituvastuse) mootor, muudab selle valiku seejärel kiiresti tekstiks ja paneb selle lõikelauale. Siis vajutad lihtsalt `Super + V`, et kleepida. See on ka Omarchy menüüs _Trigger > Capture_ all koos ülejäänud [hõivamise tööriistadega](14-screenshots-recording.md).

See on väga kasulik aadresside haaramiseks piltide jalustest või telefoninumbrite saamiseks veebilehtede pealkirjadesse peidetuna.

![Teavitus, mis kinnitab, et valikust võetud tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub fokuseeritud sisestusalale. Või vajuta dikteerimise alustamiseks `Alt + Space` ja selle peatamiseks uuesti sama.

Toetatud on neli dikteerimise taustsüsteemi (programmi, mis transkribeerivad) ja samad kiirklahvid töötavad igaühega. Vali üks Omarchy menüüs _Setup > Defaults > Dictation_ kaudu. Taustsüsteemi valimine installib selle vajadusel ja teeb selle dikteerimise vaikeseadeks.

| Taustsüsteem | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Vaikeseade uutel installidel kõigis teistes keeltes, kasutab pilvetöötlust ilma ühenduseta mudelite allalaadimiseta | Selle enda seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Vaikeseade uutel installidel araabia, hiina, hollandi, inglise, prantsuse, saksa, kreeka, itaalia, jaapani, korea, poola, portugali, hispaania ja vietnami keeles ning see kuuleb ise, millises neist sa räägid. Töötab täielikult sinu masinal, ilma konto või taustateenuseta. 430MB allalaadimine, lisaks umbes 440MB Intel Panther Lake'il, kus see töötab NPU peal. Eemaldab ka „äh"-id ja valestardid | Midagi pole vaja seadistada. See kirjutab rääkimise ajal või kõik korraga, kui lõpetad käsuga `omarchy dictation live off`. Kuulamise ajal muusika ja videod peatuvad, ülemisel ribal kuvatakse mikrofoni ikoon ja akna allosas järgib kuma sinu häält |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinal. Laadib põhilise inglise keele mudeli, mis võtab 150MB | Muuda mudelit käsuga `voxtype setup model` ja muid seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinal. Laadib oma kõnemudeli seadistamise ajal alla ja töötab kasutajateenusena `hex.service` | Ava selle aken ülemisel ribal olevast salveikoonist või käivitades `hex`, et muuta mudelit ja muid seadeid |

Käivita `omarchy default dictation`, et näha, milline neist on valitud.

Mõned asjad, mida klahvide kohta teada:

- `Right Alt` käivitab dikteerimise ka siis, kui seda kasutatakse koos teise muuteklahviga, nii et kasuta Alt-i vajavate kiirklahvide puhul `Left Alt`.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas siis, kui selline paigutus on üks neist, millele sa ümber lülitud, hoia seda dikteerimiseks hetk üksinda all. AltGr-i koos teise klahviga vajutamine kirjutab ikka selle märgi.
- Superwhisperi valimine keelab selle enda allhoidmise kiirklahvi ja seab selle enda sisse-väljalülituse kombinatsiooniks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt üht enda salvestamise kiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Failis `~/.config/hypr/` pole Superwhisperi seadistamine vajalik.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikeseadeks, võib sul ikka olla kõne ajal vajutamiseks `F9` või dikteerimise sisse-väljalülitamiseks `Super + Ctrl + X`. Agentide paneel kasutab ka `Super + Ctrl + X`. Nende klahvide vabastamiseks rakenduste ja paneeli jaoks eemalda kõik pärand-dikteerimise seosed menüüs _Setup > Keyboard > Keybindings_.

Kasuta oma kiirklahvide ja skriptide jaoks käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustsüsteem tegeleb salvestamise ja transkribeerimisega.

### Teise taustsüsteemi lisamine

Täiendavad taustsüsteemid saavad integreeruda Omarchy't muutmata:

- Paku `PATH`-il käivitatavat programmi nimega `omarchy-dictation-<backend>`, mis aktsepteerib käske `start`, `stop` ja `toggle` ning tagastab kohe, rikke korral nullist erineva olekuga. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Paku seadistamiseks programmi `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See seadistab pakkuja ja kutsub pärast edukat seadistamist programmi `omarchy-dictation-use <backend>`, mis peatab eelmise taustsüsteemi ja salvestab valiku.
- Taustsüsteemi nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüü laienduse kaudu menüükirje Defaults, et kutsuda seda valijat.
- Valikuline töölauaga integreerimine võib asuda failis `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
