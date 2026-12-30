# Teksti väljavõtmine ja dikteerimine

Kaks viisi teksti saamiseks ilma tippimata: võta see välja ükskõik millelt ekraanil või räägi see.

### Teksti väljavõtmine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil piirkond teksti väljavõtmiseks. Tesseract, avatud lähtekoodiga OCR (tekstituvastuse) mootor, teisendab selle valiku seejärel kiiresti tekstiks ja paneb selle lõikelauale. Siis vajutad lihtsalt `Super + V`, et kleepida. See on ka Omarchy menüüs _Päästik > Hõive_ all koos ülejäänud [jäädvustustööriistadega](14-screenshots-recording.md).

See on väga abiks aadresside haaramisel piltide jalustest või veebisaitide pealkirjadesse manustatud telefoninumbrite puhul.

![Teade, mis kinnitab, et valikust pärit tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub fokuseeritud sisestusalale. Või vajuta `Alt + Space`, et dikteerimist alustada, ja uuesti, et lõpetada.

Toetatud on neli dikteerimise taustaprogrammi (programmid, mis teevad transkribeerimise) ja samad kiirklahvid töötavad igaühega. Vali üks Omarchy menüüst _Seadistus > Dikteerimine > Mootor_ kaudu. Taustaprogrammi valimine paigaldab selle vajadusel ja teeb sellest dikteerimise vaikeseade.

| Taustaprogramm | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Vaikimisi valik värsketel paigaldustel kõigis teistes keeltes, kus `Alt + Space` esmakordne vajutamine selle paigaldab (65MB suurune allalaadimine). Kasutab pilvetöötlust, ilma et oleks vaja võrguühenduseta mudeleid alla laadida | Selle enda seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Vaikimisi valik värsketel paigaldustel araabia, hiina, hollandi, inglise, prantsuse, saksa, kreeka, itaalia, jaapani, korea, poola, portugali, hispaania ja vietnami keeles ning see tunneb ise ära, millist neist sa räägid. Töötab täielikult sinu masinas, ilma konto või taustateenuseta. 430MB suurune allalaadimine, lisaks umbes 440MB Intel Panther Lake puhul, kus see töötab NPU-l. Eemaldab ka "um"-id ja valestardid | Midagi pole vaja seadistada. See tipib kõik korraga, kui lõpetad, või rääkimise ajal valikuga _Seadistus > Dikteerimine > Otse_. Nimed aknas, kuhu sa dikteerid, tulevad õigesti välja, kuna see loeb rääkimise ajal akent, ilma midagi salvestamata või saatmata. Loetle muud nimed ja terminid, milles see eksib, jaotises _Seadistus > Dikteerimine > Sõnad_, üks reale. Kuulamise ajal muusika ja videod peatuvad, ülemisel ribal kuvatakse mikrofoni ikoon ja akna alumises servas järgib sinu häält helendus |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinas. Laadib inglise keele baasmudeli, mis võtab 150MB | Muuda mudelit käsuga `voxtype setup model` ja muid seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinas. Laadib seadistamise ajal alla oma kõnemudeli ja töötab `hex.service` kasutajateenusena | Ava selle aken ülemisel ribal asuvalt salveikoonilt või käivitades `hex`, et muuta mudelit ja muid seadeid |

Käivita `omarchy default dictation`, et näha, milline neist on valitud.

Mõned asjad, mida klahvide kohta teada:

- `Right Alt` käivitab dikteerimise ka siis, kui seda kasutatakse koos teise modifikaatoriga, seega kasuta `Left Alt` kiirklahvide jaoks, mis vajavad Alt.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas siis, kui selline paigutus on üks, millele sa ümber lülitud, hoia seda hetke omaette all, et dikteerida. AltGr koos teise klahviga vajutatuna tipib endiselt selle märgi.
- Superwhisperi valimine keelab selle enda allhoidmise kiirklahvi ja seab selle enda lüliti väärtuseks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt ühte oma salvestuskiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Superwhisperi seadistust pole `~/.config/hypr/` all vaja.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikevalikuks, võib sul endiselt olla `F9` vajuta-ja-räägi jaoks või `Super + Ctrl + X` dikteerimise lülitamiseks. Agentide paneel kasutab samuti `Super + Ctrl + X`. Et vabastada need klahvid rakenduste ja paneeli jaoks, eemalda kõik pärand dikteerimise seosed jaotisest _Seadistus > Klaviatuur > Klahviseosed_.

Oma kiirklahvide ja skriptide jaoks kasuta `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustaprogramm tegeleb salvestamise ja transkribeerimisega.

### Teise taustaprogrammi lisamine

Täiendavad taustaprogrammid saavad integreeruda Omarchyt muutmata:

- Paku `PATH`-il käivitatavat faili nimega `omarchy-dictation-<backend>`, mis aktsepteerib `start`, `stop` ja `toggle` ning tagastab kiiresti, tõrke korral nullist erineva olekuga. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Paku seadistamiseks `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See seadistab pakkuja ja kutsub pärast edukat seadistamist `omarchy-dictation-use <backend>`, mis peatab eelmise taustaprogrammi ja salvestab valiku.
- Taustaprogrammide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüülaienduse kaudu menüükirje `setup.dictation.engine` alla, et seda valijat kutsuda.
- Valikuline töölaua integreerimine võib asuda asukohas `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
