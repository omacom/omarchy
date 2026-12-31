# Skjámyndir og upptökur

Allt sem þú getur gripið af skjánum hangir á `Print Screen` lyklinum. Einn lykill út af fyrir sig tekur mynd, og aukalyklarnir taka upptöku, lit eða textann innan á svæði. Ef lyklaborðið þitt er alls ekki með `Print Screen` lykil tekur `Super + Ctrl + Alt + C` sömu skjámyndina, og `Super + Ctrl + C` opnar allt settið sem valmynd.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Skjámynd |
| `Super + Ctrl + Alt + C` | Skjámynd |
| `Alt + Print Screen` | Skjáupptaka (eða stöðva þá sem er í gangi) |
| `Super + Shift + Ctrl + Alt + C` | Skjáupptaka án hljóðs, valmynd sleppt (ýttu aftur til að stöðva) |
| `Super + Print Screen` | Litaveljari |
| `Super + Ctrl + Print Screen` | Draga texta út úr svæði |
| `Super + Ctrl + C` | Tökuvalmynd |
| `Super + Ctrl + .` | Umkóða mynd eða myndband |

## Skjámyndir

Ýttu á `Print Screen` (eða `Super + Ctrl + Alt + C`) og Omasnap, skjámyndatólið í Omarchy, tekur virka skjáinn áður en yfirlag þess birtist, svo ekkert færist undir þér á meðan þú miðar. Dragðu frjálst svæði, smelltu á glugga til að taka hann, eða smelltu á autt svæði til að taka allan skjáinn. Ýttu á `S` áður en þú teiknar til að taka rúllandi svæði. Hættirðu við? Ýttu aftur á sama lykilinn til að loka Omasnap.

Eftir að þú velur svæði vistar Omasnap myndina, afritar hana á klemmuspjaldið og sýnir tilkynningu með smámynd hennar, eins og vistuð skjáupptaka gerir. Veldu Open til að skoða vistaðu myndina í myndaskoðaranum þínum, eða Edit til að setja athugasemdir á hana.

Athugasemdaritillinn getur teiknað örvar, línur, form, áherslumerkingar, númeraða merkimiða, texta og öruggar afmáningar. Hann getur líka skorið til eða skorið út hluta myndarinnar, dregið út texta hennar og bætt við bakgrunni. Í ritlinum ýtirðu á `Return` til að afrita og vista fullunnu PNG-skrána, `Ctrl + C` til að afrita hana án þess að vista, eða `Ctrl + S` til að vista hana án þess að afrita.

Vistaðar skjámyndir lenda í `~/Pictures/Screenshots` sjálfgefið, með heiti á borð við `screenshot-2026-08-13_14-22-05-firefox.png`. Stilltu umhverfisbreytuna `OMASNAP_SCREENSHOT_DIR` til að nota aðra möppu. Sjá [algengar spurningar](51-faq.md) um hvar á að setja umhverfisbreytur. Omasnap býr möppuna til þegar það vistar fyrstu myndina. Stilltu `[output] autosave = false` í `~/.config/omasnap/omasnap.conf` til að slökkva á sjálfvirkri vistun; myndir eru þá aðeins afritaðar og sýndar í forskoðun í 7 sekúndur sem þú getur haldið á skjánum með festihnappnum hennar eða `Ctrl + P`.

Í flugstöðinni opnar `omarchy screenshot` sama yfirlagið, og þú getur valið upphafsham þess: `omarchy capture screenshot region`, `windows`, `fullscreen` eða `scroll`. Önnur breyta, `copy` eða `save`, sendir myndina beint á þann áfangastað. Til að breyta fyrir úttak skaltu nota `omarchy screenshot --editor=overlay` fyrir ritil í fullum skjá eða `omarchy screenshot --editor=window` fyrir sérstakan glugga.

### Að stýra veljaranum með lyklaborðinu

Á meðan valið er uppi þarftu alls ekki að nota músina:

