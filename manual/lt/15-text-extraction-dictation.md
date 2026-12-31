# Teksto išgavimas ir diktavimas

Du būdai gauti tekstą jo nerenkant: ištrauk jį iš bet ko ekrane arba pasakyk jį balsu.

### Teksto išgavimas

Paspausk `Super + Ctrl + Print Screen`, kad pasirinktum ekrano sritį teksto išgavimui. Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, tada greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada tau tereikia paspausti `Super + V`, kad įklijuotum. Tai taip pat yra _Trigger > Capture_ Omarchy meniu, kartu su likusiais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai praverčia norint paimti adresus iš paveikslėlių poraščių ar telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinkimo buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikyk nuspaudęs `Right Alt` ir kalbėk, ir padiktuotas tekstas atsiras sufokusuotoje įvesties srityje. Arba paspausk `Alt + Space`, kad pradėtum diktuoti, ir dar kartą, kad sustotum.

Palaikomos trys diktavimo vidinės sistemos (programos, atliekančios transkribavimą), ir tie patys spartieji klavišai veikia su kiekviena iš jų. Pasirink vieną per _Setup > Dictation > Engine_ Omarchy meniu. Pasirinkus vidinę sistemą, ji, jei reikia, įdiegiama ir tampa numatytąja diktavimui.

| Sistema | Kaip ji veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytoji naujuose įdiegimuose visomis kitomis kalbomis, kur pirmą kartą paspaudus `Alt + Space` ji įdiegiama (65MB atsisiuntimas). Naudoja debesies apdorojimą be neprisijungus naudojamų modelių atsisiuntimų | Jos pačios nustatymų langas, kuriame pasirenki debesies arba vietinį apdorojimą. Ją atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Numatytoji naujuose įdiegimuose arabų, kinų, nyderlandų, anglų, prancūzų, vokiečių, graikų, italų, japonų, korėjiečių, lenkų, portugalų, ispanų ir vietnamiečių kalbomis, ir ji pati atpažįsta, kuria iš jų kalbi. Veikia visiškai tavo kompiuteryje, be paskyros ar foninės paslaugos. 430MB atsisiuntimas, plius apie 440MB Intel Panther Lake sistemoje, kur ji veikia NPU. Taip pat pašalina „um“ ir klaidingas pradžias | Nieko nereikia nustatyti. Ji rašo viską iš karto, kai sustoji, arba tau kalbant su _Setup > Dictation > Live_. Vardai lange, į kurį diktuoji, gaunasi teisingi, nes ji skaito langą tau kalbant, nieko nesaugodama ir nesiųsdama. Kitus vardus ir terminus, kuriuos ji atpažįsta neteisingai, išvardyk _Setup > Dictation > Words_, po vieną eilutėje. Kol ji klausosi, muzika ir vaizdo įrašai pristabdomi, viršutinėje juostoje rodoma mikrofono piktograma, o lango apačioje tavo balsą lydi švytėjimas |
| [Hex](https://anoma.ly/hex/) | Veikia tavo kompiuteryje. Nustatymo metu atsisiunčia savo kalbos modelį ir veikia kaip `hex.service` naudotojo paslauga | Atidaryk jos langą iš dėklo piktogramos viršutinėje juostoje arba paleidęs `hex`, kad pakeistum modelį ir kitus nustatymus |

Paleisk `omarchy default dictation`, kad pamatytum, kuri pasirinkta.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl sparčiuosiuose klavišuose, kuriems reikia Alt, naudok `Left Alt`.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra vienas iš tų, į kuriuos persijungi, norėdamas diktuoti, trumpam palaikyk jį vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda savo simbolį.
- Pasirinkus Superwhisper, išjungiamas jos pačios laikymo spartusis klavišas ir jos pačios perjungimas nustatomas į `Ctrl + Alt + Space`, taip jį atskiriant nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jos atšaukimo spartusis klavišas lieka prieinamas. Jokios Superwhisper konfigūracijos nereikia `~/.config/hypr/`.
- Jei diktavimą nustatei prieš `Alt + Space` tampant numatytuoju, vis dar gali turėti `F9` kalbėjimui laikant nuspaudus arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Kad atlaisvintum tuos klavišus programoms ir skydeliui, pašalink visus senus diktavimo susiejimus _Setup > Keyboard > Keybindings_.

Savo sparčiuosiuose klavišuose ir scenarijuose naudok `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinkta vidinė sistema tvarko įrašymą ir transkribavimą.

### Kitos vidinės sistemos pridėjimas

Papildomos vidinės sistemos gali integruotis nekeičiant Omarchy:

- Pateik vykdomąjį failą pavadinimu `omarchy-dictation-<backend>` `PATH`, kuris priima `start`, `stop` ir `toggle`, greitai grįžta, o nesėkmės atveju grąžina nenulinį statusą. `stop` turi sėkmingai baigtis, kai teikėjas yra nenaudojamas arba neprieinamas.
- Pateik `omarchy-install-dictation-<backend>` nustatymui; `omarchy default dictation <backend>` jį paleidžia. Jis sukonfigūruoja teikėją ir po sėkmingo nustatymo iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnę vidinę sistemą ir išsaugo pasirinkimą.
- Vidinių sistemų pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Pridėk meniu įrašą `setup.dictation.engine` per Omarchy meniu plėtinį, kad iškviestum tą pasirinkiklį.
- Pasirenkama darbalaukio integracija gali būti `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
