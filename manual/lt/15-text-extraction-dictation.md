# Teksto išgavimas ir diktavimas

Du būdai gauti tekstą jo nerenkant klaviatūra: ištraukti jį iš bet ko ekrane arba padiktuoti balsu.

### Teksto išgavimas

Paspauskite `Super + Ctrl + Print Screen`, kad pasirinktumėte ekrano sritį teksto išgavimui. Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, tada greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada jums tereikia paspausti `Super + V`, kad įklijuotumėte. Tai taip pat yra Omarchy meniu _Trigger > Capture_ skiltyje, kartu su likusiais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai pravartu norint paimti adresus iš paveikslėlių poraščių arba telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinkimo buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikykite nuspaudę `Right Alt` ir kalbėkite, o padiktuotas tekstas, kai paleisite, atsiras sufokusuotoje įvesties srityje. Arba paspauskite `Alt + Space`, kad pradėtumėte diktuoti, ir dar kartą, kad sustabdytumėte.

Palaikomi keturi diktavimo varikliai (programos, kurios atlieka transkribavimą), ir tie patys spartieji klavišai veikia su kiekvienu iš jų. Pasirinkite vieną per Omarchy meniu _Setup > Defaults > Dictation_. Pasirinkus variklį, jis, jei reikia, įdiegiamas ir tampa numatytuoju diktavimui.

| Variklis | Kaip jis veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytasis naujuose diegimuose, naudojantis apdorojimą debesyje be atsisiunčiamų modelių naudojimui neprisijungus | Jo paties nustatymų langas, kuriame pasirenkate apdorojimą debesyje arba vietinį apdorojimą. Jį atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Veikia visiškai jūsų kompiuteryje, be paskyros ar foninės paslaugos. 430MB atsisiuntimas, plius apie 440MB „Intel Panther Lake“ sistemose, kur jis veikia NPU. Taip pat pašalina „um“ ir klaidingas pradžias | Nieko nereikia nustatyti. Kol jis klausosi, viršutinėje juostoje rodoma mikrofono piktograma, o lango apačioje jūsų balsą lydi švytėjimas |
| [Voxtype](https://voxtype.io/) | Veikia jūsų kompiuteryje. Įkelia bazinį anglų kalbos modelį, kuris užima 150MB | Pakeiskite modelį su `voxtype setup model`, o kitus nustatymus – `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia jūsų kompiuteryje. Atsisiunčia savo kalbos modelį nustatymo metu ir veikia kaip `hex.service` naudotojo paslauga | Atidarykite jo langą iš dėklo piktogramos viršutinėje juostoje arba paleidę `hex`, kad pakeistumėte modelį ir kitus nustatymus |

Paleiskite `omarchy default dictation`, kad pamatytumėte, kuris pasirinktas.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl spartiesiems klavišams, kuriems reikia Alt, naudokite `Left Alt`.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra vienas iš tų, į kuriuos perjungiate, norėdami diktuoti, trumpam palaikykite jį vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda jo simbolį.
- Pasirinkus Superwhisper, išjungiamas jo paties laikymo spartusis klavišas ir jo paties perjungiklis nustatomas į `Ctrl + Alt + Space`, kad jis būtų atskirtas nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jo atšaukimo spartusis klavišas lieka pasiekiamas. Jokios Superwhisper konfigūracijos `~/.config/hypr/` kataloge nereikia.
- Jei diktavimą nustatėte prieš `Alt + Space` tampant numatytuoju, vis dar galite turėti `F9` kalbėjimui laikant nuspaudus arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Norėdami atlaisvinti tuos klavišus programoms ir skydeliui, pašalinkite visus senus diktavimo susiejimus skiltyje _Setup > Keyboard > Keybindings_.

Savo spartiesiems klavišams ir scenarijams naudokite `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinktas variklis pasirūpina įrašymu ir transkribavimu.

### Kito variklio pridėjimas

Papildomi varikliai gali integruotis nekeičiant Omarchy:

- Pateikite vykdomąjį failą pavadinimu `omarchy-dictation-<backend>`, esantį `PATH`, kuris priima `start`, `stop` ir `toggle` ir greitai grąžina valdymą, o nesėkmės atveju – nenulinę būseną. `stop` turi sėkmingai baigtis, kai teikėjas yra neveiksnus arba nepasiekiamas.
- Pateikite `omarchy-install-dictation-<backend>` nustatymui; jį paleidžia `omarchy default dictation <backend>`. Jis sukonfigūruoja teikėją ir po sėkmingo nustatymo iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnį variklį ir išsaugo pasirinkimą.
- Variklių pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Pridėkite Defaults meniu įrašą per Omarchy meniu plėtinį, kad iškviestumėte tą parinkiklį.
- Pasirenkama darbalaukio integracija gali būti `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