| Key | Function |
| --- | -------- |
| `S` | Kveikja eða slökkva á rúllandi svæði |
| `Super + Arrow keys` | Færa á milli glugga í gluggaham |
| `Return` | Taka merktan glugga |
| `Ctrl + A` | Taka allan virka skjáinn |
| `R` | Endurheimta síðasta svæði sem teiknað var í þessari lotu |
| `Esc` | Loka Omasnap |

Þessir flýtilyklar eru aðeins til á meðan Omasnap er opið, svo þeir geta ekki rekist á neitt í þinni eigin stillingu.

## Skjáupptaka

`Alt + Print Screen` opnar _Trigger > Capture > Screenrecord_, sem spyr hvað þú vilt hafa á hljóðrásinni: ekkert hljóð, hljóð af skjáborðinu, skjáborð auk hljóðnema, eða skjáborð auk hljóðnema auk vefmyndavélar. Sá síðasti birtist aðeins ef þú ert í raun með myndavél tengda. Veldu einn og upptökuveljari Omarchy leyfir þér að draga svæði eða smella á glugga eða skjá. Til að sleppa valmyndinni og taka upp án hljóðs strax skaltu ýta á `Super + Shift + Ctrl + Alt + C`.

Niðurstaðan er MP4 í `~/Videos`, sem heitir `screenrecording-2026-08-13_14-22-05.mp4`. Stilltu `OMARCHY_SCREENRECORD_DIR` til að breyta því, en athugaðu að ólíkt skjámyndamöppunni verður þessi að vera til þegar, annars neitar upptakan að hefjast.

Upptakan keyrir á gpu-screen-recorder, sem kóðar á GPU við 60fps og fellur aftur á CPU ef hann verður að gera það. Allt stærra en 4K er tekið upp í 4K, svo skráin spilast alls staðar. Á GPU-um sem hann styður ekki, eins og þeim í Apple Silicon, tekur Omarchy upp með wf-recorder í staðinn.

Á meðan þú tekur upp birtist lítill vísir í efstu stikunni. Smelltu á hann til að stöðva. Þú getur líka stöðvað með `Alt + Print Screen` aftur, eða með færslunni _Stop Screenrecording_ undir _Trigger > Capture > Screenrecord_, sem birtist aðeins á meðan eitthvað er í raun að taka upp.

Að stöðva gerir aðeins tiltekt áður en það afhendir þér skrána: fyrsti ramminn er klipptur burt, og ef það er hljóð er hljóðstyrkur þess jafnaður út (í -14 LUFS) og smellurinn alveg í byrjun þaggaður niður. Síðan birtist tilkynning með smámynd úr upptökunni. Veldu _Open_ til að spila skrána í Omaview, eða _Cut_ til að klippa hana til í Omacut.

### Sýnilegir flýtilyklar

Ertu að gera skjávarp? Kveiktu á _Trigger > Toggle > Visible Hotkeys On_ (eða keyrðu `omarchy toggle visible-hotkeys`), og hver flýtilykill sem þú ýtir á birtist á skjánum sem röð af lyklum. Aðeins samsetningar með `Super`, `Ctrl` eða `Alt` eru sýndar, aldrei það sem þú slærð inn, svo lykilorð endar ekki í upptökunni. _Visible Hotkeys Off_ á sama stað slekkur á því aftur.

### Yfirlag vefmyndavélarinnar

Þegar þú tekur upp með vefmyndavél birtist myndavélin sem festur, tilskorinn andlitsgluggi í neðra hægra horninu á því sem þú ert að taka upp. Ef hún situr ofan á einhverju sem þú þarft skaltu breyta stærð hennar á flugu:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Gera yfirlag vefmyndavélarinnar minna |
| `Super + Alt + ]` | Gera yfirlag vefmyndavélarinnar stærra |

