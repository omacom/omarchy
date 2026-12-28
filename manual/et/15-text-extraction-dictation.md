# Teksti eraldamine ja dikteerimine

Teksti saamiseks ilma seda tippimata on kaks võimalust: tõmba see välja ükskõik millelt ekraanil või räägi see sisse.

### Teksti eraldamine

Vajuta `Super + Ctrl + Print Screen`, et valida ekraanil teksti eraldamiseks piirkond. Tesseract, avatud lähtekoodiga OCR (tekstituvastuse) mootor, teisendab selle valiku seejärel kiiresti tekstiks ja paneb lõikelauale. Siis vajutad lihtsalt `Super + V`, et kleepida. See on saadaval ka Omarchy menüüs _Trigger > Capture_ all koos ülejäänud [pildistamistööriistadega](14-screenshots-recording.md).

See on väga kasulik aadresside haaramiseks piltide jalustest või telefoninumbrite tõmbamiseks veebilehtede pealkirjadesse põimitud numbritest.

![Teatis, mis kinnitab, et valikust eraldatud tekst kopeeriti lõikelauale](images/text-extraction.webp)

### Dikteerimine

Hoia all `Right Alt` ja räägi ning dikteeritud tekst ilmub lahti laskmisel keskendunud sisestusalale. Või vajuta `Alt + Space`, et alustada dikteerimist, ja uuesti, et lõpetada.

Toetatud on neli dikteerimise taustaprogrammi (programmid, mis teevad transkribeerimise) ja samad kiirklahvid töötavad kõigiga. Vali üks Omarchy menüüs _Setup > Defaults > Dictation_ kaudu. Taustaprogrammi valimine installib selle vajadusel ja määrab selle dikteerimise vaiketöötlejaks.

| Backend | How it works | Settings |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Uutel installidel vaikimisi, kasutab pilvetöötlust ilma ühenduseta mudelite allalaadimiseta | Selle oma seadete aken, kus valid pilve- või kohaliku töötluse. Seda hoiab ajakohasena `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Töötab täielikult sinu masinal, ilma konto või taustateenuseta. 430MB allalaadimine, lisaks umbes 440MB Intel Panther Lake puhul, kus see töötab NPU-l. Eemaldab ka "um"-id ja valealgused | Midagi pole vaja seadistada. Kuulamise ajal peatuvad muusika ja videod, ülaribal kuvatakse mikrofoni ikoon ja akna allosas liigub helendus sinu hääle järgi |
| [Voxtype](https://voxtype.io/) | Töötab sinu masinal. Laadib inglise keele baasmudeli, mis võtab 150MB | Muuda mudelit käsuga `voxtype setup model` ja muid seadeid failis `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Töötab sinu masinal. Laadib kõnemudeli seadistamise ajal alla ja töötab `hex.service` kasutajateenusena | Ava selle aken ülaribal olevalt salveikoonilt või käivitades `hex`, et muuta mudelit ja muid seadeid |

Käivita `omarchy default dictation`, et näha, milline on valitud.

Mõned asjad, mida klahvide kohta teada:

- `Right Alt` käivitab dikteerimise ka koos teise modifikaatoriga kasutamisel, nii et kasuta Alt-klahvi vajavate kiirklahvide jaoks `Left Alt`.
- Klaviatuuripaigutustel, kus `Right Alt` on AltGr, sealhulgas kui selline paigutus on üks, millele sa lülitud, hoia seda dikteerimiseks hetke üksi all. Koos teise klahviga vajutatud AltGr sisestab ikka oma märgi.
- Superwhisperi valimine keelab selle oma allhoidmise kiirklahvi ja määrab selle oma lülitusklahviks `Ctrl + Alt + Space`, hoides selle Omarchy salvestusklahvidest eraldi. Superwhisper nõuab vähemalt ühte oma salvestuskiirklahvi ja selle tühistamise kiirklahv jääb saadaval. Superwhisperi seadistamine pole `~/.config/hypr/` all vajalik.
- Kui seadistasid dikteerimise enne, kui `Alt + Space` sai vaikeväärtuseks, võib sul dikteerimise allhoidmiseks ikka olla `F9` või dikteerimise lülitamiseks `Super + Ctrl + X`. Agentide paneel kasutab samuti `Super + Ctrl + X`. Nende klahvide vabastamiseks rakenduste ja paneeli jaoks eemalda kõik pärand-dikteerimise seosed _Setup > Keyboard > Keybindings_ alt.

Oma kiirklahvide ja skriptide jaoks kasuta käske `omarchy dictation start`, `omarchy dictation stop` ja `omarchy dictation toggle`. Valitud taustaprogramm tegeleb salvestamise ja transkribeerimisega.

### Teise taustaprogrammi lisamine

Täiendavad taustaprogrammid saavad integreeruda ilma Omarchy muutmata:

- Paku `PATH`-il käivitatavat faili nimega `omarchy-dictation-<backend>`, mis aktsepteerib käske `start`, `stop` ja `toggle` ning tagastab kohe, rikke korral nullist erineva olekuga. `stop` peab õnnestuma, kui teenusepakkuja on jõudeolekus või kättesaamatu.
- Paku seadistamiseks `omarchy-install-dictation-<backend>`; selle käivitab `omarchy default dictation <backend>`. See seadistab teenusepakkuja ja kutsub pärast edukat seadistamist `omarchy-dictation-use <backend>`, mis peatab eelmise taustaprogrammi ja salvestab valiku.
- Taustaprogrammide nimed kasutavad väiketähti, numbreid ja sidekriipse.
- Lisa Omarchy menüü laienduse kaudu Defaults menüüsse kirje selle valija kutsumiseks.
- Valikuline töölauaintegratsioon võib asuda failis `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
