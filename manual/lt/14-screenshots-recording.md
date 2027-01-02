# Ekrano nuotraukos ir įrašymas

Viskas, ką galite pagriebti iš ekrano, kabo ant `Print Screen` klavišo. Vienas klavišas pats vienas padaro nuotrauką, o modifikatoriai padaro įrašą, paima spalvą arba tekstą srityje. Jei jūsų klaviatūra apskritai neturi `Print Screen` klavišo, `Super + Ctrl + Alt + C` padaro tą pačią ekrano nuotrauką, o `Super + Ctrl + C` atveria visą rinkinį kaip meniu.

| Spartusis klavišas | Funkcija |
| ------ | -------- |
| `Print Screen` | Ekrano nuotrauka |
| `Super + Ctrl + Alt + C` | Ekrano nuotrauka |
| `Alt + Print Screen` | Ekrano įrašymas (arba sustabdyti jau vykstantį) |
| `Super + Shift + Ctrl + Alt + C` | Ekrano įrašymas be garso, praleidžiant meniu (paspauskite dar kartą, kad sustabdytumėte) |
| `Super + Print Screen` | Spalvos parinkiklis |
| `Super + Ctrl + Print Screen` | Išskirti tekstą iš srities |
| `Super + Ctrl + C` | Fiksavimo meniu |
| `Super + Ctrl + .` | Perkonvertuoti nuotrauką arba vaizdo įrašą |

## Ekrano nuotraukos

Paspauskite `Print Screen` (arba `Super + Ctrl + Alt + C`) ir Omasnap, Omarchy ekrano nuotraukų įrankis, užfiksuos sufokusuotą monitorių dar prieš pasirodant jo perdangai, todėl niekas nepaslinks po jumis, kol taikotės. Vilkite laisvos formos sritį, spustelėkite langą, kad jį užfiksuotumėte, arba spustelėkite tuščią vietą, kad užfiksuotumėte visą monitorių. Prieš piešdami paspauskite `S`, kad užfiksuotumėte slenkančią sritį. Persigalvojote? Paspauskite tą patį klavišą dar kartą, kad uždarytumėte Omasnap.

Kai pasirenkate sritį, Omasnap išsaugo užfiksuotą vaizdą, nukopijuoja jį į iškarpinę ir parodo pranešimą su jo miniatiūra, kaip tai daro išsaugotas ekrano įrašas. Pasirinkite Open, kad peržiūrėtumėte išsaugotą nuotrauką savo vaizdų peržiūros programoje, arba Edit, kad ją anotuotumėte.

Anotacijų redaktorius gali piešti rodykles, linijas, figūras, paryškinimus, sunumeruotus žymeklius, tekstą ir saugius užtušavimus. Jis taip pat gali apkarpyti arba iškirpti dalį vaizdo, išskirti jo tekstą ir pridėti foną. Redaktoriuje paspauskite `Return`, kad nukopijuotumėte ir išsaugotumėte baigtą PNG, `Ctrl + C`, kad nukopijuotumėte neišsaugodami, arba `Ctrl + S`, kad išsaugotumėte nenukopijuodami.

Išsaugotos ekrano nuotraukos pagal numatytuosius nustatymus patenka į `~/Pictures/Screenshots`, su pavadinimu, pavyzdžiui, `screenshot-2026-08-13_14-22-05-firefox.png`. Nustatykite `OMASNAP_SCREENSHOT_DIR` aplinkos kintamąjį, kad naudotumėte kitą katalogą. Žr. [DUK](51-faq.md), kur dėti aplinkos kintamuosius. Omasnap sukuria katalogą, kai išsaugo pirmą nuotrauką. Nustatykite `[output] autosave = false` faile `~/.config/omasnap/omasnap.conf`, kad išjungtumėte automatinį išsaugojimą; tada užfiksuoti vaizdai tik nukopijuojami ir 7 sekundes rodomi peržiūroje, kurią galite palikti ekrane jos prisegimo mygtuku arba `Ctrl + P`.

Iš terminalo `omarchy screenshot` atveria tą pačią perdangą, ir galite pasirinkti jos pradinį režimą: `omarchy capture screenshot region`, `windows`, `fullscreen` arba `scroll`. Antras argumentas `copy` arba `save` nusiunčia nuotrauką tiesiai į tą paskirtį. Kad redaguotumėte prieš išvestį, naudokite `omarchy screenshot --editor=overlay` viso ekrano redaktoriui arba `omarchy screenshot --editor=window` atskiram langui.

### Parinkiklio valdymas klaviatūra