Það eru þrjár stærðir (lítil, miðlungs og stór) og flýtilyklarnir þrepa á milli þeirra. Miðlungs er sjálfgefið. Þær eru í hlutfalli við upptökuna, svo myndavélin tekur sama hlutfall af rammanum hvort sem þú tekur upp 1080p skjá eða 6K skjá. Og ef þú tókst upp svæði frekar en heilan skjá festist yfirlagið við horn þess svæðis frekar en skjásins, svo það helst inni í myndinni.

Þú getur líka kallað það fram beint með `omarchy capture webcam resize small`, eða `reset` til að fara aftur í miðlungs.

## Að deila skjánum í símtali

Þegar þú ýtir á deilingarhnappinn í myndsímtali, hvort sem það er í Google Meet, Zoom, Teams eða Slack í vafranum eða sem vefforrit, opnar Omarchy sinn eigin veljara og spyr hvað hin hliðin eigi að sjá. Hann fylgir þemanu þínu og sýnir forskoðun af hverjum valkosti.

1. Byrjaðu að deila úr símtalinu, á sama hátt og þú myndir gera á hvaða öðru kerfi sem er.
2. Veldu hverju á að deila: einum af skjám þínum (það er flipinn sem veljarinn opnast á), einum glugga, eða svæði sem þú dregur út.
3. Smelltu á forskoðunina. Einn smellur er nóg.

Stöðvaðu deilinguna úr símtalinu sjálfu.

Sami veljarinn kemur upp fyrir hvaða annað forrit sem biður um að taka skjáinn þinn.

## Texti, QR kóðar og litir

`Super + Ctrl + Print Screen` velur svæði og setur textann í því á klemmuspjaldið. Það er fjallað um það í [textaútdrætti](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ gerir sama bragðið fyrir QR kóða. Veldu svæðið með kóðanum í því, og afkóðaða gildið fer á klemmuspjaldið. Hann leitar aðeins að QR kóðum, ekki öðrum strikamerkjum.

Afkóðaða gildið fer á klemmuspjaldið og hvergi annars staðar. Það er ekki prentað, það er ekki í tilkynningunni, og það festist ekki í [sögu klemmuspjaldsins](11-unified-clipboard-history.md#clipboard-history). QR kóðar bera reglulega leyndarmál, eins og uppsetningarkóðann fyrir tveggja þátta auðkenningu, og þú vilt ekki hafa það í annál. Líming virkar samt fínt.

`Super + Print Screen` (eða _Trigger > Capture > Color_) breytir bendlinum í pipettu. Smelltu á hvað sem er á skjánum og liturinn lendir á klemmuspjaldinu. Ýttu aftur á flýtilykilinn til að bakka út án þess að velja.

## Umkóðun áður en þú deilir

4K skjáupptaka eða hrátt HEIC úr símanum þínum er oft of stórt til að bara senda. `Super + Ctrl + .` (eða _Trigger > Transcode_) lagar það. Hann býður þér óljósan skráaveljara yfir `~/Pictures` og `~/Videos`, og spyr síðan um snið og stærð.

Myndir fara í jpg eða png í háu, miðlungs eða lágu, sem takmarka breiddina við 3160, 2160 og 1080 punkta. Myndbönd fara í mp4 eða hreyft gif í 4k, 1080p eða 720p. Umbreytta skráin er skrifuð við hlið frumritsins með upplausninni í heitinu (`demo-1080p.mp4`), og slóðin er afrituð á klemmuspjaldið sem skráar-URI, svo þú getir límt hana beint í forrit sem tekur við skráum sem sleppt er.

Það virkar líka úr flugstöðinni, ef þú veist þegar hvað þú vilt: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Það er líka til `omarchy transcode ascii`, sem breytir mynd í ASCII-list. Sá er aðallega fyrir [vörumerkingu](42-branding.md).

## Að senda það eitthvert

Þegar þú ert kominn með skrána opnar `Super + Ctrl + S` Share-valmyndina og sendir hana á annað tæki á netinu þínu í gegnum LocalSend. Sjá [LocalSend](20-guis.md#localsend) um það.
