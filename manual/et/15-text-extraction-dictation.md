# Teksti väljavõtmine ja dikteerimine

Kaks võimalust saada teksti ilma seda tippimata: võta see ükskõik mille pealt ekraanil või ütle see valjusti.

### Teksti väljavõtmine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil piirkond teksti väljavõtmiseks. Tesseract, avatud lähtekoodiga OCR (tekstituvastuse) mootor, muudab selle valiku seejärel kiiresti tekstiks ja paneb selle lõikelauale. Seejärel vajuta lihtsalt `Super + V`, et kleepida. See on ka Omarchy menüüs _Trigger > Capture_ all koos ülejäänud [pildistamise tööriistadega](14-screenshots-recording.md).

See on väga abiks aadresside haaramisel piltide jalustest või veebilehtede pealkirjadesse põimitud telefoninumbrite puhul.

![Teade, mis kinnitab, et valikust pärit tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia all `Right Alt` ja räägi ning dikteeritud tekst ilmub fokuseeritud sisestusalale, kui lahti lased. Või vajuta `Alt + Space` dikteerimise alustamiseks ja uuesti lõpetamiseks.

Toetatud on neli dikteerimise taustaprogrammi (programmid, mis transkribeerimise teevad) ja samad kiirklahvid töötavad igaühega. Vali üks Omarchy menüüs _Setup > Defaults > Dictation_ kaudu. Taustaprogrammi valimine installib selle vajadusel ja teeb sellest dikteerimise vaikeseade.

| Taustaprogramm | Kuidas see töötab | Seaded |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Vaikimisi uutel installidel, kasutab pilvetöötlust ilma võrguühenduseta mudelite allalaadimiseta | Selle oma seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Töötab täielikult sinu masinal, ilma konto või taustateenuseta. 420MB allalaadimine. Eemaldab ka „um“-id ja valed algused, ainult inglise keeles | Pole midagi seadistada. Mikrofoni ikoon ilmub ülemisele ribale, kui see kuulab |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinal. Laadib baas-inglise mudeli, mis võtab 150MB | Muuda mudelit käsuga `voxtype setup model` ja muid seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinal. Laadib oma kõnemudeli seadistamise ajal alla ja töötab `hex.service` kasutajateenusena | Ava selle aken ülemise riba salveikoonilt või käivitades `hex`, et muuta mudelit ja muid seadeid |

Käivita `omarchy default dictation`, et näha, milline on valitud.

Paar asja, mida klahvide kohta teada:

- `Right Alt` käivitab dikteerimise ka siis, kui seda kasutatakse koos teise modifikaatoriga, nii et kasuta Alt-i vajavate kiirklahvide jaoks `Left Alt`.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas kui selline paigutus on üks, millele sa ümber lülitud, hoia seda dikteerimiseks korraks üksi all. AltGr koos teise klahviga vajutatuna sisestab ikka oma märgi.
- Superwhisperi valimine keelab selle oma allhoidmise kiirklahvi ja seab selle oma lülitusklahviks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt üht oma salvestuse kiirklahvi ja selle tühistamise kiirklahv jääb kättesaadavaks. Kataloogis `~/.config/hypr/` pole Superwhisperi seadistust vaja.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikeseadeks, võib sul ikka olla `F9` all hoides rääkimiseks või `Super + Ctrl + X` dikteerimise sisse- ja väljalülitamiseks. Agentide paneel kasutab ka `Super + Ctrl + X`. Nende klahvide vabastamiseks rakenduste ja paneeli jaoks eemalda kõik pärand-dikteerimise seosed menüüs _Setup > Keyboard > Keybindings_.

Oma kiirklahvide ja skriptide jaoks kasuta käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustaprogramm tegeleb salvestamise ja transkribeerimisega.

### Teise taustaprogrammi lisamine

Täiendavad taustaprogrammid saavad integreeruda ilma Omarchyt muutmata:

- Paku `PATH`-is käivitatavat faili nimega `omarchy-dictation-<backend>`, mis aktsepteerib käske `start`, `stop` ja `toggle` ning tagastab kohe, rikke korral nullist erineva olekuga. `stop` peab õnnestuma, kui pakkuja on jõude või kättesaamatu.
- Paku seadistamiseks `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` käivitab selle. See seadistab pakkuja ja kutsub pärast edukat seadistamist `omarchy-dictation-use <backend>`, mis peatab eelmise taustaprogrammi ja salvestab valiku.
- Taustaprogrammide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüülaienduse kaudu Defaults menüü kirje, et seda valijat kutsuda.
- Valikuline töölaua integratsioon võib asuda failis `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
