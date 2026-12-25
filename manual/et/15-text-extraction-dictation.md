# Teksti väljavõtmine ja dikteerimine

Kaks viisi teksti saamiseks ilma seda tippimata: võta see välja ükskõik millelt ekraanil või räägi see sisse.

### Teksti väljavõtmine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil piirkond teksti väljavõtmiseks. Tesseract, avatud lähtekoodiga OCR (tekstituvastuse) mootor, teisendab selle valiku seejärel kiiresti tekstiks ja asetab selle lõikelauale. Seejärel vajutad lihtsalt `Super + V`, et see kleepida. See on saadaval ka Omarchy menüüs _Trigger > Capture_ all koos ülejäänud [hõivevahenditega](14-screenshots-recording.md).

Sellest on palju abi aadresside haaramisel piltide jalustest või veebisaitide pealkirjadesse manustatud telefoninumbrite väljavõtmisel.

![Teatis, mis kinnitab, et valikust pärit tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia `Right Alt` all ja räägi ning dikteeritud tekst ilmub selle vabastamisel fokuseeritud sisestusalasse. Või vajuta dikteerimise alustamiseks `Alt + Space` ja uuesti selle peatamiseks.

Toetatud on kolm dikteerimise taustsüsteemi (programmid, mis teevad transkribeerimise) ja samad kiirklahvid töötavad igaühega. Vali üks Omarchy menüüs _Setup > Defaults > Dictation_ kaudu. Taustsüsteemi valimine installib selle vajadusel ja määrab selle dikteerimise vaikesüsteemiks.

| Taustsüsteem | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Uute installide vaikevalik; kasutab pilvetöötlust ilma võrguühenduseta mudelite allalaadimiseta | Selle enda seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinas. Laadib ingliskeelse baasmudeli, mis võtab 150MB | Muuda mudelit käsuga `voxtype setup model` ja muid seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinas. Laadib seadistamise ajal alla oma kõnemudeli ja töötab kasutajateenusena `hex.service` | Ava selle aken ülemisel ribal oleva salveikooni kaudu või käivitades `hex`, et muuta mudelit ja muid seadeid |

Käivita `omarchy default dictation`, et näha, milline neist on valitud.

Mõned asjad, mida klahvide kohta teada:

- `Right Alt` käivitab dikteerimise ka koos teise modifikaatoriga kasutamisel, seega kasuta Alt-klahvi vajavate kiirklahvide puhul `Left Alt`.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas siis, kui selline paigutus on üks neist, millele sa ümber lülitud, hoia seda dikteerimiseks hetke üksinda all. AltGr koos teise klahviga vajutatuna sisestab ikka oma märgi.
- Superwhisperi valimine keelab selle enda allhoidmise kiirklahvi ja seab selle enda lülitusklahviks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt ühte enda salvestuskiirklahvi ja selle tühistamise kiirklahv jääb saadaval. Superwhisperi seadistamine kaustas `~/.config/hypr/` ei ole vajalik.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikevalikuks, võib sul ikka olla `F9` vajuta-ja-räägi jaoks või `Super + Ctrl + X` dikteerimise lülitamiseks. Agentide paneel kasutab samuti kombinatsiooni `Super + Ctrl + X`. Nende klahvide vabastamiseks rakenduste ja paneeli jaoks eemalda kõik päranddikteerimise seosed menüü _Setup > Keyboard > Keybindings_ alt.

Oma kiirklahvide ja skriptide jaoks kasuta käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustsüsteem tegeleb salvestamise ja transkribeerimisega.

### Teise taustsüsteemi lisamine

Täiendavad taustsüsteemid saavad integreeruda Omarchyt muutmata:

- Paku `PATH`-is käivitatavat faili nimega `omarchy-dictation-<backend>`, mis aktsepteerib käske `start`, `stop` ja `toggle`, naaseb kohe ja annab tõrke korral nullist erineva oleku. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Paku seadistamiseks `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See seadistab pakkuja ja kutsub pärast edukat seadistamist välja käsu `omarchy-dictation-use <backend>`, mis peatab eelmise taustsüsteemi ja salvestab valiku.
- Taustsüsteemide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüü laienduse kaudu vaikevalikute menüüsse kirje, mis kutsub välja selle valija.
- Valikuline töölauaintegratsioon võib asuda failis `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
