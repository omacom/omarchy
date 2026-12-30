# Teksti eraldamine ja dikteerimine

Kaks viisi teksti saamiseks ilma seda tippimata: eralda see ükskõik millelt ekraanil või ütle see valjusti.

### Teksti eraldamine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil teksti eraldamiseks ala. Tesseract, avatud lähtekoodiga OCR (tekstituvastuse) mootor, teisendab valiku seejärel kiiresti tekstiks ja paneb selle lõikelauale. Seejärel vajutad lihtsalt `Super + V`, et kleepida. See on ka Omarchy menüüs _Trigger > Capture_ all koos ülejäänud [hõivetööriistadega](14-screenshots-recording.md).

See on väga kasulik aadresside haaramiseks piltide jalustes või veebisaitide pealkirjadesse lisatud telefoninumbrite saamiseks.

![Teatis, mis kinnitab, et valikust saadud tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub fokuseeritud sisestusalale. Või vajuta `Alt + Space`, et dikteerimine alustada, ja uuesti, et see peatada.

Toetatud on neli dikteerimise taustaprogrammi (programmid, mis transkribeerivad) ja samad kiirklahvid töötavad igaühega. Vali üks Omarchy menüüs _Setup > Dictation > Engine_ kaudu. Taustaprogrammi valimine installib selle vajaduse korral ja teeb sellest dikteerimise vaikevaliku.

| Taustaprogramm | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Vaikimisi uutel installidel kõigis teistes keeltes, kasutab pilvetöötlust ilma võrguühenduseta mudelite allalaadimiseta | Selle enda seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Vaikimisi uutel installidel araabia, hiina, hollandi, inglise, prantsuse, saksa, kreeka, itaalia, jaapani, korea, poola, portugali, hispaania ja vietnami keeles ning see tuvastab ise, millises neist sa räägid. Töötab täielikult sinu masinal, ilma konto või taustateenuseta. 430MB allalaadimine, lisaks umbes 440MB Intel Panther Lake'il, kus see töötab NPU-l. Eemaldab ka „um“-id ja valealgused | Midagi pole vaja seadistada. See tipib kõik korraga, kui lõpetad, või rääkimise ajal valikuga _Setup > Dictation > Live_. Loetle nimed ja terminid, mida see valesti saab, valiku _Setup > Dictation > Words_ all, üks reale. Kuulamise ajal peatuvad muusika ja videod, ülaribal kuvatakse mikrofoni ikoon ja akna allosas liigub helk sinu hääle järel |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinal. Laadib põhilise inglise keele mudeli, mis võtab 150MB | Muuda mudelit käsuga `voxtype setup model` ja muid seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinal. Laadib oma kõnemudeli seadistamise ajal alla ja töötab `hex.service` kasutajateenusena | Ava selle aken ülariba salveikoonilt või käivitades `hex`, et muuta mudelit ja muid seadeid |

Käivita `omarchy default dictation`, et näha, milline neist on valitud.

Mõned asjad, mida klahvide kohta teada:

- `Right Alt` käivitab dikteerimise ka siis, kui seda kasutatakse koos teise modifikaatoriga, nii et kasuta Alt-klahvi vajavate kiirklahvide jaoks `Left Alt` klahvi.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas siis, kui selline paigutus on üks, millele sa ümber lülitud, hoia seda dikteerimiseks hetke üksinda all. Koos teise klahviga vajutatud AltGr tipib ikka oma märgi.
- Superwhisperi valimine keelab selle enda allhoidmise kiirklahvi ja seab selle enda ümberlülituse klahvile `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt üht enda salvestuse kiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Kataloogis `~/.config/hypr/` pole Superwhisperi konfiguratsiooni vaja.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikevalikuks, võib sul endiselt olla `F9` vajuta-ja-räägi jaoks või `Super + Ctrl + X` dikteerimise ümberlülitamiseks. Agentide paneel kasutab samuti klahvi `Super + Ctrl + X`. Et need klahvid rakenduste ja paneeli jaoks vabastada, eemalda _Setup > Keyboard > Keybindings_ alt kõik pärandlikud dikteerimise seosed.

Oma kiirklahvide ja skriptide jaoks kasuta käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustaprogramm tegeleb salvestamise ja transkribeerimisega.

### Teise taustaprogrammi lisamine

Lisataustaprogrammid saavad integreeruda ilma Omarchy't muutmata:

- Paku `PATH`is käivitatavat faili nimega `omarchy-dictation-<backend>`, mis aktsepteerib käske `start`, `stop` ja `toggle` ja naaseb viivitamatult, veal nullist erineva olekuga. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Paku seadistamiseks `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See konfigureerib pakkuja ja kutsub pärast edukat seadistamist välja `omarchy-dictation-use <backend>`, mis peatab eelmise taustaprogrammi ja salvestab valiku.
- Taustaprogrammide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüülaienduse kaudu menüükirje `setup.dictation.engine` alla, et see valija välja kutsuda.
- Valikuline töölaua integratsioon võib asuda failis `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
