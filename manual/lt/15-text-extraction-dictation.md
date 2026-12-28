# Teksto išgavimas ir diktavimas

Du būdai, kaip gauti tekstą jo nerenkant: ištraukti jį iš bet ko, kas rodoma ekrane, arba jį pasakyti.

### Teksto išgavimas

Paspausk `Super + Ctrl + Print Screen`, kad pasirinktum ekrano sritį tekstui išgauti. Tesseract, atvirojo kodo OCR (teksto atpažinimo) sistema, tuomet greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada tereikia paspausti `Super + V`, kad įklijuotum. Tai taip pat yra Omarchy meniu skiltyje _Trigger > Capture_, kartu su kitais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai praverčia, kai reikia pasiimti adresus iš paveikslėlių poraščių arba telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinkimo buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikyk nuspaudęs `Right Alt` ir kalbėk, o kai atleisi, padiktuotas tekstas atsiras sufokusuotoje įvesties srityje. Arba paspausk `Alt + Space`, kad pradėtum diktuoti, ir dar kartą, kad sustabdytum.

Palaikomos keturios diktavimo posistemės (programos, atliekančios transkribavimą), ir tie patys spartieji klavišai veikia su kiekviena iš jų. Vieną pasirink per Omarchy meniu skiltį _Setup > Defaults > Dictation_. Pasirinkus posistemę, ji, jei reikia, įdiegiama ir tampa diktavimo numatytąja posisteme.

| Posistemė | Kaip ji veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytoji naujuose įdiegimuose, naudojanti apdorojimą debesyje be modelių atsisiuntimo naudojimui neprisijungus | Jos pačios nustatymų langas, kuriame pasirenki apdorojimą debesyje arba vietinį apdorojimą. Ją atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Veikia visiškai tavo kompiuteryje, be paskyros ar foninės paslaugos. 420MB atsisiuntimas. Taip pat pašalina „um“ ir klaidingas pradžias, tik anglų kalba | Nėra ką nustatyti. Kol klauso, viršutinėje juostoje rodoma mikrofono piktograma |
| [Voxtype](https://voxtype.io/) | Veikia tavo kompiuteryje. Įkelia bazinį anglų kalbos modelį, užimantį 150MB | Modelį keisk su `voxtype setup model`, o kitus nustatymus — `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia tavo kompiuteryje. Atsisiunčia savo kalbos modelį sąrankos metu ir veikia kaip `hex.service` naudotojo paslauga | Atidaryk jos langą iš dėklo piktogramos viršutinėje juostoje arba paleisk `hex`, kad pakeistum modelį ir kitus nustatymus |

Paleisk `omarchy default dictation`, kad pamatytum, kuri posistemė pasirinkta.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl sparčiuosiuose klavišuose, kuriems reikia Alt, naudok `Left Alt`.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, taip pat ir kai toks išdėstymas yra vienas iš tų, į kuriuos persijungi, norėdamas diktuoti, trumpam palaikyk jį nuspaudęs vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda savo simbolį.
- Pasirinkus Superwhisper, išjungiamas jos pačios laikymo spartusis klavišas, o jos pačios perjungimas nustatomas į `Ctrl + Alt + Space`, taip jį atskiriant nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jos atšaukimo spartusis klavišas lieka pasiekiamas. `~/.config/hypr/` aplanke nereikia jokios Superwhisper konfigūracijos.
- Jei diktavimą susitvarkei dar prieš tai, kai `Alt + Space` tapo numatytuoju, vis dar gali turėti `F9` kalbėjimui laikant nuspaudus arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Kad atlaisvintum tuos klavišus programoms ir skydeliui, pašalink visus senus diktavimo susiejimus skiltyje _Setup > Keyboard > Keybindings_.

Savo sparčiuosiuose klavišuose ir scenarijuose naudok `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinkta posistemė pasirūpina įrašymu ir transkribavimu.

### Kitos posistemės pridėjimas

Papildomos posistemės gali integruotis nekeičiant Omarchy:

- Pateik vykdomąjį failą pavadinimu `omarchy-dictation-<backend>`, esantį `PATH`, kuris priima `start`, `stop` ir `toggle`, greitai grįžta, o nesėkmės atveju praneša nenuline būsena. `stop` turi sėkmingai baigtis, kai teikėjas yra nenaudojamas arba nepasiekiamas.
- Pateik `omarchy-install-dictation-<backend>` sąrankai; `omarchy default dictation <backend>` jį paleidžia. Jis sukonfigūruoja teikėją ir po sėkmingos sąrankos iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnę posistemę ir išsaugo pasirinkimą.
- Posistemių pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Pridėk Defaults meniu įrašą per Omarchy meniu plėtinį, kad iškviestum tą parinkiklį.
- Pasirenkama darbalaukio integracija gali būti faile `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
