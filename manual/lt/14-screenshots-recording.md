# Ekrano nuotraukos ir įrašymas

Viskas, ką galite pagriebti iš ekrano, kabo ant `Print Screen` klavišo. Vienas klavišas pats vienas padaro nuotrauką, o modifikatoriai padaro įrašą, paima spalvą arba tekstą srities viduje. Jei jūsų klaviatūra apskritai neturi `Print Screen` klavišo, `Super + Ctrl + Alt + C` padaro tą pačią ekrano nuotrauką, o `Super + Ctrl + C` atveria visą rinkinį kaip meniu.

| Spartusis klavišas | Funkcija |
| ------ | -------- |
| `Print Screen` | Ekrano nuotrauka |
| `Super + Ctrl + Alt + C` | Ekrano nuotrauka |
| `Alt + Print Screen` | Ekrano įrašymas (arba sustabdyti vykstantį) |
| `Super + Shift + Ctrl + Alt + C` | Ekrano įrašymas be garso, praleidžiant meniu (paspauskite dar kartą, kad sustabdytumėte) |
| `Super + Print Screen` | Spalvų parinkiklis |
| `Super + Ctrl + Print Screen` | Išskirti tekstą iš srities |
| `Super + Ctrl + C` | Fiksavimo meniu |
| `Super + Ctrl + .` | Perkonvertuoti paveikslėlį arba vaizdo įrašą |

## Ekrano nuotraukos

Paspauskite `Print Screen` (arba `Super + Ctrl + Alt + C`) ir Omasnap, Omarchy ekrano nuotraukų įrankis, užfiksuoja sufokusuotą monitorių dar prieš pasirodant jo perdangai, todėl kol taikotės, niekas po jumis nepasislenka. Vilkite laisvos formos sritį, spustelėkite langą, kad jį užfiksuotumėte, arba spustelėkite tuščią vietą, kad užfiksuotumėte visą monitorių. Prieš braižydami paspauskite `S`, kad užfiksuotumėte slenkančią sritį. Persigalvojote? Paspauskite tą patį klavišą dar kartą, kad uždarytumėte Omasnap.

Kai pasirenkate sritį, Omasnap išsaugo fiksavimą, nukopijuoja jį į iškarpinę ir parodo pranešimą su jo miniatiūra, kaip tai daro išsaugotas ekrano įrašas. Pasirinkite Open, kad peržiūrėtumėte išsaugotą nuotrauką savo paveikslėlių peržiūros programoje, arba Edit, kad ją anotuotumėte.

Anotacijų redaktorius gali piešti rodykles, linijas, figūras, paryškinimus, sunumeruotus žymeklius, tekstą ir saugias redakcijas. Jis taip pat gali apkirpti arba iškirpti dalį paveikslėlio, išskirti jo tekstą ir pridėti foną. Redaktoriuje paspauskite `Return`, kad nukopijuotumėte ir išsaugotumėte baigtą PNG, `Ctrl + C`, kad nukopijuotumėte neišsaugodami, arba `Ctrl + S`, kad išsaugotumėte nekopijuodami.

Išsaugotos ekrano nuotraukos pagal numatytuosius nustatymus patenka į `~/Pictures/Screenshots`, pavadintos, pavyzdžiui, `screenshot-2026-08-13_14-22-05-firefox.png`. Nustatykite aplinkos kintamąjį `OMASNAP_SCREENSHOT_DIR`, kad naudotumėte kitą katalogą. Kur dėti aplinkos kintamuosius, žr. [DUK](51-faq.md). Omasnap sukuria katalogą, kai išsaugo pirmąją nuotrauką. Nustatykite `[output] autosave = false` faile `~/.config/omasnap/omasnap.conf`, kad išjungtumėte automatinį išsaugojimą; tada fiksavimai tik nukopijuojami ir 7 sekundes rodomi peržiūroje, kurią galite palikti ekrane jos prisegimo mygtuku arba `Ctrl + P`.

