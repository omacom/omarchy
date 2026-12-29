# Ekrano kopijos ir įrašymas

Viskas, ką galima paimti iš ekrano, kabo ant Print Screen klavišo. Vienas klavišas pats vienas padaro nuotrauką, o modifikatoriai įrašo, paima spalvą arba tekstą, esantį srityje. Jei jūsų klaviatūra apskritai neturi Print Screen klavišo, `Super + Ctrl + Alt + C` padaro tą pačią ekrano kopiją, o `Super + Ctrl + C` atidaro visą rinkinį kaip meniu.

| Spartusis klavišas | Funkcija |
| ------ | -------- |
| `Print Screen` | Ekrano kopija |
| `Super + Ctrl + Alt + C` | Ekrano kopija |
| `Alt + Print Screen` | Ekrano įrašymas (arba šiuo metu vykstančio sustabdymas) |
| `Super + Shift + Ctrl + Alt + C` | Ekrano įrašymas be garso, praleidžiant meniu (paspauskite dar kartą, kad sustabdytumėte) |
| `Super + Print Screen` | Spalvų parinkiklis |
| `Super + Ctrl + Print Screen` | Teksto išskyrimas iš srities |
| `Super + Ctrl + C` | Fiksavimo meniu |
| `Super + Ctrl + .` | Nuotraukos arba vaizdo įrašo perkodavimas |

## Ekrano kopijos

Paspauskite `Print Screen` (arba `Super + Ctrl + Alt + C`) ir Omasnap užfiksuos sufokusuotą monitorių dar prieš pasirodant jo perdangai, todėl niekas nepaslinks po jumis, kol taikotės. Vilkite laisvos formos sritį, spustelėkite langą, kad jį užfiksuotumėte, arba spustelėkite tuščią vietą, kad užfiksuotumėte visą monitorių. Prieš braižydami paspauskite `S`, kad užfiksuotumėte slenkančią sritį. Persigalvojote? Paspauskite tą patį klavišą dar kartą, kad uždarytumėte Omasnap.

Po to, kai pasirenkate sritį, Omasnap išsaugo kadrą, nukopijuoja jį į iškarpinę ir parodo pranešimą su jo miniatiūra, kaip tai daro išsaugotas ekrano įrašas. Pasirinkite Open, kad peržiūrėtumėte išsaugotą kadrą savo vaizdų peržiūros programoje, arba Edit, kad jį anotuotumėte.

Anotacijų redaktorius gali braižyti strėles, linijas, figūras, paryškinimus, sunumeruotus žymeklius, tekstą ir saugias redakcijas; apkarpyti arba iškirpti dalį vaizdo; atlikti jo teksto OCR; ir pridėti foną. Redaktoriuje paspauskite `Enter`, kad nukopijuotumėte ir išsaugotumėte galutinį PNG, `Ctrl + C`, kad nukopijuotumėte neišsaugodami, arba `Ctrl + S`, kad išsaugotumėte nekopijuodami.

Išsaugotos ekrano kopijos pagal numatytuosius nustatymus patenka į `~/Pictures/Screenshots` su pavadinimu, pavyzdžiui, `screenshot-2026-08-13_14-22-05-firefox.png`. Nustatykite `OMASNAP_SCREENSHOT_DIR`, kad naudotumėte kitą katalogą — kur dėti sesijos aplinkos kintamuosius, žr. [DUK](46-faq.md). Omasnap sukuria katalogą, kai išsaugo pirmąjį kadrą. Nustatykite `[output] autosave = false` faile `~/.config/omasnap/omasnap.conf`, kad išjungtumėte automatinį išsaugojimą; tuomet kadrai tik nukopijuojami ir 7 sekundes rodomi peržiūroje, kurią galite palikti ekrane jos prisegimo mygtuku arba `Ctrl + P`.

Iš terminalo `omarchy screenshot` atidaro tą pačią perdangą, ir galite pasirinkti jos pradinį režimą: `omarchy capture screenshot region`, `windows`, `fullscreen` arba `scroll`. Antrasis argumentas `copy` arba `save` siunčia kadrą tiesiai į tą paskirties vietą. Kad redaguotumėte prieš išvestį, naudokite `omarchy screenshot --editor=overlay`, jei norite viso ekrano redaktoriaus, arba `omarchy screenshot --editor=window`, jei norite atskiro lango.

### Parinkiklio valdymas klaviatūra

Kol pasirinkimas atidarytas, pelės jums visai nereikia:

| Klavišas | Funkcija |
| --- | -------- |
| `S` | Perjungti slenkančios srities režimą |
| `Super + Arrow keys` | Judėti tarp langų langų režime |
| `Return` | Užfiksuoti pažymėtą langą |
| `Ctrl + A` | Užfiksuoti visą sufokusuotą monitorių |
| `R` | Atkurti paskutinę šioje sesijoje nubrėžtą sritį |
| `Esc` | Uždaryti Omasnap |

Šie susiejimai egzistuoja tik kol Omasnap atidarytas, todėl jie negali susidurti su niekuo jūsų pačių konfigūracijoje.

## Ekrano įrašymas

`Alt + Print Screen` atidaro _Trigger > Capture > Screenrecord_, kuris paklausia, ką norite girdėti garso takelyje: jokio garso, darbalaukio garso, darbalaukio ir mikrofono arba darbalaukio, mikrofono ir internetinės kameros. Tas paskutinis variantas rodomas tik jei iš tikrųjų turite prijungtą kamerą. Pasirinkite vieną ir Omarchy įrašymo parinkiklis leis jums vilkti sritį arba spustelėti langą ar monitorių. Kad praleistumėte meniu ir iškart įrašytumėte be garso, paspauskite `Super + Shift + Ctrl + Alt + C`.