Kol pasirinkimas atvertas, jums apskritai nereikia naudoti pelės:

| Klavišas | Funkcija |
| --- | -------- |
| `S` | Perjungti slenkančios srities režimą |
| `Super + Arrow keys` | Judėti tarp langų langų režime |
| `Return` | Užfiksuoti paryškintą langą |
| `Ctrl + A` | Užfiksuoti visą sufokusuotą monitorių |
| `R` | Atkurti paskutinę šioje sesijoje nubrėžtą sritį |
| `Esc` | Uždaryti Omasnap |

Šie susiejimai egzistuoja tik kol Omasnap atvertas, todėl jie negali susidurti su niekuo jūsų pačių konfigūracijoje.

## Ekrano įrašymas

`Alt + Print Screen` atveria _Trigger > Capture > Screenrecord_, kuris paklausia, ko norite garso takelyje: be garso, darbalaukio garso, darbalaukio ir mikrofono arba darbalaukio, mikrofono ir internetinės kameros. Tas paskutinis variantas pasirodo tik jei iš tikrųjų turite prijungtą kamerą. Pasirinkite vieną ir Omarchy įrašymo parinkiklis leis jums vilkti sritį arba spustelėti langą ar monitorių. Kad praleistumėte meniu ir iš karto įrašytumėte be garso, paspauskite `Super + Shift + Ctrl + Alt + C`.

Rezultatas yra MP4 faile `~/Videos`, pavadintame `screenrecording-2026-08-13_14-22-05.mp4`. Nustatykite `OMARCHY_SCREENRECORD_DIR`, kad tai pakeistumėte, bet atkreipkite dėmesį, kad, skirtingai nei ekrano nuotraukų katalogas, šis turi jau egzistuoti, kitaip įrašymas atsisakys prasidėti.

Įrašymas veikia su gpu-screen-recorder, kuris koduoja GPU 60fps greičiu ir, jei reikia, pereina prie CPU. Bet kas didesnio nei 4K įrašoma 4K raiška, todėl failas grojamas visur. GPU, kurių jis nepalaiko, pavyzdžiui, Apple Silicon, Omarchy vietoj to įrašo su wf-recorder.

Kol įrašote, viršutinėje juostoje pasirodo mažas indikatorius. Spustelėkite jį, kad sustabdytumėte. Taip pat galite sustabdyti dar kartą paspaudę `Alt + Print Screen` arba įrašu _Stop Screenrecording_ skiltyje _Trigger > Capture > Screenrecord_, kuris pasirodo tik kol kas nors iš tikrųjų įrašoma.

Sustabdymas prieš atiduodamas jums failą šiek tiek jį sutvarko: pirmas kadras apkarpomas, o jei yra garsas, jo garsumas suvienodinamas (iki -14 LUFS) ir spragtelėjimas pačioje pradžioje nutildomas. Tada pasirodo pranešimas su miniatiūra iš įrašo. Pasirinkite _Open_, kad paleistumėte failą Omaview programoje, arba _Cut_, kad apkarpytumėte jį Omacut programoje.

### Matomi spartieji klavišai

Kuriate ekrano įrašą su paaiškinimais? Įjunkite _Trigger > Toggle > Visible Hotkeys On_ (arba paleiskite `omarchy toggle visible-hotkeys`) ir kiekvienas jūsų paspaustas spartusis klavišas pasirodys ekrane kaip klavišų eilutė. Rodomos tik kombinacijos su `Super`, `Ctrl` arba `Alt`, niekada tai, ką renkate, todėl slaptažodis nepateks į įrašą. _Visible Hotkeys Off_ toje pačioje vietoje jį vėl išjungia.

### Internetinės kameros perdanga

Kai įrašote su internetine kamera, kamera pasirodo kaip prisegtas, apkarpytas portretinis langas apatiniame dešiniajame to, ką įrašote, kampe. Jei ji uždengia tai, ko jums reikia, keiskite jos dydį eigoje:

| Spartusis klavišas | Funkcija |
| ------ | -------- |
| `Super + Alt + [` | Sumažinti internetinės kameros perdangą |
| `Super + Alt + ]` | Padidinti internetinės kameros perdangą |

Yra trys dydžiai (mažas, vidutinis ir didelis) ir spartieji klavišai žingsniuoja tarp jų. Vidutinis yra numatytasis. Jie proporcingi įrašui, todėl kamera užima tą pačią kadro dalį, nesvarbu, ar įrašote 1080p monitorių, ar 6K monitorių. O jei įrašėte sritį, o ne visą ekraną, perdanga prisitvirtina prie tos srities kampo, o ne prie monitoriaus kampo, todėl ji lieka kadre.

