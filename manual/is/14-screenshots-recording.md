# Skjámyndir og upptaka

Allt sem þú getur gripið af skjánum hangir á lyklinum `Print Screen`. Einn lykill einn og sér tekur mynd, og breytilyklarnir taka upptöku, lit eða textann innan svæðis. Ef lyklaborðið þitt er alls ekki með lykilinn `Print Screen` tekur `Super + Ctrl + Alt + C` sömu skjámyndina, og `Super + Ctrl + C` opnar allt settið sem valmynd.

| Flýtilykill | Virkni |
| ------ | -------- |
| `Print Screen` | Skjámynd |
| `Super + Ctrl + Alt + C` | Skjámynd |
| `Alt + Print Screen` | Skjáupptaka (eða stöðva þá sem er í gangi) |
| `Super + Shift + Ctrl + Alt + C` | Skjáupptaka án hljóðs, án valmyndar (ýttu aftur til að stöðva) |
| `Super + Print Screen` | Litaveljari |
| `Super + Ctrl + Print Screen` | Draga texta út úr svæði |
| `Super + Ctrl + C` | Valmynd fyrir töku |
| `Super + Ctrl + .` | Umkóða mynd eða myndband |

## Skjámyndir

Ýttu á `Print Screen` (eða `Super + Ctrl + Alt + C`) og Omasnap, skjámyndatólið í Omarchy, tekur mynd af skjánum sem er í fókus áður en yfirlagið birtist, svo ekkert færist til undir þér á meðan þú miðar. Dragðu frjálst svæði, smelltu á glugga til að taka mynd af honum, eða smelltu á opið pláss til að taka mynd af öllum skjánum. Ýttu á `S` áður en þú teiknar til að taka mynd af svæði sem skrunar. Skiptirðu um skoðun? Ýttu aftur á sama lykil til að loka Omasnap.

Eftir að þú velur svæði vistar Omasnap myndina, afritar hana á klippiborðið og sýnir tilkynningu með smámynd hennar, eins og vistuð skjáupptaka gerir. Veldu Open til að skoða vistuðu myndina í myndaskoðaranum þínum, eða Edit til að setja athugasemdir á hana.

Ritillinn fyrir athugasemdir getur teiknað örvar, línur, form, áherslur, númeruð merki, texta og öruggar felur. Hann getur líka skorið utan af eða skorið út hluta myndarinnar, dregið út texta hennar og bætt við bakgrunni. Í ritlinum ýtirðu á `Return` til að afrita og vista fullbúna PNG-skrá, `Ctrl + C` til að afrita hana án þess að vista, eða `Ctrl + S` til að vista hana án þess að afrita.

Vistaðar skjámyndir lenda í `~/Pictures/Screenshots` sjálfgefið, með nafni eins og `screenshot-2026-08-13_14-22-05-firefox.png`. Stilltu umhverfisbreytuna `OMASNAP_SCREENSHOT_DIR` til að nota aðra möppu. Sjá [algengar spurningar](51-faq.md) um hvar á að setja umhverfisbreytur. Omasnap býr möppuna til þegar það vistar fyrstu myndina. Stilltu `[output] autosave = false` í `~/.config/omasnap/omasnap.conf` til að slökkva á sjálfvirkri vistun; myndirnar eru þá aðeins afritaðar og sýndar í forskoðun í 7 sekúndur sem þú getur haldið á skjánum með festihnappinum hennar eða `Ctrl + P`.

Frá skelinni opnar `omarchy screenshot` sama yfirlagið, og þú getur valið upphafsstillingu þess: `omarchy capture screenshot region`, `windows`, `fullscreen` eða `scroll`. Annað viðfang með `copy` eða `save` sendir myndina beint á þann áfangastað. Til að breyta áður en þú sendir út skaltu nota `omarchy screenshot --editor=overlay` fyrir ritil í fullum skjá eða `omarchy screenshot --editor=window` fyrir sérstakan glugga.

### Að stýra veljaranum með lyklaborðinu

Á meðan valið er uppi þarftu alls ekki að nota músina:

