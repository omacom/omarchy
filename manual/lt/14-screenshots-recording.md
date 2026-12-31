# Ekrano kopijos ir įrašymas

Viskas, ką galite paimti iš ekrano, susieta su `Print Screen` klavišu. Vienas klavišas pats vienas padaro nuotrauką, o modifikatoriai įrašo, paima spalvą arba tekstą regiono viduje. Jei jūsų klaviatūra išvis neturi `Print Screen` klavišo, `Super + Ctrl + Alt + C` padaro tą pačią ekrano kopiją, o `Super + Ctrl + C` atveria visą rinkinį kaip meniu.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Ekrano kopija |
| `Super + Ctrl + Alt + C` | Ekrano kopija |
| `Alt + Print Screen` | Ekrano įrašymas (arba šiuo metu vykstančio įrašymo sustabdymas) |
| `Super + Shift + Ctrl + Alt + C` | Ekrano įrašymas be garso, praleidžiant meniu (paspauskite dar kartą, kad sustabdytumėte) |
| `Super + Print Screen` | Spalvų parinkiklis |
| `Super + Ctrl + Print Screen` | Teksto išskyrimas iš regiono |
| `Super + Ctrl + C` | Fiksavimo meniu |
| `Super + Ctrl + .` | Nuotraukos arba vaizdo įrašo perkodavimas |

## Ekrano kopijos

Paspauskite `Print Screen` (arba `Super + Ctrl + Alt + C`) ir Omasnap, Omarchy ekrano kopijų įrankis, užfiksuos sufokusuotą monitorių dar prieš pasirodant jo perdangai, todėl niekas nepasislinks, kol taikotės. Vilkite laisvos formos regioną, spustelėkite langą, kad jį užfiksuotumėte, arba spustelėkite tuščią vietą, kad užfiksuotumėte visą monitorių. Prieš braižydami paspauskite `S`, kad užfiksuotumėte slenkantį regioną. Apsigalvojote? Paspauskite tą patį klavišą dar kartą, kad uždarytumėte Omasnap.

Pasirinkus sritį, Omasnap išsaugo užfiksuotą vaizdą, nukopijuoja jį į iškarpinę ir parodo pranešimą su jo miniatiūra, kaip tai daro išsaugotas ekrano įrašas. Pasirinkite Open, kad peržiūrėtumėte išsaugotą kopiją savo vaizdų peržiūros programoje, arba Edit, kad ją anotuotumėte.

Anotacijų redaktorius gali braižyti rodykles, linijas, figūras, paryškinimus, sunumeruotus žymeklius, tekstą ir saugius redagavimus. Jis taip pat gali apkarpyti arba iškirpti dalį vaizdo, išskirti jo tekstą ir pridėti foną. Redaktoriuje paspauskite `Return`, kad nukopijuotumėte ir išsaugotumėte baigtą PNG, `Ctrl + C`, kad nukopijuotumėte jo neišsaugodami, arba `Ctrl + S`, kad išsaugotumėte jo nekopijuodami.

Išsaugotos ekrano kopijos pagal numatytuosius nustatymus patenka į `~/Pictures/Screenshots` katalogą su pavadinimu, pavyzdžiui, `screenshot-2026-08-13_14-22-05-firefox.png`. Nustatykite `OMASNAP_SCREENSHOT_DIR` aplinkos kintamąjį, kad naudotumėte kitą katalogą. Žr. [DUK](51-faq.md), kur reikia dėti aplinkos kintamuosius. Omasnap sukuria katalogą, kai išsaugo pirmąją kopiją. Nustatykite `[output] autosave = false` faile `~/.config/omasnap/omasnap.conf`, kad išjungtumėte automatinį išsaugojimą; tada užfiksuoti vaizdai tik nukopijuojami ir 7 sekundes rodomi peržiūroje, kurią galite palikti ekrane jos prisegimo mygtuku arba `Ctrl + P`.

Iš terminalo `omarchy screenshot` atveria tą pačią perdangą, o jūs galite pasirinkti jos pradinį režimą: `omarchy capture screenshot region`, `windows`, `fullscreen` arba `scroll`. Antrasis argumentas `copy` arba `save` siunčia kopiją tiesiai į tą paskirties vietą. Kad redaguotumėte prieš išvesdami, naudokite `omarchy screenshot --editor=overlay` viso ekrano redaktoriui arba `omarchy screenshot --editor=window` atskiram langui.