Iš terminalo `omarchy screenshot` atveria tą pačią perdangą, ir galite pasirinkti jos pradinį režimą: `omarchy capture screenshot region`, `windows`, `fullscreen` arba `scroll`. Antrasis argumentas `copy` arba `save` nusiunčia nuotrauką tiesiai į tą paskirties vietą. Kad prieš išvestį redaguotumėte, naudokite `omarchy screenshot --editor=overlay` viso ekrano redaktoriui arba `omarchy screenshot --editor=window` atskiram langui.

### Parinkiklio valdymas klaviatūra

Kol pasirinkimas atvertas, pelės jums visai nereikia:

| Klavišas | Funkcija |
| --- | -------- |
| `S` | Perjungti slenkančios srities režimą |
| `Super + Arrow keys` | Judėti tarp langų langų režime |
| `Return` | Užfiksuoti paryškintą langą |
| `Ctrl + A` | Užfiksuoti visą sufokusuotą monitorių |
| `R` | Atkurti paskutinę šioje sesijoje nubraižytą sritį |
| `Esc` | Uždaryti Omasnap |

Šie susiejimai egzistuoja tik kol Omasnap atvertas, todėl jie negali susidurti su niekuo jūsų pačių konfigūracijoje.

## Ekrano įrašymas

`Alt + Print Screen` atveria _Trigger > Capture > Screenrecord_, kuris paklausia, ko norite garso takelyje: jokio garso, darbalaukio garso, darbalaukio ir mikrofono arba darbalaukio, mikrofono ir interneto kameros. Tas paskutinis variantas pasirodo tik jei iš tikrųjų turite prijungtą kamerą. Pasirinkite vieną ir Omarchy įrašymo parinkiklis leis jums vilkti sritį arba spustelėti langą ar monitorių. Kad praleistumėte meniu ir iš karto įrašytumėte be garso, paspauskite `Super + Shift + Ctrl + Alt + C`.

Rezultatas yra MP4 faile `~/Videos`, pavadintame `screenrecording-2026-08-13_14-22-05.mp4`. Nustatykite `OMARCHY_SCREENRECORD_DIR`, kad tai pakeistumėte, bet atkreipkite dėmesį, kad, kitaip nei ekrano nuotraukų katalogas, šis turi jau egzistuoti, kitaip įrašymas atsisakys prasidėti.

Įrašymas veikia per gpu-screen-recorder, kuris koduoja GPU 60fps greičiu ir, jei reikia, grįžta prie CPU. Viskas, kas didesnis už 4K, įrašoma 4K raiška, todėl failas leidžiasi visur. GPU, kurių jis nepalaiko, pavyzdžiui, Apple Silicon, Omarchy vietoje to įrašo su wf-recorder.

Kol įrašinėjate, viršutinėje juostoje pasirodo mažas indikatorius. Spustelėkite jį, kad sustabdytumėte. Taip pat galite sustabdyti dar kartą paspaudę `Alt + Print Screen` arba įrašu _Stop Screenrecording_ skiltyje _Trigger > Capture > Screenrecord_, kuris pasirodo tik kol kas nors iš tikrųjų įrašinėjama.

Sustabdymas prieš atiduodamas jums failą šiek tiek sutvarko: pirmasis kadras apkarpomas, o jei yra garsas, jo garsumas suvienodinamas (iki -14 LUFS) ir spragtelėjimas pačioje pradžioje nutildomas. Tada pasirodo pranešimas su miniatiūra iš įrašo. Pasirinkite _Open_, kad paleistumėte failą Omaview, arba _Cut_, kad apkarpytumėte jį Omacut.

### Interneto kameros perdanga

Kai įrašinėjate su interneto kamera, kamera pasirodo kaip prisegtas, apkirptas portretinis langas apatiniame dešiniajame to, ką įrašinėjate, kampe. Jei ji guli ant ko nors, ko jums reikia, keiskite jos dydį skrydžio metu:

| Spartusis klavišas | Funkcija |
| ------ | -------- |
| `Super + Alt + [` | Sumažinti interneto kameros perdangą |
| `Super + Alt + ]` | Padidinti interneto kameros perdangą |

