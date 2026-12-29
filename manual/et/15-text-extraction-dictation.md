# Teksti eraldamine ja dikteerimine

Kaks võimalust teksti saamiseks ilma seda trükkimata: tõmba see välja ükskõik mille pealt ekraanil või ütle see ette.

### Teksti eraldamine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil teksti eraldamiseks ala. Tesseract, avatud lähtekoodiga OCR (tekstituvastuse) mootor, teisendab seejärel valiku kiiresti tekstiks ja asetab selle lõikelauale. Seejärel vajuta kleepimiseks lihtsalt `Super + V`. Selle leiad ka Omarchy menüüst _Trigger > Capture_ alt koos ülejäänud [jäädvustustööriistadega](14-screenshots-recording.md).

See on väga kasulik aadresside haaramiseks piltide jalustest või telefoninumbrite väljavõtmiseks veebilehtede pealkirjadesse põimitud tekstist.

![Teavitus, mis kinnitab, et valikust eraldatud tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub fokuseeritud sisestusalasse. Või vajuta dikteerimise alustamiseks `Alt + Space` ja peatamiseks vajuta seda uuesti.

Toetatud on neli dikteerimise backend'i (programmi, mis transkribeerimise ära teevad) ja samad kiirklahvid töötavad igaühega. Vali üks Omarchy menüüst _Setup > Defaults > Dictation_. Backend'i valimine installib selle vajadusel ja teeb sellest dikteerimise vaikeseade.

| Backend | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Vaikimisi valik uutel installidel kõigis teistes keeltes, kasutab pilvetöötlust, nii et võrguühenduseta mudeleid alla laadima ei pea | Selle enda seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Vaikimisi valik uutel installidel, kui keeleks on araabia, hiina, hollandi, inglise, prantsuse, saksa, kreeka, itaalia, jaapani, korea, poola, portugali, hispaania või vietnami keel, ja see tunneb ise ära, millises neist sa räägid. Töötab täielikult sinu masinas, ilma konto või taustateenuseta. Allalaadimine on 430MB, lisaks umbes 440MB Intel Panther Lake'i puhul, kus see töötab NPU peal. Eemaldab ka „um“-id ja poolelijäänud alustused | Midagi seadistada pole vaja. See trükib iga pausi ajal, samal ajal kui sa räägid. Kuulamise ajal peatuvad muusika ja videod, ülemisel ribal kuvatakse mikrofoni ikoon ja akna allosas liigub helend sinu hääle järgi |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinas. Laadib inglise keele baasmudeli, mis võtab 150MB | Mudelit saad vahetada käsuga `voxtype setup model` ja muid seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinas. Laadib seadistamise ajal alla oma kõnemudeli ja töötab `hex.service` kasutajateenusena | Mudeli ja muude seadete muutmiseks ava selle aken ülemise riba salveikoonilt või käivita `hex` |

Käiviita `omarchy default dictation`, et näha, milline on valitud.

Klahvide kohta tasub teada mõnda asja:

- `Right Alt` käivitab dikteerimise ka siis, kui seda kasutatakse koos teise modifikaatoriga, nii et Alt-klahvi vajavate kiirklahvide jaoks kasuta `Left Alt`.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas siis, kui selline paigutus on üks neist, millele sa ümber lülitud, hoia seda dikteerimiseks hetke üksinda all. AltGr koos teise klahviga vajutatuna trükib ikka oma märgi.
- Superwhisperi valimine keelab selle enda allhoidmise kiirklahvi ja seab selle enda lülitusklahviks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt ühte oma salvestuse kiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Kaustas `~/.config/hypr/` pole Superwhisperi seadistust vaja.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikeseadeks, võib sul ikka veel olla push-to-talk jaoks `F9` või dikteerimise sisse- ja väljalülitamiseks `Super + Ctrl + X`. Agentide paneel kasutab ka `Super + Ctrl + X`. Nende klahvide vabastamiseks rakenduste ja paneeli jaoks eemalda kõik pärand-dikteerimise seosed menüüst _Setup > Keyboard > Keybindings_.

Oma kiirklahvide ja skriptide jaoks kasuta käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud backend tegeleb salvestamise ja transkribeerimisega.

### Teise backend'i lisamine

Täiendavad backend'id saavad integreeruda ilma Omarchy't muutmata:

- Paku `PATH` peal käivitatavat faili nimega `omarchy-dictation-<backend>`, mis aktsepteerib käske `start`, `stop` ja `toggle` ning tagastab tulemuse kohe, vea korral nullist erineva olekuga. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Paku seadistamiseks `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See seadistab pakkuja ja kutsub pärast edukat seadistamist välja `omarchy-dictation-use <backend>`, mis peatab eelmise backend'i ja salvestab valiku.
- Backend'ide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa selle valija väljakutsumiseks Omarchy menüülaienduse kaudu menüü Defaults kirje.
- Valikuline töölaua integratsioon võib asuda failis `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