Įrašymas veikia su gpu-screen-recorder, kuris koduoja GPU įrenginyje 60fps greičiu ir, jei reikia, grįžta prie CPU. Viskas, kas didesnė nei 4K, įrašoma 4K raiška, todėl failas atkuriamas visur. GPU, kurių jis nepalaiko, pavyzdžiui, Apple Silicon, atveju Omarchy vietoje to įrašo su wf-recorder. Rezultatas yra MP4 faile `~/Videos`, pavadintas `screenrecording-2026-08-13_14-22-05.mp4`. Nustatykite `OMARCHY_SCREENRECORD_DIR`, kad tai pakeistumėte — bet atkreipkite dėmesį, kad, skirtingai nei ekrano kopijų katalogas, šis turi jau egzistuoti, kitaip įrašymas atsisakys prasidėti.

Kol įrašinėjate, juostoje pasirodo mažas indikatorius. Spustelėkite jį, kad sustabdytumėte. Taip pat galite sustabdyti dar kartą paspaudę `Alt + Print Screen` arba įrašu _Stop Screenrecording_, esančiu _Trigger > Capture > Screenrecord_, kuris pasirodo tik kol kas nors iš tikrųjų įrašinėjama.

Sustabdymas prieš atiduodamas jums failą šiek tiek jį sutvarko: pirmasis kadras nukerpamas, o jei yra garsas, jis normalizuojamas iki -14 LUFS, o PipeWire fiksavimo spragtelėjimas pačioje pradžioje nutildomas. Tada pasirodo pranešimas su miniatiūra iš įrašo. Pasirinkite _Open_, kad atkurtumėte failą Omaview, arba _Cut_, kad apkarpytumėte jį Omacut.

### Internetinės kameros perdanga

Kai įrašinėjate su internetine kamera, kamera pasirodo kaip prisegtas, apkarpytas portretinis langas apatiniame dešiniajame kampe to, ką įrašinėjate. Jei ji guli ant ko nors, ko jums reikia, keiskite jos dydį skrydžio metu:

| Spartusis klavišas | Funkcija |
| ------ | -------- |
| `Super + Alt + [` | Sumažinti internetinės kameros perdangą |
| `Super + Alt + ]` | Padidinti internetinės kameros perdangą |

Yra trys dydžiai — mažas, vidutinis ir didelis — ir spartieji klavišai žingsniuoja tarp jų. Vidutinis yra numatytasis. Jie yra proporcingi įrašui, todėl kamera užima tą pačią kadro dalį, nesvarbu, ar įrašinėjate 1080p monitorių, ar 6K. O jei įrašėte sritį, o ne visą ekraną, perdanga prisitvirtina prie tos srities kampo, o ne monitoriaus, todėl ji lieka kadro viduje.

Taip pat galite iškviesti tai tiesiogiai su `omarchy-capture-webcam-resize small` arba `reset`, kad grįžtumėte prie vidutinio.

## Tekstas, QR kodai ir spalvos

`Super + Ctrl + Print Screen` pasirenka sritį ir atlieka jos OCR į iškarpinę. Tai tinkamai aptarta skyriuje [Teksto išskyrimas ir diktavimas](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ daro tą patį triuką QR kodams. Pasirinkite sritį su kodu joje ir išdekoduota reikšmė patenka į iškarpinę. Jis ieško tik QR kodų — tankus ekrano turinys kitais atvejais turi įprotį būti klaidingai atpažįstamas kaip brūkšninis kodas. Verta žinoti: išdekoduota reikšmė patenka į iškarpinę ir niekur kitur. Ji nespausdinama, jos nėra pranešime ir ji pažymima kaip jautri, todėl ji neužsilieka [iškarpinės istorijoje](08-unified-clipboard-history.md). QR kodai įprastai neša paslaptis — pavyzdžiui, `otpauth://` URI, esantį už 2FA nustatymo kodo — ir jūs nenorite to žurnale. Įklijavimas vis tiek veikia puikiai.

`Super + Print Screen` (arba _Trigger > Capture > Color_) paverčia žymeklį pipete. Spustelėkite bet ką ekrane ir spalva patenka į iškarpinę. Paspauskite spartųjį klavišą dar kartą, kad atsitrauktumėte nieko nepaėmę.

## Perkodavimas prieš bendrinant

4K ekrano įrašas arba neapdorotas HEIC iš jūsų telefono dažnai yra per didelis, kad tiesiog jį išsiųstumėte. `Super + Ctrl + .` (arba _Trigger > Transcode_) tai sutvarko. Jis pasiūlo jums neryškų failų parinkiklį per `~/Pictures` ir `~/Videos`, tada paklausia formato ir dydžio.

Nuotraukos keliauja į jpg arba png aukšta, vidutine arba žema kokybe, kurios riboja plotį atitinkamai iki 3160, 2160 ir 1080 pikselių. Vaizdo įrašai keliauja į mp4 arba animuotą gif 4k, 1080p arba 720p raiška. Konvertuotas failas įrašomas šalia originalo su raiška pavadinime — `demo-1080p.mp4` — o kelias nukopijuojamas į iškarpinę kaip failo URI, todėl galite įklijuoti jį tiesiai į programą, priimančią numestus failus.

Tai veikia ir iš terminalo, jei jau žinote, ko norite: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Taip pat yra `omarchy transcode ascii`, kuris paverčia vaizdą ASCII menu — šis dažniausiai skirtas [prekių ženklams](41-branding.md).

## Siuntimas kitur

Kai jau turite failą, `Super + Ctrl + S` atidaro Share meniu ir siunčia jį į kitą įrenginį jūsų tinkle per LocalSend. Apie tai žr. [Grafinės sąsajos](22-guis.md).