Yra trys dydžiai (mažas, vidutinis ir didelis), o spartieji klavišai žingsniuoja tarp jų. Vidutinis yra numatytasis. Jie yra proporcingi įrašui, todėl kamera užima tą pačią kadro dalį, nesvarbu, ar įrašinėjate 1080p monitorių, ar 6K. O jei įrašėte sritį, o ne visą ekraną, perdanga prisitvirtina prie tos srities kampo, o ne prie monitoriaus, todėl lieka kadro viduje.

Taip pat galite iškviesti tai tiesiogiai su `omarchy capture webcam resize small` arba `reset`, kad grįžtumėte prie vidutinio.

## Ekrano bendrinimas skambučio metu

Kai paspaudžiate bendrinimo mygtuką vaizdo skambutyje, nesvarbu, ar tai Google Meet, Zoom, Teams ar Slack naršyklėje ar kaip žiniatinklio programoje, Omarchy atveria savo parinkiklį ir paklausia, ką turėtų matyti kita pusė. Jis seka jūsų temą ir rodo kiekvieno pasirinkimo peržiūrą.

1. Pradėkite bendrinti iš skambučio, taip pat, kaip tai darytumėte bet kurioje kitoje sistemoje.
2. Pasirinkite, ką bendrinti: vieną iš savo ekranų (tai skirtukas, kuriame parinkiklis atsidaro), vieną langą arba sritį, kurią išvelkate.
3. Spustelėkite peržiūrą. Pakanka vieno spustelėjimo.

Bendrinimą sustabdykite iš paties skambučio.

Tas pats parinkiklis pasirodo bet kuriai kitai programai, kuri prašo užfiksuoti jūsų ekraną.

## Tekstas, QR kodai ir spalvos

`Super + Ctrl + Print Screen` pasirenka sritį ir įdeda joje esantį tekstą į iškarpinę. Tai aprašyta skyriuje [teksto išskyrimas](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ atlieka tą patį triuką QR kodams. Pasirinkite sritį su kodu joje, ir iškoduota reikšmė nukeliauja į iškarpinę. Jis ieško tik QR kodų, o ne kitų brūkšninių kodų.

Iškoduota reikšmė nukeliauja į iškarpinę ir niekur kitur. Ji nespausdinama, jos nėra pranešime ir ji neužsibūna [iškarpinės istorijoje](11-unified-clipboard-history.md#clipboard-history). QR kodai įprastai neša paslaptis, pavyzdžiui, dviejų veiksnių autentifikavimo sąrankos kodą, ir jūs nenorite to žurnale. Įklijavimas vis tiek veikia puikiai.

`Super + Print Screen` (arba _Trigger > Capture > Color_) paverčia žymeklį lašų rinkikliu. Spustelėkite bet ką ekrane ir spalva atsiduria iškarpinėje. Paspauskite spartųjį klavišą dar kartą, kad išeitumėte nieko nepasirinkę.

## Perkonvertavimas prieš bendrinant

4K ekrano įrašas arba neapdorotas HEIC iš jūsų telefono dažnai yra per didelis, kad tiesiog nusiųstumėte. `Super + Ctrl + .` (arba _Trigger > Transcode_) tai sutvarko. Jis pasiūlo jums neryškų failų parinkiklį virš `~/Pictures` ir `~/Videos`, tada paklausia formato ir dydžio.

Paveikslėliai virsta jpg arba png aukšta, vidutine arba žema kokybe, kurios riboja plotį iki 3160, 2160 ir 1080 pikselių. Vaizdo įrašai virsta mp4 arba animuotu gif 4k, 1080p arba 720p raiška. Perkonvertuotas failas įrašomas šalia originalo su raiška pavadinime (`demo-1080p.mp4`), o kelias nukopijuojamas į iškarpinę kaip failo URI, todėl galite jį įklijuoti tiesiai į programą, kuri priima failų numetimus.

Tai veikia ir iš terminalo, jei jau žinote, ko norite: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Taip pat yra `omarchy transcode ascii`, kuris paverčia paveikslėlį ASCII menu. Tas daugiausia skirtas [prekės ženklui](42-branding.md).

## Siuntimas kitur

Kai jau turite failą, `Super + Ctrl + S` atveria Share meniu ir nusiunčia jį į kitą įrenginį jūsų tinkle per LocalSend. Apie tai žr. [LocalSend](20-guis.md#localsend).
