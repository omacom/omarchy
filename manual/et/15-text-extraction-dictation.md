# Teksti eraldamine ja dikteerimine

Teksti saamiseks ilma tippimata on kaks võimalust: võta see ükskõik millelt ekraanil või ütle see valjusti.

### Teksti eraldamine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil teksti eraldamiseks piirkond. Tesseract, avatud lähtekoodiga OCR (tekstituvastuse) mootor, teisendab selle valiku seejärel kiiresti tekstiks ja asetab selle lõikelauale. Seejärel vajuta lihtsalt kleepimiseks `Super + V`. See on ka Omarchy menüüs _Trigger > Capture_ all koos ülejäänud [pildistamisvahenditega](14-screenshots-recording.md).

See on väga kasulik aadresside haaramiseks piltide jalustest või telefoninumbrite haaramiseks veebilehtede pealkirjadesse peidetuna.

![Teade, mis kinnitab, et valikust eraldatud tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub selle lahti laskmisel fokuseeritud sisestusalale. Või vajuta dikteerimise alustamiseks `Alt + Space` ja uuesti selle peatamiseks.

Toetatud on neli dikteerimise taustaprogrammi (programmid, mis teevad transkribeerimise) ja samad kiirklahvid töötavad igaühega. Vali üks Omarchy menüüs _Setup > Defaults > Dictation_ kaudu. Taustaprogrammi valimine installib selle vajaduse korral ja teeb selle dikteerimise vaikeseadeks.

| Taustaprogramm | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Vaikimisi valik värsketel installidel kõigis teistes keeltes; kasutab pilvetöötlust, ilma et oleks vaja võrguühenduseta kasutamiseks mudeleid alla laadida | Selle enda seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Vaikimisi valik värsketel installidel araabia, hiina, hollandi, inglise, prantsuse, saksa, kreeka, itaalia, jaapani, korea, poola, portugali, hispaania ja vietnami keeles ning see tunneb ise ära, millist neist räägid. Töötab täielikult sinu masinas, ilma konto ega taustateenuseta. 430 MB allalaadimine, lisaks umbes 440 MB Intel Panther Lake'i puhul, kus see töötab NPU-l. Eemaldab ka „um“-id ja valealgused | Midagi pole vaja seadistada. Samal ajal kui see kuulab, peatuvad muusika ja videod, ülemisel ribal kuvatakse mikrofoni ikoon ja akna allservas liigub sinu häält järgiv helendus |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinas. Laadib inglise keele baasmudeli, mis võtab 150 MB | Muuda mudelit käsuga `voxtype setup model` ja teisi seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinas. Laadib seadistamise ajal alla oma kõnemudeli ja töötab kasutajateenusena `hex.service` | Ava selle aken ülemisel ribal asuvalt salveikoonilt või käivitades mudeli ja teiste seadete muutmiseks käsu `hex` |

Käivita `omarchy default dictation`, et näha, milline neist on valitud.

Mõned asjad, mida klahvide kohta teada:

- `Right Alt` käivitab dikteerimise ka koos teise modifikaatoriga kasutamisel, seega kasuta Alt-klahvi vajavate kiirklahvide jaoks `Left Alt`.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas siis, kui selline paigutus on üks neist, millele ümber lülitud, hoia seda dikteerimiseks hetke üksinda all. AltGr koos teise klahviga vajutatuna tipib ikka oma märgi.
- Superwhisperi valimine keelab selle enda allhoidmise kiirklahvi ja seab selle enda lülitusklahviks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest lahus. Superwhisper nõuab vähemalt ühte enda salvestuskiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Failis `~/.config/hypr/` pole Superwhisperi seadistust vaja.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikeklahviks, võib sul ikka olla `F9` all hoides rääkimiseks või `Super + Ctrl + X` dikteerimise lülitamiseks. Ka agentide paneel kasutab klahve `Super + Ctrl + X`. Et vabastada need klahvid rakenduste ja paneeli jaoks, eemalda kõik pärand-dikteerimise seosed jaotisest _Setup > Keyboard > Keybindings_.

Oma kiirklahvide ja skriptide jaoks kasuta käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustaprogramm tegeleb salvestamise ja transkribeerimisega.

### Teise taustaprogrammi lisamine

Täiendavad taustaprogrammid saavad integreeruda ilma Omarchy muutmata:

- Esita `PATH`-is käivitatav fail nimega `omarchy-dictation-<backend>`, mis aktsepteerib käske `start`, `stop` ja `toggle`, tagastab vastuse viivitamatult ning vea korral nullist erineva oleku. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Esita seadistamiseks `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See seadistab pakkuja ja kutsub pärast edukat seadistamist `omarchy-dictation-use <backend>`, mis peatab eelmise taustaprogrammi ja salvestab valiku.
- Taustaprogrammide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüü laienduse kaudu menüü Defaults kirje selle valija kutsumiseks.
- Valikuline töölauaintegratsioon võib asuda failis `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