### Pasirinkimo valdymas klaviatūra

Kol pasirinkimas atvertas, pelės jums išvis nereikia:

| Key | Function |
| --- | -------- |
| `S` | Įjungti arba išjungti slenkančio regiono režimą |
| `Super + Arrow keys` | Judėti tarp langų langų režime |
| `Return` | Užfiksuoti paryškintą langą |
| `Ctrl + A` | Užfiksuoti visą sufokusuotą monitorių |
| `R` | Atkurti paskutinį šioje sesijoje nubraižytą regioną |
| `Esc` | Uždaryti Omasnap |

Šie susiejimai egzistuoja tik kol Omasnap atvertas, todėl jie negali susidurti su niekuo jūsų pačių konfigūracijoje.

## Ekrano įrašymas

`Alt + Print Screen` atveria _Trigger > Capture > Screenrecord_, kuris paklausia, ko norite garso takelyje: jokio garso, darbalaukio garso, darbalaukio ir mikrofono arba darbalaukio, mikrofono ir internetinės kameros. Paskutinis variantas pasirodo tik tada, jei iš tikrųjų turite prijungtą kamerą. Pasirinkite vieną ir Omarchy įrašymo parinkiklis leis jums vilkti regioną arba spustelėti langą ar monitorių. Kad praleistumėte meniu ir iškart įrašytumėte be garso, paspauskite `Super + Shift + Ctrl + Alt + C`.

Rezultatas yra MP4 failas kataloge `~/Videos`, pavadintas `screenrecording-2026-08-13_14-22-05.mp4`. Nustatykite `OMARCHY_SCREENRECORD_DIR`, kad tai pakeistumėte, bet atkreipkite dėmesį, kad, skirtingai nei ekrano kopijų katalogas, šis turi jau egzistuoti, kitaip įrašymas atsisakys prasidėti.

Įrašymas veikia su gpu-screen-recorder, kuris koduoja GPU įrenginyje 60fps greičiu ir, jei reikia, pereina prie CPU. Viskas, kas didesnė nei 4K, įrašoma 4K raiška, todėl failas atkuriamas visur. GPU įrenginiuose, kurių jis nepalaiko, pavyzdžiui, Apple Silicon, Omarchy vietoj jo įrašo su wf-recorder.

Kol įrašinėjate, viršutinėje juostoje pasirodo mažas indikatorius. Spustelėkite jį, kad sustabdytumėte. Taip pat galite sustabdyti dar kartą paspausdami `Alt + Print Screen` arba įrašu _Stop Screenrecording_, esančiu _Trigger > Capture > Screenrecord_, kuris pasirodo tik tol, kol kas nors iš tikrųjų įrašinėjama.

Sustabdymas prieš atiduodamas jums failą šiek tiek jį sutvarko: pirmasis kadras apkarpomas, o jei yra garsas, jo garsumas suvienodinamas (iki -14 LUFS) ir pokštelėjimas pačioje pradžioje nutildomas. Tada pasirodo pranešimas su miniatiūra iš įrašo. Pasirinkite _Open_, kad atkurtumėte failą programoje Omaview, arba _Cut_, kad apkarpytumėte jį programoje Omacut.

### Matomi spartieji klavišai

Kuriate ekrano įrašą su paaiškinimais? Įjunkite _Trigger > Toggle > Visible Hotkeys On_ (arba paleiskite `omarchy toggle visible-hotkeys`) ir kiekvienas jūsų paspaustas spartusis klavišas ekrane pasirodys kaip klavišų eilutė. Rodomi tik deriniai su `Super`, `Ctrl` arba `Alt`, niekada tai, ką renkate, todėl slaptažodis neatsidurs įraše. _Visible Hotkeys Off_ toje pačioje vietoje tai vėl išjungia.

### Internetinės kameros perdanga

Kai įrašinėjate su internetine kamera, kamera pasirodo kaip prisegtas, apkarpytas portretinis langas apatiniame dešiniajame kampe to, ką įrašinėjate. Jei ji užstoja tai, ko jums reikia, keiskite jos dydį konkrečioje situacijoje:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Sumažinti internetinės kameros perdangą |
| `Super + Alt + ]` | Padidinti internetinės kameros perdangą |

