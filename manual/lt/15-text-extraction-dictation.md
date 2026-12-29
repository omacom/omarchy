# Teksto išgavimas ir diktavimas

Du būdai gauti tekstą jo nerašant: ištraukti jį iš bet ko ekrane arba jį ištarti.

### Teksto išgavimas

Paspauskite `Super + Ctrl + Print Screen`, kad pasirinktumėte ekrano sritį teksto išgavimui. Tada Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada tiesiog paspauskite `Super + V`, kad įklijuotumėte. Tai taip pat yra _Trigger > Capture_ Omarchy meniu, kartu su likusiais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai padeda ištraukiant adresus iš paveikslėlių poraščių arba telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinkimo buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikykite nuspaudę `Right Alt` ir kalbėkite, o padiktuotas tekstas atsiras sufokusuotoje įvesties srityje. Arba paspauskite `Alt + Space`, kad pradėtumėte diktuoti, ir dar kartą, kad sustotumėte.

Palaikomos keturios diktavimo posistemės (programos, atliekančios transkribavimą), ir tie patys spartieji klavišai veikia su kiekviena iš jų. Pasirinkite vieną per _Setup > Defaults > Dictation_ Omarchy meniu. Pasirinkus posistemę, ji, jei reikia, įdiegiama ir tampa numatytąja diktavimui.

| Posistemė | Kaip ji veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytoji naujuose diegimuose visomis kitomis kalbomis, naudojanti apdorojimą debesyje be modelių atsisiuntimo darbui neprisijungus | Jos pačios nustatymų langas, kuriame pasirenkate apdorojimą debesyje arba vietinį apdorojimą. Ją nuolat atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Numatytoji naujuose diegimuose arabų, kinų, olandų, anglų, prancūzų, vokiečių, graikų, italų, japonų, korėjiečių, lenkų, portugalų, ispanų ir vietnamiečių kalbomis, ir ji pati išgirsta, kuria iš jų kalbate. Veikia visiškai jūsų kompiuteryje, be paskyros ar foninės tarnybos. 430MB atsisiuntimas, plius apie 440MB su Intel Panther Lake, kur ji veikia NPU. Taip pat pašalina „um“ ir klaidingas pradžias | Nėra ką nustatyti. Ji rašo per kiekvieną pauzę, kol kalbate. Kol ji klausosi, muzika ir vaizdo įrašai pristabdomi, viršutinėje juostoje rodoma mikrofono piktograma, o lango apačioje švytėjimas seka jūsų balsą |
| [Voxtype](https://voxtype.io/) | Veikia jūsų kompiuteryje. Įkelia bazinį anglų kalbos modelį, kuris užima 150MB | Pakeiskite modelį su `voxtype setup model`, o kitus nustatymus – `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia jūsų kompiuteryje. Sąrankos metu atsisiunčia savo kalbos modelį ir veikia kaip `hex.service` naudotojo tarnyba | Atidarykite jos langą iš dėklo piktogramos viršutinėje juostoje arba paleidę `hex`, kad pakeistumėte modelį ir kitus nustatymus |

Paleiskite `omarchy default dictation`, kad pamatytumėte, kuri pasirinkta.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl spartiesiems klavišams, kuriems reikia Alt, naudokite `Left Alt`.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra vienas iš tų, į kuriuos perjungiate, norėdami diktuoti, trumpam palaikykite jį vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda savo simbolį.
- Pasirinkus Superwhisper, išjungiamas jos pačios laikymo spartusis klavišas, o jos pačios perjungimas nustatomas į `Ctrl + Alt + Space`, taip jį atskiriant nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jos atšaukimo spartusis klavišas lieka pasiekiamas. Jokios Superwhisper konfigūracijos nereikia `~/.config/hypr/`.
- Jei nustatėte diktavimą prieš `Alt + Space` tampant numatytuoju, vis dar galite turėti `F9` kalbėjimui laikant nuspaudus arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Kad atlaisvintumėte tuos klavišus programoms ir skydeliui, pašalinkite visus senus diktavimo susiejimus skiltyje _Setup > Keyboard > Keybindings_.

Savo spartiesiems klavišams ir scenarijams naudokite `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinkta posistemė tvarko įrašymą ir transkribavimą.

### Kitos posistemės pridėjimas

Papildomos posistemės gali integruotis nekeičiant Omarchy:

- Pateikite vykdomąjį failą pavadinimu `omarchy-dictation-<backend>` `PATH`, kuris priima `start`, `stop` ir `toggle` ir greitai baigia darbą, o nesėkmės atveju grąžina nenulinę būseną. `stop` turi sėkmingai baigtis, kai teikėjas yra nenaudojamas arba nepasiekiamas.
- Sąrankai pateikite `omarchy-install-dictation-<backend>`; jį paleidžia `omarchy default dictation <backend>`. Jis sukonfigūruoja teikėją ir po sėkmingos sąrankos iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnę posistemę ir išsaugo pasirinkimą.
- Posistemių pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Pridėkite Defaults meniu įrašą per Omarchy meniu plėtinį, kad iškviestumėte tą pasirinkiklį.
- Pasirenkama darbalaukio integracija gali būti `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
