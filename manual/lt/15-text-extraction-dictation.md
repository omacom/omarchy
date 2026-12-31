# Teksto ištraukimas ir diktavimas

Du būdai gauti tekstą jo nerenkant klaviatūra: ištraukti jį iš bet ko ekrane arba jį ištarti.

### Teksto ištraukimas

Paspauskite `Super + Ctrl + Print Screen`, kad pasirinktumėte ekrano sritį teksto ištraukimui. Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, tada greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada jums tereikia paspausti `Super + V`, kad įklijuotumėte. Tai taip pat rasite Omarchy meniu skiltyje _Paleidiklis > Fiksavimas_, kartu su likusiais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai praverčia ištraukiant adresus iš paveikslėlių poraščių arba telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinktos srities buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikykite nuspaudę `Right Alt` ir kalbėkite, ir padiktuotas tekstas atsiras sufokusuotoje įvesties srityje. Arba paspauskite `Alt + Space`, kad pradėtumėte diktuoti, ir dar kartą, kad sustotumėte.

Palaikomos keturios diktavimo posistemės (programos, atliekančios transkribavimą), ir tie patys spartieji klavišai veikia su kiekviena iš jų. Pasirinkite vieną Omarchy meniu skiltyje _Sąranka > Diktavimas > Variklis_. Pasirinkus posistemę, ji įdiegiama, jei reikia, ir tampa numatytąja diktavimui.

| Posistemė | Kaip ji veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytoji naujuose įdiegimuose visomis kitomis kalbomis, kur pirmą kartą paspaudus `Alt + Space` ji įdiegiama (65MB atsisiuntimas). Naudoja debesijos apdorojimą be neprisijungus naudojamų modelių atsisiuntimų | Jos pačios nustatymų langas, kuriame pasirenkate debesijos arba vietinį apdorojimą. Ją atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Numatytoji naujuose įdiegimuose arabų, kinų, olandų, anglų, prancūzų, vokiečių, graikų, italų, japonų, korėjiečių, lenkų, portugalų, ispanų ir vietnamiečių kalbomis, ir ji pati atpažįsta, kuria iš jų kalbate. Veikia visiškai jūsų kompiuteryje, be paskyros ar foninės paslaugos. 430MB atsisiuntimas, plius apie 440MB su Intel Panther Lake, kur ji veikia NPU. Taip pat pašalina „um“ ir klaidingas pradžias | Nieko nereikia nustatyti. Ji surenka viską iš karto, kai baigiate, arba jums kalbant su _Sąranka > Diktavimas > Tiesiogiai_. Vardai lange, į kurį diktuojate, išeina teisingi, nes ji skaito langą jums kalbant, nieko nesaugodama ir nesiųsdama. Kitus vardus ir terminus, kuriuos ji supranta neteisingai, išvardykite skiltyje _Sąranka > Diktavimas > Žodžiai_, po vieną eilutėje. Kol ji klausosi, muzika ir vaizdo įrašai pristabdomi, viršutinėje juostoje rodoma mikrofono piktograma, o lango apačioje švytėjimas seka jūsų balsą |
| [Voxtype](https://voxtype.io/) | Veikia jūsų kompiuteryje. Įkelia bazinį anglų kalbos modelį, užimantį 150MB | Pakeiskite modelį su `voxtype setup model`, o kitus nustatymus – faile `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia jūsų kompiuteryje. Sąrankos metu atsisiunčia savo kalbos modelį ir veikia kaip `hex.service` naudotojo paslauga | Atidarykite jos langą iš dėklo piktogramos viršutinėje juostoje arba paleidę `hex`, kad pakeistumėte modelį ir kitus nustatymus |

Paleiskite `omarchy default dictation`, kad pamatytumėte, kuri pasirinkta.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl spartiesiems klavišams, kuriems reikia Alt, naudokite `Left Alt`.
- Klaviatūros išdėstymuose, kur `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra vienas iš tų, į kuriuos persijungiate, norėdami diktuoti, trumpam palaikykite jį vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda savo simbolį.
- Pasirinkus Superwhisper, išjungiamas jos pačios laikymo spartusis klavišas ir jos pačios perjungimas nustatomas į `Ctrl + Alt + Space`, taip jį atskiriant nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jos atšaukimo spartusis klavišas lieka prieinamas. Jokios Superwhisper konfigūracijos kataloge `~/.config/hypr/` nereikia.
- Jei diktavimą nustatėte prieš `Alt + Space` tampant numatytuoju, vis dar galite turėti `F9` kalbėjimui laikant nuspaudus arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Norėdami atlaisvinti tuos klavišus programoms ir skydeliui, pašalinkite visus senus diktavimo susiejimus skiltyje _Sąranka > Klaviatūra > Klavišų susiejimai_.

Savo spartiesiems klavišams ir scenarijams naudokite `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinkta posistemė tvarko įrašymą ir transkribavimą.

### Kitos posistemės pridėjimas

Papildomos posistemės gali integruotis nekeičiant Omarchy:

- Pateikite vykdomąjį failą pavadinimu `omarchy-dictation-<backend>` kelyje `PATH`, kuris priima `start`, `stop` ir `toggle`, greitai grįžta ir gedimo atveju grąžina nenulinę būseną. `stop` turi sėkmingai baigtis, kai teikėjas nieko nedaro arba yra nepasiekiamas.
- Pateikite `omarchy-install-dictation-<backend>` sąrankai; `omarchy default dictation <backend>` jį paleidžia. Jis sukonfigūruoja teikėją ir po sėkmingos sąrankos iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnę posistemę ir išsaugo pasirinkimą.
- Posistemių pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Pridėkite meniu įrašą po `setup.dictation.engine` per Omarchy meniu plėtinį, kad iškviestumėte tą parinkiklį.
- Pasirenkama darbalaukio integracija gali būti faile `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
