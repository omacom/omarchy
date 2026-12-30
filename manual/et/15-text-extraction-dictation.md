# Teksti eraldamine ja dikteerimine

Kaks viisi, kuidas saada teksti ilma seda tippimata: võta see välja ükskõik mille pealt ekraanil või ütle see valjusti.

### Teksti eraldamine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil piirkond teksti eraldamiseks. Avatud lähtekoodiga OCR (tekstitundmise) mootor Tesseract muudab selle valiku seejärel kiiresti tekstiks ja paneb selle lõikelauale. Siis vajutad lihtsalt `Super + V`, et kleepida. See on ka Omarchy menüüs _Trigger > Capture_ all koos ülejäänud [hõivevahenditega](14-screenshots-recording.md).

See aitab väga hästi haarata aadresse piltide jalustest või telefoninumbreid, mis on veebilehtede pealkirjades sees.

![Teavitus, mis kinnitab, et valikust võetud tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub fokuseeritud sisestusalale. Või vajuta dikteerimise alustamiseks `Alt + Space` ja peatamiseks uuesti sama.

Toetatud on neli dikteerimise taustaprogrammi (programmid, mis teevad transkribeerimise) ja samad kiirklahvid töötavad igaühega. Vali üks Omarchy menüüs _Setup > Defaults > Dictation_ kaudu. Taustaprogrammi valimine installib selle vajaduse korral ja teeb sellest dikteerimise vaikeseade.

| Taustaprogramm | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Vaikeseade värsketel installidel kõigis teistes keeltes, kasutab pilvetöötlust, nii et võrguühenduseta mudeleid pole vaja alla laadida | Selle enda seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Vaikeseade värsketel installidel araabia, hiina, hollandi, inglise, prantsuse, saksa, kreeka, itaalia, jaapani, korea, poola, portugali, hispaania ja vietnami keeles ning see tunneb ise ära, millist neist sa räägid. Töötab täielikult sinu masinas, ilma konto või taustateenuseta. 430MB allalaadimine, lisaks umbes 440MB Intel Panther Lake puhul, kus see töötab NPU peal. Eemaldab ka „um“-id ja valestardid | Midagi pole vaja seadistada. See tipib kõik korraga, kui lõpetad, või rääkimise ajal käsuga `omarchy dictation live on`. Kuulamise ajal peatuvad muusika ja videod, ülaribal ilmub mikrofoni ikoon ja akna allosas liigub sinu häälega kaasa helendus |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinas. Laadib inglise keele baasmudeli, mis võtab 150MB | Muuda mudelit käsuga `voxtype setup model` ja teisi seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinas. Laadib seadistamise ajal alla oma kõnemudeli ja töötab `hex.service` kasutajateenusena | Ava selle aken ülaribal oleva salveikooni kaudu või käivitades `hex`, et muuta mudelit ja teisi seadeid |

Käivita `omarchy default dictation`, et näha, milline neist on valitud.

Mõned asjad, mida klahvide kohta teada:

- `Right Alt` käivitab dikteerimise ka siis, kui seda kasutatakse koos teise muuteklahviga, nii et kasuta Alt-klahvi vajavate kiirklahvide jaoks `Left Alt` klahvi.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, kaasa arvatud juhul, kui selline paigutus on üks neist, millele sa ümber lülitud, hoia seda dikteerimiseks hetke üksinda all. Koos teise klahviga vajutatud AltGr tipib ikka oma märgi.
- Superwhisperi valimine keelab selle enda allhoidmise kiirklahvi ja seab selle enda lülitusklahviks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt ühte enda salvestuse kiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Kataloogis `~/.config/hypr/` pole Superwhisperi seadistust vaja.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikeseadeks, võib sul ikka veel olla push-to-talk jaoks `F9` või dikteerimise sisse- ja väljalülitamiseks `Super + Ctrl + X`. Agentide paneel kasutab samuti `Super + Ctrl + X`. Nende klahvide vabastamiseks rakenduste ja paneeli jaoks eemalda kõik pärand-dikteerimise seosed jaotisest _Setup > Keyboard > Keybindings_.

Oma kiirklahvide ja skriptide jaoks kasuta käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustaprogramm tegeleb salvestamise ja transkribeerimisega.

### Veel ühe taustaprogrammi lisamine

Täiendavad taustaprogrammid saavad integreeruda ilma Omarchy muutmata:

- Paku `PATH` peal käivitatavat faili nimega `omarchy-dictation-<backend>`, mis aktsepteerib käske `start`, `stop` ja `toggle` ning naaseb viivitamata, rikke korral nullist erineva olekuga. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Paku seadistamiseks `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See seadistab pakkuja ja kutsub pärast edukat seadistamist välja `omarchy-dictation-use <backend>`, mis peatab eelmise taustaprogrammi ja salvestab valiku.
- Taustaprogrammide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüülaienduse kaudu Defaults menüükirje, et kutsuda välja see valija.
- Valikuline töölauaintegratsioon võib asuda failis `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
