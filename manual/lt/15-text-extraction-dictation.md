# Teksto išgavimas ir diktavimas

Du būdai gauti tekstą jo nerašant: ištraukti jį iš bet ko ekrane arba jį ištarti.

### Teksto išgavimas

Paspauskite `Super + Ctrl + Print Screen`, kad pasirinktumėte ekrano sritį tekstui išgauti. Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, tada greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada tereikia paspausti `Super + V`, kad įklijuotumėte. Tai taip pat rasite _Suaktyvinimas > Fiksavimas_ Omarchy meniu, kartu su likusiais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai praverčia norint ištraukti adresus iš paveikslėlių poraščių arba telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinktos srities buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikykite nuspaudę `Right Alt` ir kalbėkite, o kai atleisite, padiktuotas tekstas atsiras fokusuotoje įvesties srityje. Arba paspauskite `Alt + Space`, kad pradėtumėte diktuoti, ir dar kartą, kad sustotumėte.

Palaikomi keturi diktavimo backendai (programos, atliekančios transkribavimą), ir tie patys spartieji klavišai veikia su kiekvienu iš jų. Pasirinkite vieną per _Sąranka > Numatytieji nustatymai > Diktavimas_ Omarchy meniu. Pasirinkus backendą, jis, jei reikia, įdiegiamas ir tampa numatytuoju diktavimui.

| Backendas | Kaip veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytasis naujuose įdiegimuose, naudojantis debesies apdorojimą be neprisijungus naudojamų modelių atsisiuntimo | Jo paties nustatymų langas, kuriame pasirenkate debesies arba vietinį apdorojimą. Jį atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Veikia visiškai jūsų kompiuteryje, be paskyros ir be foninės paslaugos. 430MB atsisiuntimas, plius apie 440MB Intel Panther Lake sistemoje, kur veikia NPU. Taip pat pašalina „um“ ir neužbaigtus pradėjimus | Nieko nereikia nustatyti. Kol klauso, muzika ir vaizdo įrašai pristabdomi, viršutinėje juostoje rodoma mikrofono piktograma, o lango apačioje pagal jūsų balsą slenka švytėjimas |
| [Voxtype](https://voxtype.io/) | Veikia jūsų kompiuteryje. Įkelia bazinį anglų kalbos modelį, užimantį 150MB | Pakeiskite modelį su `voxtype setup model`, o kitus nustatymus – `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia jūsų kompiuteryje. Sąrankos metu atsisiunčia kalbos modelį ir veikia kaip `hex.service` naudotojo paslauga | Atidarykite jo langą iš dėklo piktogramos viršutinėje juostoje arba paleisdami `hex`, kad pakeistumėte modelį ir kitus nustatymus |

Paleiskite `omarchy default dictation`, kad pamatytumėte, kuris pasirinktas.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl sparčiuosiuose klavišuose, kuriems reikia Alt, naudokite `Left Alt`.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra vienas iš tų, į kuriuos perjungiate, norėdami diktuoti, trumpam palaikykite jį nuspaudę vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda jo simbolį.
- Pasirinkus Superwhisper, išjungiamas jo paties laikymo spartusis klavišas, o jo perjungimo klavišas nustatomas į `Ctrl + Alt + Space`, kad jis būtų atskirtas nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jo atšaukimo spartusis klavišas lieka pasiekiamas. `~/.config/hypr/` faile jokios Superwhisper konfigūracijos nereikia.
- Jei diktavimą nustatėte prieš `Alt + Space` tampant numatytuoju, vis dar galite turėti `F9` funkcijai „push-to-talk“ arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Kad atlaisvintumėte tuos klavišus programoms ir skydeliui, pašalinkite visus senus diktavimo susiejimus skiltyje _Sąranka > Klaviatūra > Klavišų priskyrimai_.

Savo sparčiuosiuose klavišuose ir scenarijuose naudokite `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinktas backendas pasirūpina įrašymu ir transkribavimu.

### Kito backendo pridėjimas

Papildomi backendai gali integruotis nekeičiant Omarchy:

- Pateikite vykdomąjį failą pavadinimu `omarchy-dictation-<backend>` `PATH` kelyje, kuris priima `start`, `stop` ir `toggle`, greitai grįžta, o klaidos atveju grąžina nenulinę būseną. `stop` turi sėkmingai baigtis, kai teikėjas nieko nedaro arba yra nepasiekiamas.
- Pateikite `omarchy-install-dictation-<backend>` sąrankai; `omarchy default dictation <backend>` jį paleidžia. Jis sukonfigūruoja teikėją ir po sėkmingos sąrankos iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnį backendą ir išsaugo pasirinkimą.
- Backendų pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Per Omarchy meniu plėtinį pridėkite Numatytųjų nustatymų meniu įrašą, kuris iškviestų tą parinkiklį.
- Pasirinktinė darbalaukio integracija gali būti `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
