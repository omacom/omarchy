# Teksti eraldamine ja dikteerimine

Kaks võimalust teksti saamiseks ilma seda tippimata: tõmba see välja ükskõik millelt ekraanil või ütle see valjusti.

### Teksti eraldamine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil teksti eraldamiseks piirkond. Tesseract, avatud lähtekoodiga OCR-i (tekstituvastuse) mootor, muudab selle valiku seejärel kiiresti tekstiks ja paneb selle lõikelauale. Siis vajutad lihtsalt kleepimiseks `Super + V`. See asub ka Omarchy menüüs jaotuses _Trigger > Capture_ koos ülejäänud [jäädvustustööriistadega](14-screenshots-recording.md).

See on väga kasulik aadresside haaramiseks piltide jalustest või veebisaitide pealkirjadesse manustatud telefoninumbritest.

![Teavitus, mis kinnitab, et valikust pärit tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub lahti laskmisel fokuseeritud sisestusalasse. Või vajuta dikteerimise alustamiseks `Alt + Space` ja uuesti selle peatamiseks.

Toetatud on neli dikteerimise taustasüsteemi (programmid, mis teevad transkribeerimise) ja samad kiirklahvid töötavad igaühega neist. Vali üks Omarchy menüüs jaotuse _Setup > Defaults > Dictation_ kaudu. Taustasüsteemi valimine installib selle vajaduse korral ja teeb sellest dikteerimise vaikeseade.

| Taustasüsteem | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Vaikimisi uutel installidel, kasutab pilvetöötlust ilma võrguühenduseta mudelite allalaadimiseta | Selle enda seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Töötab täielikult sinu masinas, ilma konto või taustateenuseta. 430MB allalaadimine, lisaks umbes 440MB Intel Panther Lake'i puhul, kus see töötab NPU-l. Eemaldab ka „um“-id ja valestardid | Midagi pole vaja seadistada. Kuulamise ajal ilmub ülemisele ribale mikrofoni ikoon ja akna allosas järgib kuma sinu häält |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinas. Laadib inglise keele baasmudeli, mis võtab 150MB | Muuda mudelit käsuga `voxtype setup model` ja muid seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinas. Laadib seadistamise ajal alla oma kõnemudeli ja töötab `hex.service` kasutajateenusena | Ava selle aken ülemisel ribal olevast salveikoonist või käivitades `hex`, et muuta mudelit ja muid seadeid |

Käivita `omarchy default dictation`, et näha, milline neist on valitud.

Klahvide kohta tasub teada mõnda asja:

- `Right Alt` käivitab dikteerimise ka koos teise modifikaatoriga kasutamisel, nii et kasuta Alt-i vajavate kiirklahvide jaoks `Left Alt`-i.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas siis, kui selline paigutus on üks neist, millele sa ümber lülitud, hoia seda dikteerimiseks korraks üksi all. Koos teise klahviga vajutatud AltGr tipib ikka oma märgi.
- Superwhisperi valimine keelab selle enda allhoidmise kiirklahvi ja seab selle enda lülitiks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt üht oma salvestuskiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Kataloogis `~/.config/hypr/` pole Superwhisperi konfiguratsiooni vaja.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikeseadeks, võib sul ikka olla `F9` vajuta-ja-räägi režiimi jaoks või `Super + Ctrl + X` dikteerimise lülitamiseks. Agentide paneel kasutab ka `Super + Ctrl + X`-i. Nende klahvide vabastamiseks rakenduste ja paneeli jaoks eemalda kõik päranddikteerimise seosed jaotisest _Setup > Keyboard > Keybindings_.

Oma kiirklahvide ja skriptide jaoks kasuta käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustasüsteem tegeleb salvestamise ja transkribeerimisega.

### Teise taustasüsteemi lisamine

Täiendavad taustasüsteemid saavad integreeruda Omarchy't muutmata:

- Paku `PATH`-is käivitatavat faili nimega `omarchy-dictation-<backend>`, mis aktsepteerib käske `start`, `stop` ja `toggle` ning tagastab kiiresti, vea korral nullist erineva olekuga. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Paku seadistamiseks `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See konfigureerib pakkuja ja kutsub pärast edukat seadistamist `omarchy-dictation-use <backend>`, mis peatab eelmise taustasüsteemi ja salvestab valiku.
- Taustasüsteemide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüülaienduse kaudu Defaults-menüü kirje selle valija kutsumiseks.
- Valikuline töölauaintegratsioon võib asuda failis `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
