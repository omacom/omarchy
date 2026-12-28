# Teksto išgavimas ir diktavimas

Du būdai gauti tekstą jo nerašant: ištraukti jį iš bet ko ekrane arba jį ištarti.

### Teksto išgavimas

Paspauskite `Super + Ctrl + Print Screen`, kad pasirinktumėte ekrano sritį teksto išgavimui. Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, tada greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada tereikia paspausti `Super + V`, kad įklijuotumėte. Tai taip pat yra _Trigger > Capture_ Omarchy meniu, kartu su likusiais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai padeda ištraukiant adresus iš paveikslėlių poraščių arba telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinkimo buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikykite nuspaudę `Right Alt` ir kalbėkite, o kai atleisite, padiktuotas tekstas atsiras sufokusuotoje įvesties srityje. Arba paspauskite `Alt + Space`, kad pradėtumėte diktuoti, ir dar kartą, kad sustotumėte.

Palaikomos keturios diktavimo sistemos (programos, atliekančios transkribavimą), ir tie patys spartieji klavišai veikia su kiekviena iš jų. Pasirinkite vieną per _Setup > Defaults > Dictation_ Omarchy meniu. Pasirinkus sistemą, ji, jei reikia, įdiegiama ir tampa numatytąja diktavimui.

| Sistema | Kaip veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytoji naujuose įdiegimuose, naudojanti debesies apdorojimą be neprisijungus naudojamų modelių atsisiuntimų | Jos pačios nustatymų langas, kuriame pasirenkate debesies arba vietinį apdorojimą. Ją atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Veikia tik jūsų kompiuteryje, be paskyros ar foninės paslaugos. 420MB atsisiuntimas. Taip pat pašalina „um“ ir klaidingas pradžias, tik anglų kalba | Nereikia nieko nustatyti. Kol ji klausosi, viršutinėje juostoje rodoma mikrofono piktograma, o lango apačioje jūsų balsą lydi švytėjimas |
| [Voxtype](https://voxtype.io/) | Veikia jūsų kompiuteryje. Įkelia bazinį anglų kalbos modelį, užimantį 150MB | Modelį keiskite su `voxtype setup model`, o kitus nustatymus – `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia jūsų kompiuteryje. Nustatymo metu atsisiunčia savo kalbos modelį ir veikia kaip `hex.service` naudotojo paslauga | Atidarykite jos langą iš dėklo piktogramos viršutinėje juostoje arba paleidę `hex`, kad pakeistumėte modelį ir kitus nustatymus |

Paleiskite `omarchy default dictation`, kad pamatytumėte, kuri pasirinkta.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl spartiesiems klavišams, kuriems reikia Alt, naudokite `Left Alt`.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra vienas iš tų, į kuriuos perjungiate, norėdami diktuoti, akimirką palaikykite jį vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda savo simbolį.
- Pasirinkus Superwhisper, išjungiamas jos pačios laikymo spartusis klavišas ir jos perjungimas nustatomas į `Ctrl + Alt + Space`, taip jį atskiriant nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jos atšaukimo spartusis klavišas lieka pasiekiamas. Jokios Superwhisper konfigūracijos `~/.config/hypr/` nereikia.
- Jei diktavimą nustatėte prieš `Alt + Space` tampant numatytuoju, vis dar galite turėti `F9` kalbėjimui laikant nuspaudus arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Kad atlaisvintumėte tuos klavišus programoms ir skydeliui, pašalinkite visus pasenusius diktavimo susiejimus skiltyje _Setup > Keyboard > Keybindings_.

Savo spartiesiems klavišams ir scenarijams naudokite `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinkta sistema tvarko įrašymą ir transkribavimą.

### Kitos sistemos pridėjimas

Papildomos sistemos gali integruotis nekeičiant Omarchy:

- Pateikite vykdomąjį failą pavadinimu `omarchy-dictation-<backend>` `PATH`, kuris priima `start`, `stop` ir `toggle`, nedelsdamas užbaigia darbą, o nesėkmės atveju grąžina nenulinę būseną. `stop` turi sėkmingai baigtis, kai teikėjas yra neveiksnus arba nepasiekiamas.
- Pateikite `omarchy-install-dictation-<backend>` nustatymui; `omarchy default dictation <backend>` jį paleidžia. Jis sukonfigūruoja teikėją ir po sėkmingo nustatymo iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnę sistemą ir išsaugo pasirinkimą.
- Sistemų pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Pridėkite Defaults meniu įrašą per Omarchy meniu plėtinį, kad iškviestumėte tą pasirinkiklį.
- Pasirenkama darbalaukio integracija gali būti `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
