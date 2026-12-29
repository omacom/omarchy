# Teksto išgavimas ir diktavimas

Du būdai gauti tekstą jo nerenkant: ištraukti jį iš bet ko ekrane arba jį ištarti.

### Teksto išgavimas

Paspauskite `Super + Ctrl + Print Screen`, kad pasirinktumėte ekrano sritį teksto išgavimui. Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, tada greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada tiesiog paspauskite `Super + V`, kad įklijuotumėte. Tai taip pat yra Omarchy meniu skiltyje _Trigger > Capture_, kartu su kitais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai padeda ištraukiant adresus iš paveikslėlių poraščių arba telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinkimo buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikykite nuspaudę `Right Alt` ir kalbėkite, o padiktuotas tekstas, kai atleisite, bus rodomas sufokusuotoje įvesties srityje. Arba paspauskite `Alt + Space`, kad pradėtumėte diktuoti, ir dar kartą, kad sustabdytumėte.

Palaikomos keturios diktavimo vidinės sistemos (programos, atliekančios transkribavimą), ir tie patys spartieji klavišai veikia su kiekviena iš jų. Pasirinkite vieną Omarchy meniu per _Setup > Defaults > Dictation_. Pasirinkus vidinę sistemą, ji, jei reikia, įdiegiama ir tampa numatytąja diktavimui.

| Vidinė sistema | Kaip ji veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytoji naujuose diegimuose visomis kitomis kalbomis, naudojanti debesies apdorojimą be neprisijungus naudojamų modelių atsisiuntimų | Jos pačios nustatymų langas, kuriame pasirenkate debesies arba vietinį apdorojimą. Ją atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Numatytoji naujuose diegimuose arabų, kinų, olandų, anglų, prancūzų, vokiečių, graikų, italų, japonų, korėjiečių, lenkų, portugalų, ispanų ir vietnamiečių kalbomis, ir ji pati atpažįsta, kuria iš jų kalbate. Veikia visiškai jūsų kompiuteryje, be paskyros ar foninės paslaugos. 430MB atsisiuntimas, plius apie 440MB Intel Panther Lake sistemoje, kur ji veikia NPU. Taip pat pašalina „um“ ir netikras pradžias | Nėra ką nustatyti. Kol ji klausosi, muzika ir vaizdo įrašai pristabdomi, viršutinėje juostoje rodoma mikrofono piktograma, o lango apačioje švytėjimas seka jūsų balsą |
| [Voxtype](https://voxtype.io/) | Veikia jūsų kompiuteryje. Įkelia bazinį anglų kalbos modelį, užimantį 150MB | Pakeiskite modelį komanda `voxtype setup model`, o kitus nustatymus — `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia jūsų kompiuteryje. Sąrankos metu atsisiunčia savo kalbos modelį ir veikia kaip `hex.service` naudotojo paslauga | Atidarykite jos langą iš dėklo piktogramos viršutinėje juostoje arba paleidę `hex`, kad pakeistumėte modelį ir kitus nustatymus |

Paleiskite `omarchy default dictation`, kad pamatytumėte, kuri pasirinkta.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl sparčiuosiuose klavišuose, kuriems reikia Alt, naudokite `Left Alt`.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra vienas iš tų, į kuriuos persijungiate, norėdami diktuoti, trumpam palaikykite jį nuspaustą vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda savo simbolį.
- Pasirinkus Superwhisper, išjungiamas jos pačios laikymo spartusis klavišas ir jos pačios perjungimas nustatomas į `Ctrl + Alt + Space`, taip jį atskiriant nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jos atšaukimo spartusis klavišas lieka pasiekiamas. Jokios Superwhisper konfigūracijos `~/.config/hypr/` nereikia.
- Jei diktavimą nustatėte prieš `Alt + Space` tampant numatytuoju, vis dar galite turėti `F9` „paspausk ir kalbėk“ režimui arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Kad atlaisvintumėte tuos klavišus programoms ir skydeliui, pašalinkite visus senus diktavimo susiejimus skiltyje _Setup > Keyboard > Keybindings_.

Savo sparčiuosiuose klavišuose ir scenarijuose naudokite `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinkta vidinė sistema pasirūpina įrašymu ir transkribavimu.

### Kitos vidinės sistemos pridėjimas

Papildomos vidinės sistemos gali būti integruotos nekeičiant Omarchy:

- Pateikite vykdomąjį failą pavadinimu `omarchy-dictation-<backend>`, esantį `PATH`, kuris priima `start`, `stop` ir `toggle` ir greitai grąžina valdymą, o nepavykus grąžina nenulinę būseną. `stop` turi sėkmingai baigtis, kai teikėjas yra neveiksnus arba nepasiekiamas.
- Pateikite `omarchy-install-dictation-<backend>` sąrankai; `omarchy default dictation <backend>` jį paleidžia. Jis sukonfigūruoja teikėją ir po sėkmingos sąrankos iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnę vidinę sistemą ir išsaugo pasirinkimą.
- Vidinių sistemų pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Pridėkite Defaults meniu įrašą per Omarchy meniu plėtinį, kad būtų iškviestas tas parinkiklis.
- Neprivaloma darbalaukio integracija gali būti `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
