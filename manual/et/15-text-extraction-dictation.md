# Teksti eraldamine ja dikteerimine

Kaks viisi teksti saamiseks ilma seda tippimata: võta see välja ükskõik milliselt ekraanil olevalt asjalt või ütle see valjusti.

### Teksti eraldamine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil piirkond teksti eraldamiseks. Tesseract, avatud lähtekoodiga OCR (tekstitundmise) mootor, teisendab selle valiku seejärel kiiresti tekstiks ja paneb selle lõikelauale. Seejärel vajutad lihtsalt `Super + V`, et kleepida. See on ka Omarchy menüüs _Trigger > Capture_ all koos ülejäänud [hõivevahenditega](14-screenshots-recording.md).

See on väga abiks aadresside haaramisel piltide jalustest või telefoninumbrite puhul, mis on põimitud veebilehtede pealkirjadesse.

![Teade, mis kinnitab, et valikust saadud tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub fokuseeritud sisestusalasse. Või vajuta `Alt + Space`, et alustada dikteerimist, ja uuesti, et lõpetada.

Toetatud on kaht dikteerimise taustasüsteemi (programmi, mis transkriptsiooni teeb) ja samad kiirklahvid töötavad mõlemaga. Vali üks Omarchy menüüs _Setup > Dictation > Engine_ kaudu. Taustasüsteemi valimine installib selle vajaduse korral ja teeb sellest dikteerimise vaikeseade.

| Taustasüsteem | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Vaikimisi uutel installidel kõigis teistes keeltes, kus `Alt + Space` esmakordne vajutamine installib selle (65MB allalaadimine). Kasutab pilvetöötlust ilma võrguühenduseta mudelite allalaadimisteta | Selle oma seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Vaikimisi uutel installidel araabia, hiina, hollandi, inglise, prantsuse, saksa, kreeka, itaalia, jaapani, korea, poola, portugali, hispaania ja vietnami keeles ning see tunneb ise ära, millises neist sa räägid. Töötab täielikult sinu masinas, ilma konto või taustateenuseta. 430MB allalaadimine, lisaks umbes 440MB Intel Panther Lake puhul, kus see töötab NPU peal. Eemaldab ka „um“-id ja valed algused | Midagi pole vaja seadistada. See tipib kõik korraga, kui lõpetad, või rääkimise ajal koos _Setup > Dictation > Live_ valikuga. Aknas, kuhu dikteerid, olevad nimed tulevad õigesti välja, sest see loeb akent sinu rääkimise ajal, ilma midagi salvestamata või saatmata. Loetle teised nimed ja terminid, mida see valesti saab, _Setup > Dictation > Words_ all, igaüks eraldi reale. Kuulamise ajal peatuvad muusika ja videod, ülaribal kuvatakse mikrofoni ikoon ja akna allosas järgib kuma sinu häält |

Käivita `omarchy default dictation`, et näha, kumb on valitud.

Mõned asjad, mida klahvide kohta teada:

- `Right Alt` käivitab dikteerimise ka siis, kui seda kasutatakse koos teise modifikaatoriga, seega kasuta Alt-klahvi vajavate kiirklahvide puhul `Left Alt` klahvi.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas siis, kui selline paigutus on üks neist, millele sa ümber lülitud, hoia seda dikteerimiseks hetke üksinda all. AltGr koos teise klahviga vajutatuna tipib ikka oma märgi.
- Superwhisperi valimine keelab selle oma allhoidmise kiirklahvi ja seab selle oma lülitusklahviks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt ühte oma salvestuse kiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Superwhisperi konfiguratsiooni pole `~/.config/hypr/` kaustas vaja.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikeseadeks, võib sul ikka olla `F9` push-to-talk jaoks või `Super + Ctrl + X` dikteerimise sisse- ja väljalülitamiseks. Agentide paneel kasutab ka `Super + Ctrl + X` kombinatsiooni. Nende klahvide vabastamiseks rakenduste ja paneeli jaoks eemalda kõik päranddikteerimise seosed _Setup > Keyboard > Keybindings_ alt.

Oma kiirklahvide ja skriptide jaoks kasuta käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustasüsteem tegeleb salvestamise ja transkriptsiooniga.

### Teise taustasüsteemi lisamine

Täiendavad taustasüsteemid saavad integreeruda Omarchyt muutmata:

- Paku `PATH` peal käivitatavat faili nimega `omarchy-dictation-<backend>`, mis aktsepteerib käske `start`, `stop` ja `toggle` ning naaseb kohe, vea korral nullist erineva olekuga. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Paku seadistamiseks `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See seadistab pakkuja ja kutsub pärast edukat seadistamist välja `omarchy-dictation-use <backend>`, mis peatab eelmise taustasüsteemi ja salvestab valiku.
- Taustasüsteemide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüülaienduse kaudu menüükirje `setup.dictation.engine` alla, et kutsuda välja see valija.
- Valikuline töölauaintegratsioon võib asuda asukohas `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