Yra trys dydžiai (mažas, vidutinis ir didelis), o spartieji klavišai žingsniuoja tarp jų. Vidutinis yra numatytasis. Jie proporcingi įrašui, todėl kamera užima tą pačią kadro dalį, nesvarbu, ar įrašinėjate 1080p monitorių, ar 6K. O jei įrašėte regioną, o ne visą ekraną, perdanga tvirtinasi prie to regiono kampo, o ne prie monitoriaus, todėl ji lieka kadre.

Taip pat galite iškviesti tai tiesiogiai su `omarchy capture webcam resize small` arba `reset`, kad grįžtumėte prie vidutinio.

## Ekrano bendrinimas skambučio metu

Kai vaizdo skambutyje paspaudžiate bendrinimo mygtuką, nesvarbu, ar tai Google Meet, Zoom, Teams, ar Slack naršyklėje ar kaip žiniatinklio programoje, Omarchy atveria savo parinkiklį ir paklausia, ką turėtų matyti kita pusė. Jis atitinka jūsų temą ir rodo kiekvieno pasirinkimo peržiūrą.

1. Pradėkite bendrinti iš skambučio taip pat, kaip tai darytumėte bet kurioje kitoje sistemoje.
2. Pasirinkite, ką bendrinti: vieną iš savo ekranų (tai skirtukas, kuriame atsidaro parinkiklis), vieną langą arba regioną, kurį ištempiate.
3. Spustelėkite peržiūrą. Pakanka vieno spustelėjimo.

Nutraukite bendrinimą iš paties skambučio.

Tas pats parinkiklis pasirodo bet kuriai kitai programai, kuri prašo užfiksuoti jūsų ekraną.

## Tekstas, QR kodai ir spalvos

`Super + Ctrl + Print Screen` pasirenka regioną ir įdeda jame esantį tekstą į iškarpinę. Tai aprašyta skyriuje [teksto išskyrimas](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ atlieka tą patį triuką su QR kodais. Pasirinkite regioną su kodu jame ir iškoduota vertė pateks į iškarpinę. Jis ieško tik QR kodų, o ne kitų brūkšninių kodų.

Iškoduota vertė patenka į iškarpinę ir niekur kitur. Ji nespausdinama, jos nėra pranešime ir ji neužsilieka [iškarpinės istorijoje](11-unified-clipboard-history.md#clipboard-history). QR kodai įprastai neša paslaptis, pavyzdžiui, dviejų veiksnių autentifikavimo nustatymo kodą, ir jūs nenorite, kad tai atsidurtų žurnale. Įklijavimas vis tiek veikia puikiai.

`Super + Print Screen` (arba _Trigger > Capture > Color_) paverčia žymeklį lašų paėmimo įrankiu. Spustelėkite bet ką ekrane ir spalva pateks į iškarpinę. Paspauskite spartųjį klavišą dar kartą, kad pasitrauktumėte nieko nepaėmę.

## Perkodavimas prieš bendrinant

4K ekrano įrašas arba neapdorotas HEIC iš jūsų telefono dažnai yra per didelis, kad jį tiesiog išsiųstumėte. `Super + Ctrl + .` (arba _Trigger > Transcode_) tai sutvarko. Jis pasiūlo neryškų failų parinkiklį kataloguose `~/Pictures` ir `~/Videos`, tada paklausia formato ir dydžio.

Nuotraukos paverčiamos jpg arba png aukšta, vidutine arba žema kokybe, kuri riboja plotį atitinkamai iki 3160, 2160 ir 1080 pikselių. Vaizdo įrašai paverčiami mp4 arba animuotu gif 4k, 1080p arba 720p formatu. Konvertuotas failas įrašomas šalia originalo su raiška pavadinime (`demo-1080p.mp4`), o kelias nukopijuojamas į iškarpinę kaip failo URI, todėl galite jį įklijuoti tiesiai į programą, priimančią numetamus failus.

Tai veikia ir iš terminalo, jei jau žinote, ko norite: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Taip pat yra `omarchy transcode ascii`, kuris paverčia vaizdą ASCII menu. Šis dažniausiai skirtas [prekės ženklo kūrimui](42-branding.md).

## Siuntimas kitur

Kai jau turite failą, `Super + Ctrl + S` atveria Share meniu ir per LocalSend nusiunčia jį kitam įrenginiui jūsų tinkle. Apie tai žr. [LocalSend](20-guis.md#localsend).
