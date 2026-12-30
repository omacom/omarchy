# Teksto išgavimas ir diktavimas

Du būdai gauti tekstą jo nerašant: ištraukti jį iš bet ko ekrane arba pasakyti balsu.

### Teksto išgavimas

Paspauskite `Super + Ctrl + Print Screen`, kad pasirinktumėte ekrano sritį teksto išgavimui. Tesseract, atvirojo kodo OCR (teksto atpažinimo) variklis, tada greitai pavers tą pasirinkimą tekstu ir įdės jį į iškarpinę. Tada tereikia paspausti `Super + V`, kad įklijuotumėte. Tai taip pat yra _Trigger > Capture_ Omarchy meniu, kartu su likusiais [fiksavimo įrankiais](14-screenshots-recording.md).

Tai labai praverčia norint paimti adresus iš paveikslėlių poraščių arba telefono numerius, įterptus į svetainių antraštes.

![Pranešimas, patvirtinantis, kad tekstas iš pasirinkimo buvo nukopijuotas į iškarpinę](images/text-extraction.webp)

### Diktavimas

Laikykite nuspaudę `Right Alt` ir kalbėkite, ir padiktuotas tekstas atsiras sufokusuotame įvesties lauke. Arba paspauskite `Alt + Space`, kad pradėtumėte diktuoti, ir dar kartą, kad sustotumėte.

Palaikomos keturios diktavimo vidinės sistemos (programos, atliekančios transkribavimą), ir tie patys spartieji klavišai veikia su kiekviena iš jų. Pasirinkite vieną per _Setup > Dictation > Engine_ Omarchy meniu. Pasirinkus vidinę sistemą, ji prireikus įdiegiama ir tampa numatytąja diktavimui.

| Vidinė sistema | Kaip ji veikia | Nustatymai |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Numatytoji naujuose įdiegimuose visomis kitomis kalbomis, naudojanti debesies apdorojimą be neprisijungus naudojamų modelių atsisiuntimų | Jo paties nustatymų langas, kuriame pasirenkate debesies arba vietinį apdorojimą. Ją atnaujina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Numatytoji naujuose įdiegimuose arabų, kinų, olandų, anglų, prancūzų, vokiečių, graikų, italų, japonų, korėjiečių, lenkų, portugalų, ispanų ir vietnamiečių kalbomis, ir ji pati atpažįsta, kuria iš jų kalbate. Veikia visiškai jūsų kompiuteryje, be paskyros ar foninės paslaugos. 430MB atsisiuntimas, plius apie 440MB Intel Panther Lake sistemoje, kur ji veikia NPU. Taip pat pašalina „um“ ir klaidingas pradžias | Nieko nereikia nustatyti. Ji viską surašo iš karto, kai sustojate, arba rašo jums kalbant su _Setup > Dictation > Live_. Vardai lange, į kurį diktuojate, gaunasi teisingi, nes ji skaito langą jums kalbant, nieko nesaugodama ir nesiųsdama. Kitus vardus ir terminus, kuriuos ji supranta neteisingai, įrašykite skiltyje _Setup > Dictation > Words_, po vieną eilutėje. Kol ji klausosi, muzika ir vaizdo įrašai pristabdomi, viršutinėje juostoje rodoma mikrofono piktograma, o lango apačioje jūsų balsą lydi švytėjimas |
| [Voxtype](https://voxtype.io/) | Veikia jūsų kompiuteryje. Įkelia bazinį anglų kalbos modelį, užimantį 150MB | Modelį pakeiskite su `voxtype setup model`, o kitus nustatymus – `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Veikia jūsų kompiuteryje. Sąrankos metu atsisiunčia savo kalbos modelį ir veikia kaip `hex.service` naudotojo paslauga | Atidarykite jo langą iš dėklo piktogramos viršutinėje juostoje arba paleidę `hex`, kad pakeistumėte modelį ir kitus nustatymus |

Paleiskite `omarchy default dictation`, kad pamatytumėte, kuri pasirinkta.

Keletas dalykų, kuriuos reikia žinoti apie klavišus:

- `Right Alt` taip pat pradeda diktavimą, kai naudojamas kartu su kitu modifikatoriumi, todėl spartiesiems klavišams, kuriems reikia Alt, naudokite `Left Alt`.
- Klaviatūros išdėstymuose, kuriuose `Right Alt` yra AltGr, įskaitant atvejus, kai toks išdėstymas yra vienas iš tų, į kuriuos persijungiate, norėdami diktuoti, trumpam palaikykite jį vieną. AltGr, paspaustas kartu su kitu klavišu, vis tiek įveda savo simbolį.
- Pasirinkus Superwhisper, išjungiamas jo paties laikymo spartusis klavišas ir jo perjungimas nustatomas į `Ctrl + Alt + Space`, taip atskiriant jį nuo Omarchy įrašymo klavišų. Superwhisper reikalauja bent vieno savo įrašymo sparčiojo klavišo, o jo atšaukimo spartusis klavišas lieka pasiekiamas. Jokios Superwhisper konfigūracijos `~/.config/hypr/` nereikia.
- Jei diktavimą nustatėte prieš `Alt + Space` tampant numatytuoju, vis dar galite turėti `F9` paspausk-ir-kalbėk funkcijai arba `Super + Ctrl + X` diktavimui perjungti. Agentų skydelis taip pat naudoja `Super + Ctrl + X`. Norėdami atlaisvinti tuos klavišus programoms ir skydeliui, pašalinkite visus senus diktavimo susiejimus skiltyje _Setup > Keyboard > Keybindings_.

Savo spartiesiems klavišams ir scenarijams naudokite `omarchy dictation start`, `omarchy dictation stop` ir `omarchy dictation toggle`. Pasirinkta vidinė sistema tvarko įrašymą ir transkribavimą.

### Kitos vidinės sistemos pridėjimas

Papildomos vidinės sistemos gali integruotis nekeičiant Omarchy:

- Pateikite vykdomąjį failą pavadinimu `omarchy-dictation-<backend>` `PATH` kelyje, kuris priima `start`, `stop` ir `toggle`, greitai baigia darbą ir gedimo atveju grąžina nenulinę būseną. `stop` turi sėkmingai baigtis, kai teikėjas yra nenaudojamas arba nepasiekiamas.
- Pateikite `omarchy-install-dictation-<backend>` sąrankai; `omarchy default dictation <backend>` jį paleidžia. Jis sukonfigūruoja teikėją ir po sėkmingos sąrankos iškviečia `omarchy-dictation-use <backend>`, kuris sustabdo ankstesnę vidinę sistemą ir išsaugo pasirinkimą.
- Vidinių sistemų pavadinimuose naudojamos mažosios raidės, skaitmenys ir brūkšneliai.
- Per Omarchy meniu plėtinį pridėkite meniu įrašą `setup.dictation.engine`, kad iškviestumėte tą parinkiklį.
- Pasirenkama darbalaukio integracija gali būti `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
