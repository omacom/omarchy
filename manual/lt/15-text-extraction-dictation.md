# Teksto išgavimas ir diktavimas

Du būdai gauti tekstą nerenkant jo klaviatūra: ištraukti jį iš bet ko, kas yra ekrane, arba jį ištarti.

### Teksto išgavimas

Paspauskite `Super + Ctrl + Print Screen`, kad pasirinktumėte ekrano sritį teksto išgavimui. Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, tada greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada jums tereikia paspausti `Super + V`, kad įklijuotumėte. Tai taip pat rasite _Trigger > Capture_ Omarchy meniu, kartu su kitais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai praverčia norint paimti adresus iš paveikslėlių poraščių ar telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad pasirinkimo tekstas buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikykite nuspaudę `Right Alt` ir kalbėkite, o padiktuotas tekstas atsiras sufokusuotoje įvesties srityje. Arba paspauskite `Alt + Space`, kad pradėtumėte diktuoti, ir dar kartą, kad sustabdytumėte.

Palaikomi du diktavimo varikliai (programos, kurios atlieka transkripciją), ir su abiem veikia tie patys spartieji klavišai. Pasirinkite vieną per _Setup > Dictation > Engine_ Omarchy meniu. Pasirinkus variklį, jis prireikus įdiegiamas ir tampa numatytuoju diktavimui.

| Variklis | Kaip jis veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytasis naujuose įdiegimuose visomis kitomis kalbomis, kur pirmą kartą paspaudus `Alt + Space` jis įdiegiamas (65MB atsisiuntimas). Naudoja apdorojimą debesyje, nereikalaujantį neprisijungus veikiančių modelių atsisiuntimų | Jo paties nustatymų langas, kuriame pasirenkate apdorojimą debesyje arba vietinį apdorojimą. Jį atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Numatytasis naujuose įdiegimuose arabų, kinų, nyderlandų, anglų, prancūzų, vokiečių, graikų, italų, japonų, korėjiečių, lenkų, portugalų, ispanų ir vietnamiečių kalbomis, ir jis pats supranta, kuria iš jų kalbate. Veikia visiškai jūsų kompiuteryje, be paskyros ar foninės paslaugos. 430MB atsisiuntimas, plius apie 440MB su Intel Panther Lake, kur jis veikia NPU. Taip pat pašalina „um“ ir nerišlius bandymus pradėti | Nieko nereikia nustatyti. Jis viską surenka iš karto, kai sustojate, arba rašo jums kalbant su _Setup > Dictation > Live_. Vardai lange, į kurį diktuojate, gaunasi teisingi, nes jis skaito langą jums kalbant, nieko nesaugodamas ir nieko niekur nesiųsdamas. Kitus vardus ir terminus, kuriuos jis supranta neteisingai, surašykite _Setup > Dictation > Words_, po vieną eilutėje. Kol jis klausosi, muzika ir vaizdo įrašai pristabdomi, viršutinėje juostoje rodoma mikrofono piktograma, o lango apačioje švytėjimas seka jūsų balsą |

Paleiskite `omarchy default dictation`, kad pamatytumėte, kuris iš jų pasirinktas.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl sparčiuosius klavišus, kuriems reikia Alt, naudokite su `Left Alt`.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, įskaitant atvejį, kai toks išdėstymas yra vienas iš tų, į kuriuos persijungiate, norėdami diktuoti, trumpam palaikykite jį vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda savo simbolį.
- Pasirinkus Superwhisper, jo paties laikymo spartusis klavišas išjungiamas, o jo perjungimo klavišas nustatomas į `Ctrl + Alt + Space`, kad jis liktų atskirtas nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jo atšaukimo spartusis klavišas lieka prieinamas. Jokios Superwhisper konfigūracijos `~/.config/hypr/` nereikia.
- Jei diktavimą nustatėte dar prieš `Alt + Space` tampant numatytuoju, vis dar galite turėti `F9` kalbėjimui paspaudus arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Norėdami atlaisvinti tuos klavišus programoms ir skydeliui, pašalinkite visus senus diktavimo susiejimus iš _Setup > Keyboard > Keybindings_.

Savo sparčiuosiuose klavišuose ir scenarijuose naudokite `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinktas variklis pasirūpina įrašymu ir transkripcija.

### Kito variklio pridėjimas

Papildomi varikliai gali integruotis nekeičiant Omarchy:

- Pateikite `PATH` esantį vykdomąjį failą pavadinimu `omarchy-dictation-<backend>`, kuris priima `start`, `stop` ir `toggle`, greitai grįžta ir gedimo atveju grąžina nenulinę būseną. `stop` turi sėkmingai baigtis, kai teikėjas yra neveiksnus arba nepasiekiamas.
- Pateikite `omarchy-install-dictation-<backend>` nustatymui; jį paleidžia `omarchy default dictation <backend>`. Jis sukonfigūruoja teikėją ir po sėkmingo nustatymo iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnį variklį ir išsaugo pasirinkimą.
- Variklių pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Per Omarchy meniu plėtinį pridėkite meniu įrašą po `setup.dictation.engine`, kad jis iškviestų tą pasirinkimo įrankį.
- Pasirinktinė darbalaukio integracija gali būti `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
