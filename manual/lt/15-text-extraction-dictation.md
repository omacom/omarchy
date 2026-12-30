# Teksto ištraukimas ir diktavimas

Du būdai gauti tekstą jo nerašant: ištrauk jį iš bet ko ekrane arba jį ištark.

### Teksto ištraukimas

Paspausk `Super + Ctrl + Print Screen`, kad pasirinktum ekrano sritį tekstui ištraukti. Tada Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada tau tereikia paspausti `Super + V`, kad įklijuotum. Tai taip pat yra Omarchy meniu dalyje _Suaktyvinimas > Fiksavimas_, kartu su kitais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai padeda, kai reikia paimti adresus iš paveikslėlių poraščių arba telefono numerius, įterptus į svetainių antraštes.

![Patvirtinimo pranešimas, kad tekstas iš pasirinkimo buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikyk nuspaudęs `Right Alt` ir kalbėk, ir padiktuotas tekstas atsiras sufokusuotoje įvesties srityje. Arba paspausk `Alt + Space`, kad pradėtum diktuoti, ir dar kartą, kad sustabdytum.

Palaikomos keturios diktavimo posistemės (programos, kurios atlieka transkribavimą), ir tie patys spartieji klavišai veikia su kiekviena iš jų. Pasirink vieną Omarchy meniu dalyje _Sąranka > Numatytieji > Diktavimas_. Pasirinkus posistemę, ji įdiegiama, jei reikia, ir tampa numatytąja diktavimui.

| Posistemė | Kaip ji veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytoji naujuose įdiegimuose visomis kitomis kalbomis, naudojanti apdorojimą debesyje be neprisijungus veikiančių modelių atsisiuntimų | Jos pačios nustatymų langas, kuriame pasirenki apdorojimą debesyje arba vietinį apdorojimą. Ją atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Numatytoji naujuose įdiegimuose arabų, kinų, nyderlandų, anglų, prancūzų, vokiečių, graikų, italų, japonų, korėjiečių, lenkų, portugalų, ispanų ir vietnamiečių kalbomis, ir ji pati išgirsta, kuria iš jų kalbi. Veikia visiškai tavo kompiuteryje, be paskyros ar foninės paslaugos. 430MB atsisiuntimas, plius apie 440MB Intel Panther Lake, kur ji veikia NPU. Taip pat pašalina „um“ ir klaidingas pradžias | Nieko nereikia nustatyti. Ji rašo tau kalbant arba viską iš karto, kai sustoji su `omarchy dictation live off`. Kol ji klauso, muzika ir vaizdo įrašai pristabdomi, viršutinėje juostoje rodoma mikrofono piktograma, o lango apačioje pagal tavo balsą slenka švytėjimas |
| [Voxtype](https://voxtype.io/) | Veikia tavo kompiuteryje. Įkelia bazinį anglų kalbos modelį, kuris užima 150MB | Pakeisk modelį su `voxtype setup model`, o kitus nustatymus – `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia tavo kompiuteryje. Sąrankos metu atsisiunčia savo kalbos modelį ir veikia kaip `hex.service` naudotojo paslauga | Atidaryk jos langą iš dėklo piktogramos viršutinėje juostoje arba paleidęs `hex`, kad pakeistum modelį ir kitus nustatymus |

Paleisk `omarchy default dictation`, kad pamatytum, kuri pasirinkta.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl sparčiuosiuose klavišuose, kuriems reikia Alt, naudok `Left Alt`.
- Klaviatūros išdėstymuose, kur `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra tas, į kurį persijungi, akimirką palaikyk jį vieną, kad galėtum diktuoti. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda jo simbolį.
- Pasirinkus Superwhisper, išjungiamas jos pačios laikymo spartusis klavišas, o jos pačios perjungimas nustatomas į `Ctrl + Alt + Space`, kad jis liktų atskirtas nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jos atšaukimo spartusis klavišas lieka prieinamas. Jokios Superwhisper konfigūracijos `~/.config/hypr/` nereikia.
- Jei diktavimą susikonfigūravai prieš `Alt + Space` tampant numatytuoju, vis dar gali turėti `F9` funkcijai „paspausk ir kalbėk“ arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Kad atlaisvintum tuos klavišus programoms ir skydeliui, pašalink visus senus diktavimo susiejimus dalyje _Sąranka > Klaviatūra > Klavišų susiejimai_.

Savo sparčiuosiuose klavišuose ir scenarijuose naudok `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinkta posistemė pasirūpina įrašymu ir transkribavimu.

### Kitos posistemės pridėjimas

Papildomos posistemės gali integruotis nekeičiant Omarchy:

- Pateik vykdomąjį failą pavadinimu `omarchy-dictation-<backend>` `PATH` kelyje, kuris priima `start`, `stop` ir `toggle` ir greitai baigia darbą, o klaidos atveju grąžina nenulinį būsenos kodą. `stop` turi sėkmingai baigtis, kai teikėjas neveikia arba yra nepasiekiamas.
- Pateik `omarchy-install-dictation-<backend>` sąrankai; `omarchy default dictation <backend>` jį paleidžia. Jis sukonfigūruoja teikėją ir po sėkmingos sąrankos iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnę posistemę ir išsaugo pasirinkimą.
- Posistemių pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Pridėk Numatytųjų meniu įrašą per Omarchy meniu plėtinį, kad iškviestum tą parinkiklį.
- Pasirenkama darbalaukio integracija gali būti `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
