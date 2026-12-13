# Teksto išgavimas ir diktavimas

Du būdai gauti tekstą jo nerenkant: ištraukti jį iš bet ko ekrane arba jį padiktuoti.

### Teksto išgavimas

Paspauskite `Super + Ctrl + Print Screen`, kad pasirinktumėte ekrano sritį tekstui išgauti. Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, tada greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada tereikia paspausti `Super + V`, kad įklijuotumėte. Tai taip pat yra _Trigger > Capture_ Omarchy meniu, kartu su likusiais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai padeda, kai reikia paimti adresus iš paveikslėlių poraščių ar telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinkimo buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikykite nuspaudę `Right Alt` ir kalbėkite, o kai atleisite, padiktuotas tekstas atsiras sufokusuotoje įvesties srityje. Arba paspauskite `Alt + Space`, kad pradėtumėte diktuoti, ir dar kartą, kad sustotumėte.

Palaikomos trys diktavimo vidinės sistemos (programos, atliekančios transkribavimą), ir tie patys spartieji klavišai veikia su kiekviena iš jų. Pasirinkite vieną per _Setup > Defaults > Dictation_ Omarchy meniu. Pasirinkus vidinę sistemą, ji, jei reikia, įdiegiama ir tampa numatytąja diktavimui.

| Vidinė sistema | Kaip tai veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytoji naujuose diegimuose, naudojanti apdorojimą debesyje be modelių atsisiuntimo darbui neprisijungus | Jos pačios nustatymų langas, kuriame pasirenkate apdorojimą debesyje arba vietinį apdorojimą. Ją atnaujina `omarchy update` |
| [Voxtype](https://voxtype.io/) | Veikia jūsų kompiuteryje. Įkelia bazinį anglų kalbos modelį, užimantį 150MB | Pakeiskite modelį su `voxtype setup model`, o kitus nustatymus rasite `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia jūsų kompiuteryje. Sąrankos metu atsisiunčia savo kalbos modelį ir veikia kaip `hex.service` naudotojo tarnyba | Atidarykite jos langą iš dėklo piktogramos viršutinėje juostoje arba paleidę `hex`, kad pakeistumėte modelį ir kitus nustatymus |

Paleiskite `omarchy default dictation`, kad pamatytumėte, kuri pasirinkta.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl sparčiuosiuose klavišuose, kuriems reikia Alt, naudokite `Left Alt`.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra vienas iš tų, į kuriuos perjungiate, norėdami diktuoti, trumpam palaikykite jį nuspaudę vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda savo simbolį.
- Pasirinkus Superwhisper, išjungiamas jos pačios laikymo spartusis klavišas ir jos pačios perjungimas nustatomas į `Ctrl + Alt + Space`, kad jis liktų atskirtas nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jos atšaukimo spartusis klavišas lieka pasiekiamas. Jokios Superwhisper konfigūracijos `~/.config/hypr/` nereikia.
- Jei diktavimą susikonfigūravote prieš tai, kai `Alt + Space` tapo numatytuoju, vis dar galite turėti `F9` diktavimui laikant nuspaudus arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Kad atlaisvintumėte tuos klavišus programoms ir skydeliui, pašalinkite visus pasenusius diktavimo susiejimus skiltyje _Setup > Keyboard > Keybindings_.

Savo sparčiuosiuose klavišuose ir scenarijuose naudokite `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinkta vidinė sistema pasirūpina įrašymu ir transkribavimu.

### Kitos vidinės sistemos pridėjimas

Papildomos vidinės sistemos gali integruotis nekeičiant Omarchy:

- Pateikite vykdomąjį failą pavadinimu `omarchy-dictation-<backend>` `PATH`, kuris priima `start`, `stop` ir `toggle` ir greitai baigia darbą, o įvykus nesėkmei grąžina nenulinę būseną. `stop` turi sėkmingai baigtis, kai teikėjas yra nenaudojamas arba nepasiekiamas.
- Pateikite `omarchy-install-dictation-<backend>` sąrankai; `omarchy default dictation <backend>` jį paleidžia. Jis sukonfigūruoja teikėją ir po sėkmingos sąrankos iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnę vidinę sistemą ir išsaugo pasirinkimą.
- Vidinių sistemų pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Pridėkite Defaults meniu įrašą per Omarchy meniu plėtinį, kad iškviestumėte tą pasirinkiklį.
- Pasirenkama darbalaukio integracija gali būti `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