| Lykill | Virkni |
| --- | -------- |
| `S` | Kveikja/slökkva á stillingu fyrir skrunssvæði |
| `Super + Arrow keys` | Færa sig á milli glugga í gluggastillingu |
| `Return` | Taka mynd af auðkennda glugganum |
| `Ctrl + A` | Taka mynd af öllum skjánum sem er í fókus |
| `R` | Endurheimta síðasta svæðið sem teiknað var í þessari lotu |
| `Esc` | Loka Omasnap |

Þessar bindingar eru aðeins til á meðan Omasnap er opið, svo þær geta ekki rekist á við neitt í þinni eigin stillingu.

## Skjáupptaka

`Alt + Print Screen` opnar _Trigger > Capture > Screenrecord_, sem spyr hvað þú viljir hafa á hljóðrásinni: ekkert hljóð, hljóð af skjáborðinu, skjáborð ásamt hljóðnema, eða skjáborð ásamt hljóðnema og vefmyndavél. Sá síðasti birtist aðeins ef þú ert í raun með myndavél tengda. Veldu einn og upptökuveljari Omarchy lætur þig draga svæði eða smella á glugga eða skjá. Til að sleppa valmyndinni og taka strax upp án hljóðs ýtirðu á `Super + Shift + Ctrl + Alt + C`.

Niðurstaðan er MP4-skrá í `~/Videos`, með nafnið `screenrecording-2026-08-13_14-22-05.mp4`. Stilltu `OMARCHY_SCREENRECORD_DIR` til að breyta því, en athugaðu að ólíkt skjámyndamöppunni verður þessi að vera til þegar, annars neitar upptakan að hefjast.

Upptaka keyrir á gpu-screen-recorder, sem kóðar á GPU á 60fps og dettur yfir á CPU ef það þarf. Allt stærra en 4K er tekið upp í 4K, svo skráin spilast alls staðar. Á GPU-um sem það styður ekki, eins og hjá Apple Silicon, tekur Omarchy upp með wf-recorder í staðinn.

Á meðan þú tekur upp birtist lítill vísir á efstu stikunni. Smelltu á hann til að stöðva. Þú getur líka stöðvað með `Alt + Print Screen` aftur, eða með færslunni _Stop Screenrecording_ undir _Trigger > Capture > Screenrecord_, sem birtist aðeins á meðan eitthvað er í raun að taka upp.

Þegar stöðvað er er aðeins snyrt til áður en þú færð skrána í hendurnar: fyrsti ramminn er klipptur burt, og ef það er hljóð er hljóðstyrkur þess jafnaður út (í -14 LUFS) og smellurinn alveg í byrjun er þaggaður niður. Síðan birtist tilkynning með smámynd úr upptökunni. Veldu _Open_ til að spila skrána í Omaview, eða _Cut_ til að klippa hana til í Omacut.

### Sýnilegir flýtilyklar

Ertu að búa til skjákast? Kveiktu á _Trigger > Toggle > Visible Hotkeys On_ (eða keyrðu `omarchy toggle visible-hotkeys`), og hver flýtilykill sem þú ýtir á birtist á skjánum sem röð af lyklum. Aðeins samsetningar með `Super`, `Ctrl` eða `Alt` eru sýndar, aldrei það sem þú slærð inn, svo lykilorð endar ekki í upptökunni. _Visible Hotkeys Off_ á sama stað slekkur á því aftur.

### Yfirlagið fyrir vefmyndavélina

Þegar þú tekur upp með vefmyndavél birtist myndavélin sem festur, afskorinn andlitsgluggi í neðra hægra horni þess sem þú tekur upp. Ef hún situr ofan á einhverju sem þú þarft geturðu breytt stærð hennar á flugi:

| Flýtilykill | Virkni |
| ------ | -------- |
| `Super + Alt + [` | Gera yfirlag vefmyndavélarinnar minna |
| `Super + Alt + ]` | Gera yfirlag vefmyndavélarinnar stærra |

Það eru þrjár stærðir (lítil, miðlungs og stór) og flýtilyklarnir færa þig á milli þeirra. Miðlungs er sjálfgefið. Þær eru í hlutfalli við upptökuna, svo myndavélin tekur sama hlutfall af rammanum hvort sem þú tekur upp 1080p skjá eða 6K skjá. Og ef þú tókst upp svæði frekar en allan skjáinn festist yfirlagið við horn þess svæðis frekar en skjávarpsins, svo það helst innan myndarinnar.

