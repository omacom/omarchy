# Teksto išgavimas ir diktavimas

Du būdai gauti tekstą jo nerenkant klaviatūra: ištraukti jį iš bet ko, kas yra ekrane, arba jį ištarti.

### Teksto išgavimas

Paspauskite `Super + Ctrl + Print Screen`, kad pasirinktumėte ekrano sritį teksto išgavimui. Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, tada greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada tiesiog paspauskite `Super + V`, kad įklijuotumėte. Tai taip pat yra _Trigger > Capture_ Omarchy meniu, kartu su likusiais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai praverčia, kai reikia paimti adresus iš paveikslėlių poraščių arba telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinkimo buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikykite nuspaudę `Right Alt` ir kalbėkite, ir padiktuotas tekstas atsiras sufokusuotoje įvesties srityje. Arba paspauskite `Alt + Space`, kad pradėtumėte diktuoti, ir dar kartą, kad sustotumėte.

Palaikomi keturi diktavimo backendai (programos, kurios atlieka transkribavimą), ir tie patys spartieji klavišai veikia su kiekvienu iš jų. Pasirinkite vieną per _Setup > Defaults > Dictation_ Omarchy meniu. Pasirinkus backendą, jis įdiegiamas, jei reikia, ir tampa numatytuoju diktavimui.

| Backendas | Kaip jis veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytasis naujuose įdiegimuose visomis kitomis kalbomis, naudojantis debesies apdorojimą be atsisiunčiamų neprisijungus veikiančių modelių | Jo paties nustatymų langas, kuriame pasirenkate debesies arba vietinį apdorojimą. Jį nuolat atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Numatytasis naujuose įdiegimuose arabų, kinų, olandų, anglų, prancūzų, vokiečių, graikų, italų, japonų, korėjiečių, lenkų, portugalų, ispanų ir vietnamiečių kalbomis, ir jis pats atpažįsta, kuria iš jų kalbate. Veikia visiškai jūsų kompiuteryje, be paskyros ar foninės paslaugos. 430MB atsisiuntimas, plius apie 440MB Intel Panther Lake, kur jis veikia NPU. Taip pat pašalina „um“ ir klaidingas pradžias | Nėra ko nustatyt. Jis įveda viską iš karto, kai nustoja kalbėti, arba jums kalbant su `omarchy dictation live on`. Kol jis klausosi, muzika ir vaizdo įrašai pristabdomi, viršutinėje juostoje rodoma mikrofono piktograma, o švytėjimas seka jūsų balsą palei lango apačią |
| [Voxtype](https://voxtype.io/) | Veikia jūsų kompiuteryje. Įkelia bazinį anglų kalbos modelį, kuris užima 150MB | Pakeiskite modelį su `voxtype setup model`, o kitus nustatymus — `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia jūsų kompiuteryje. Sąrankos metu atsisiunčia savo kalbos modelį ir veikia kaip `hex.service` naudotojo paslauga | Atidarykite jo langą iš dėklo piktogramos viršutinėje juostoje arba paleidę `hex`, kad pakeistumėte modelį ir kitus nustatymus |

Paleiskite `omarchy default dictation`, kad pamatytumėte, kuris yra pasirinktas.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl naudokite `Left Alt` sparčiuosiuose klavišuose, kuriems reikia Alt.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra vienas iš tų, į kuriuos perjungiate, akimirką palaikykite jį vieną, kad diktuotumėte. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda jo simbolį.
- Pasirinkus Superwhisper, išjungiamas jo paties laikymo spartusis klavišas ir jo paties perjungimas nustatomas į `Ctrl + Alt + Space`, laikant jį atskirai nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jo atšaukimo spartusis klavišas lieka prieinamas. Jokios Superwhisper konfigūracijos `~/.config/hypr/` nereikia.
- Jei diktavimą nustatėte prieš `Alt + Space` tampant numatytuoju, vis dar galite turėti `F9` kalbėjimui laikant nuspaudus arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Kad atlaisvintumėte tuos klavišus programoms ir skydeliui, pašalinkite visus senus diktavimo susiejimus skiltyje _Setup > Keyboard > Keybindings_.

Savo sparčiuosiuose klavišuose ir scenarijuose naudokite `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinktas backendas atlieka įrašymą ir transkribavimą.

### Kito backendo pridėjimas

Papildomi backendai gali integruotis nekeičiant Omarchy:

- Pateikite vykdomąjį failą pavadinimu `omarchy-dictation-<backend>` `PATH`, kuris priima `start`, `stop` ir `toggle` ir greitai grįžta, su nenuline būsena gedimo atveju. `stop` turi sėkmingai veikti, kai teikėjas yra neveiklus arba nepasiekiamas.
- Pateikite `omarchy-install-dictation-<backend>` sąrankai; `omarchy default dictation <backend>` jį paleidžia. Jis sukonfigūruoja teikėją ir po sėkmingos sąrankos iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnį backendą ir išsaugo pasirinkimą.
- Backendų pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Pridėkite Defaults meniu įrašą per Omarchy meniu plėtinį, kad iškviestumėte tą selektorių.
- Pasirinktinė darbalaukio integracija gali būti `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