Taip pat galite ją iškviesti tiesiogiai su `omarchy capture webcam resize small` arba `reset`, kad grįžtumėte prie vidutinio.

## Ekrano bendrinimas skambučio metu

Kai paspaudžiate bendrinimo mygtuką vaizdo skambutyje, nesvarbu, ar tai Google Meet, Zoom, Teams ar Slack naršyklėje ar kaip žiniatinklio programa, Omarchy atveria savo parinkiklį ir paklausia, ką turėtų matyti kita pusė. Jis laikosi jūsų temos ir rodo kiekvieno pasirinkimo peržiūrą.

1. Pradėkite bendrinti iš skambučio, taip pat, kaip darytumėte bet kurioje kitoje sistemoje.
2. Pasirinkite, ką bendrinti: vieną iš savo ekranų (tai skirtukas, kuriame atsidaro parinkiklis), vieną langą arba sritį, kurią ištempėte.
3. Spustelėkite peržiūrą. Pakanka vieno spustelėjimo.

Nustokite bendrinti iš paties skambučio.

Tas pats parinkiklis pasirodo bet kuriai kitai programai, kuri prašo užfiksuoti jūsų ekraną.

## Tekstas, QR kodai ir spalvos

`Super + Ctrl + Print Screen` pasirenka sritį ir padeda joje esantį tekstą į iškarpinę. Tai aptarta skyriuje [teksto išskyrimas](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ daro tą patį triuką su QR kodais. Pasirinkite sritį su kodu joje ir išdekoduota reikšmė pateks į iškarpinę. Jis ieško tik QR kodų, o ne kitų brūkšninių kodų.

Išdekoduota reikšmė patenka į iškarpinę ir niekur kitur. Ji nespausdinama, jos nėra pranešime ir ji nelieka [iškarpinės istorijoje](11-unified-clipboard-history.md#clipboard-history). QR kodai įprastai neša paslaptis, pavyzdžiui, dviejų veiksnių autentifikavimo nustatymo kodą, ir jūs nenorite, kad tai patektų į žurnalą. Įklijavimas vis tiek veikia puikiai.

`Super + Print Screen` (arba _Trigger > Capture > Color_) paverčia žymeklį pipete. Spustelėkite bet ką ekrane ir spalva pateks į iškarpinę. Paspauskite spartųjį klavišą dar kartą, kad išeitumėte nepasirinkę.

## Perkonvertavimas prieš bendrinant

4K ekrano įrašas arba neapdorotas HEIC iš jūsų telefono dažnai yra per didelis, kad jį tiesiog išsiųstumėte. `Super + Ctrl + .` (arba _Trigger > Transcode_) tai išsprendžia. Jis pasiūlo jums neryškios paieškos failų parinkiklį per `~/Pictures` ir `~/Videos`, tada paklausia formato ir dydžio.

Nuotraukos konvertuojamos į jpg arba png aukšta, vidutine arba žema kokybe, kuri riboja plotį iki 3160, 2160 ir 1080 pikselių. Vaizdo įrašai konvertuojami į mp4 arba animuotą gif 4k, 1080p arba 720p raiška. Konvertuotas failas įrašomas šalia originalo su raiška pavadinime (`demo-1080p.mp4`), o kelias nukopijuojamas į iškarpinę kaip failo URI, todėl galite jį įklijuoti tiesiai į programą, priimančią numestus failus.

Tai veikia ir iš terminalo, jei jau žinote, ko norite: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Taip pat yra `omarchy transcode ascii`, kuris paverčia vaizdą ASCII menu. Tas daugiausia skirtas [prekės ženklo kūrimui](42-branding.md).

### Didinimas ir transkribavimas

Dar dvi komandos naudoja [vietinius modelius](32-ai.md#local-models), todėl niekas nepalieka jūsų įrenginio:

- `omarchy media upscale photo.png --5k` padidina nuotrauką ir išsaugo ją šalia originalo. Pirmiausia nustatykite modelį su `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` išspausdina, kas sakoma įraše ar vaizdo įraše, o `omarchy media transcribe talk.mp4 -o talk.srt` sukuria subtitrus. Pirmiausia nustatykite modelį su `omarchy models use best voice`.

## Siuntimas kažkur

Kai turite failą, `Super + Ctrl + S` atveria Share meniu ir nusiunčia jį į kitą jūsų tinklo įrenginį per LocalSend. Žr. [LocalSend](20-guis.md#localsend) apie tai.
