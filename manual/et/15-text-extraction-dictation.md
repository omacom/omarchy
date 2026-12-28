# Teksti ekstraheerimine ja dikteerimine

Kaks viisi, kuidas teksti tippimata kätte saada: tõmba see ekraanil olevast mis tahes asjast välja või ütle see valjusti.

### Teksti ekstraheerimine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil teksti ekstraheerimiseks piirkond. Tesseract, avatud lähtekoodiga OCR (tekstituvastuse) mootor, teisendab seejärel valiku kiiresti tekstiks ja paneb selle lõikelauale. Seejärel vajuta lihtsalt kleepimiseks `Super + V`. See on ka Omarchy menüüs _Trigger > Capture_ all koos ülejäänud [hõivavahenditega](14-screenshots-recording.md).

See on väga abiks aadresside haaramisel piltide jalustest või telefoninumbrite puhul, mis on veebisaitide pealkirjadesse peidetud.

![Teade, mis kinnitab, et valikust saadud tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub lahti laskmise hetkel fokuseeritud sisestusalasse. Või vajuta dikteerimise alustamiseks `Alt + Space` ja uuesti lõpetamiseks.

Toetatud on neli dikteerimise taustaprogrammi (programmid, mis teevad transkribeerimise) ja samad kiirklahvid töötavad kõigiga. Vali üks Omarchy menüüs _Setup > Defaults > Dictation_ kaudu. Taustaprogrammi valimine installib selle vajadusel ja teeb selle dikteerimise vaikeseadeks.

| Taustaprogramm | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Vaikimisi uutel installidel, kasutab pilvetöötlust ilma võrguühenduseta mudelite allalaadimiseta | Selle oma seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Töötab täielikult sinu masinas, ilma konto või taustateenuseta. 420MB allalaadimine. Eemaldab ka „um“-id ja valed algused, ainult inglise keeles | Midagi pole vaja seadistada. Kuulamise ajal ilmub ülemisele ribale mikrofoni ikoon ja akna allservas järgib kuma sinu häält |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinas. Laadib ingliskeelse baasmudeli, mis võtab 150MB | Muuda mudelit käsuga `voxtype setup model` ja muid seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinas. Laadib seadistamise ajal alla oma kõnemudeli ja töötab `hex.service` kasutajateenusena | Ava selle aken ülemisel ribal olevast salveikoonist või käivitades `hex`, et muuta mudelit ja muid seadeid |

Käivita `omarchy default dictation`, et näha, milline on valitud.

Klahvide kohta tasub teada mõnda asja:

- `Right Alt` käivitab dikteerimise ka koos teise modifikaatoriga kasutades, seega kasuta Alt-i vajavate kiirklahvide puhul `Left Alt`-i.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas siis, kui selline paigutus on üks neist, millele sa ümber lülitud, hoia seda dikteerimiseks korraks üksinda all. AltGr koos teise klahviga vajutatuna sisestab ikkagi selle märgi.
- Superwhisperi valimine keelab selle oma allhoidmise kiirklahvi ja seab selle oma lülitusklahviks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt ühte oma salvestuse kiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Superwhisperi seadistamist pole failis `~/.config/hypr/` vaja.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikeseadeks, võib sul ikka olla `F9` vajuta-ja-räägi jaoks või `Super + Ctrl + X` dikteerimise lülitamiseks. Agentide paneel kasutab ka `Super + Ctrl + X`. Nende klahvide vabastamiseks rakenduste ja paneeli jaoks eemalda kõik pärand dikteerimise sidemed _Setup > Keyboard > Keybindings_ alt.

Oma kiirklahvide ja skriptide jaoks kasuta `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustaprogramm tegeleb salvestamise ja transkribeerimisega.

### Teise taustaprogrammi lisamine

Täiendavad taustaprogrammid saavad integreeruda Omarchy-t muutmata:

- Paku `PATH`-is käivitatavat faili nimega `omarchy-dictation-<backend>`, mis aktsepteerib `start`, `stop` ja `toggle` ning naaseb kohe, vea korral nullist erineva olekuga. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Paku seadistamiseks `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See seadistab pakkuja ja kutsub pärast edukat seadistamist `omarchy-dictation-use <backend>`, mis peatab eelmise taustaprogrammi ja salvestab valiku.
- Taustaprogrammide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüülaienduse kaudu Defaults menüü kirje, et seda valijat kutsuda.
- Valikuline töölaua integratsioon võib asuda failis `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
