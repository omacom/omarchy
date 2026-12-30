# Teksto ištraukimas ir diktavimas

Du būdai gauti tekstą jo nerenkant klaviatūra: ištraukti jį iš bet ko, kas rodoma ekrane, arba jį ištarti.

### Teksto ištraukimas

Paspauskite `Super + Ctrl + Print Screen`, kad pasirinktumėte ekrano sritį teksto ištraukimui. Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, tada greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada jums tereikia paspausti `Super + V`, kad įklijuotumėte. Tai taip pat rasite Omarchy meniu skiltyje _Trigger > Capture_, kartu su likusiais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai padeda ištraukiant adresus iš paveikslėlių poraščių ar telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinkimo buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikykite nuspaudę `Right Alt` ir kalbėkite, ir diktuojamas tekstas atsiras sufokusuotame įvesties lauke. Arba paspauskite `Alt + Space`, kad pradėtumėte diktuoti, ir dar kartą, kad sustotumėte.

Palaikomos keturios diktavimo posistemės (programos, atliekančios transkribavimą), ir tie patys spartieji klavišai veikia su kiekviena iš jų. Pasirinkite vieną Omarchy meniu per _Setup > Dictation > Engine_. Pasirinkus posistemę, ji prireikus įdiegiama ir tampa numatytąja diktavimui.

| Backend | How it works | Settings |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytoji naujuose įdiegimuose visomis kitomis kalbomis, naudojanti apdorojimą debesyje be modelių, skirtų naudojimui neprisijungus, atsisiuntimo | Jos pačios nustatymų langas, kuriame pasirenkate apdorojimą debesyje arba vietinį apdorojimą. Ją nuolat atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Numatytoji naujuose įdiegimuose arabų, kinų, olandų, anglų, prancūzų, vokiečių, graikų, italų, japonų, korėjiečių, lenkų, portugalų, ispanų ir vietnamiečių kalbomis, ir ji pati atpažįsta, kuria iš jų kalbate. Veikia visiškai jūsų kompiuteryje, be paskyros ar foninės paslaugos. 430MB atsisiuntimas, plius apie 440MB Intel Panther Lake sistemose, kur ji veikia NPU. Taip pat pašalina „um“ ir klaidingas pradžias | Nieko nereikia nustatyti. Ji surenka viską iš karto, kai sustojate, arba jums kalbant, naudojant _Setup > Dictation > Live_. Pavadinimus ir terminus, kuriuos ji supranta neteisingai, surašykite skiltyje _Setup > Dictation > Words_, po vieną eilutėje. Kol ji klausosi, muzika ir vaizdo įrašai pristabdomi, viršutinėje juostoje rodoma mikrofono piktograma, o lango apačioje pagal jūsų balsą slenka švytėjimas |
| [Voxtype](https://voxtype.io/) | Veikia jūsų kompiuteryje. Įkelia bazinį anglų kalbos modelį, kuris užima 150MB | Modelį keiskite su `voxtype setup model`, o kitus nustatymus – faile `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia jūsų kompiuteryje. Sąrankos metu atsisiunčia savo kalbos modelį ir veikia kaip `hex.service` naudotojo paslauga | Norėdami pakeisti modelį ir kitus nustatymus, atidarykite jos langą iš dėklo piktogramos viršutinėje juostoje arba paleisdami `hex` |

Paleiskite `omarchy default dictation`, kad pamatytumėte, kuri pasirinkta.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl spartiesiems klavišams, kuriems reikia Alt, naudokite `Left Alt`.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra vienas iš tų, į kuriuos persijungiate, norėdami diktuoti, trumpam palaikykite jį vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda savo simbolį.
- Pasirinkus Superwhisper, išjungiamas jos pačios laikymo spartusis klavišas, o jos pačios perjungimo klavišas nustatomas į `Ctrl + Alt + Space`, kad jis liktų atskiras nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jos atšaukimo spartusis klavišas lieka prieinamas. Jokios Superwhisper konfigūracijos kataloge `~/.config/hypr/` nereikia.
- Jei diktavimą nustatėte prieš `Alt + Space` tampant numatytuoju, vis dar galite turėti `F9` kalbėjimui laikant nuspaudus arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Norėdami atlaisvinti tuos klavišus programoms ir skydeliui, pašalinkite visus pasenusius diktavimo susiejimus skiltyje _Setup > Keyboard > Keybindings_.

Savo spartiesiems klavišams ir scenarijams naudokite `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinkta posistemė atlieka įrašymą ir transkripciją.

### Kitos posistemės pridėjimas

Papildomos posistemės gali būti integruotos nekeičiant Omarchy:

- Pateikite `PATH` esantį vykdomąjį failą pavadinimu `omarchy-dictation-<backend>`, kuris priima `start`, `stop` ir `toggle` ir greitai baigia darbą, o gedimo atveju grąžina nenulinę būseną. `stop` turi sėkmingai veikti, kai teikėjas yra neveiklus arba nepasiekiamas.
- Pateikite `omarchy-install-dictation-<backend>` sąrankai; `omarchy default dictation <backend>` jį paleidžia. Jis sukonfigūruoja teikėją ir po sėkmingos sąrankos iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnę posistemę ir išsaugo pasirinkimą.
- Posistemių pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Pridėkite meniu įrašą po `setup.dictation.engine` per Omarchy meniu plėtinį, kad būtų iškviečiamas tas pasirinkimo įrankis.
- Pasirinktinė darbalaukio integracija gali būti faile `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