Þú getur líka kallað á það beint með `omarchy capture webcam resize small`, eða `reset` til að fara aftur í miðlungs.

## Að deila skjánum þínum í símtali

Þegar þú ýtir á deilihnappinn í myndsímtali, hvort sem það er í Google Meet, Zoom, Teams eða Slack í vafranum eða sem vefforrit, opnar Omarchy sinn eigin veljara og spyr hvað hin hliðin eigi að sjá. Hann fylgir þemanu þínu og sýnir forskoðun af hverjum valkosti.

1. Byrjaðu að deila úr símtalinu, á sama hátt og þú myndir gera á öðru kerfi.
2. Veldu hverju á að deila: einum af skjám þínum (það er flipinn sem veljarinn opnast á), einum glugga, eða svæði sem þú dregur út.
3. Smelltu á forskoðunina. Einn smellur er nóg.

Stöðvaðu deilinguna úr símtalinu sjálfu.

Sami veljarinn kemur upp fyrir hvert annað forrit sem biður um að taka mynd af skjánum þínum.

## Texti, QR kóðar og litir

`Super + Ctrl + Print Screen` velur svæði og setur textann í því á klippiborðið. Það er fjallað um það í [textaútdráttur](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ gerir sama bragðið fyrir QR kóða. Veldu svæðið með kóðanum í, og afkóðaða gildið fer á klippiborðið. Það leitar aðeins að QR kóðum, ekki öðrum strikamerkjum.

Afkóðaða gildið fer á klippiborðið og hvergi annars staðar. Það er ekki prentað, það er ekki í tilkynningunni, og það helst ekki í [ferli klippiborðsins](11-unified-clipboard-history.md#clipboard-history). QR kóðar bera oft leyndarmál, eins og uppsetningarkóðann fyrir tvíþátta auðkenningu, og þú vilt ekki hafa það í annál. Að líma virkar samt alveg fínt.

`Super + Print Screen` (eða _Trigger > Capture > Color_) breytir bendlinum í pipettu. Smelltu á hvað sem er á skjánum og liturinn lendir á klippiborðinu. Ýttu aftur á flýtilykilinn til að bakka út án þess að velja.

## Umkóðun áður en þú deilir

4K skjáupptaka eða hrátt HEIC af símanum þínum er oft of stórt til að senda bara svona. `Super + Ctrl + .` (eða _Trigger > Transcode_) lagar það. Það býður þér upp á óljósan skráaveljara yfir `~/Pictures` og `~/Videos`, og spyr síðan um snið og stærð.

Myndir fara í jpg eða png í háu, miðlungs eða lágu, sem takmarka breiddina við 3160, 2160 og 1080 punkta. Myndbönd fara í mp4 eða hreyft gif í 4k, 1080p eða 720p. Umbreytta skráin er skrifuð við hliðina á frumritinu með upplausninni í nafninu (`demo-1080p.mp4`), og slóðin er afrituð á klippiborðið sem skráar-URI, svo þú getur límt hana beint inn í forrit sem tekur við skrám sem er sleppt.

Það virkar líka frá skelinni, ef þú veist þegar hvað þú vilt: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Það er líka til `omarchy transcode ascii`, sem breytir mynd í ASCII-list. Sá er aðallega fyrir [vörumerki](42-branding.md).

### Uppskölun og umritun

Tvær skipanir til viðbótar nota [staðbundin líkön](32-ai.md#local-models), svo ekkert fer af vélinni þinni:

- `omarchy media upscale photo.png --5k` gerir mynd stærri og vistar hana við hliðina á frumritinu. Settu líkanið upp fyrst með `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` prentar það sem sagt er í upptöku eða myndbandi, og `omarchy media transcribe talk.mp4 -o talk.srt` býr til texta. Settu líkanið upp fyrst með `omarchy models use best voice`.

## Að senda það eitthvað

Þegar þú ert kominn með skrána opnar `Super + Ctrl + S` valmyndina Share og sendir hana á annað tæki á netinu þínu í gegnum LocalSend. Sjá [LocalSend](20-guis.md#localsend) um það.
