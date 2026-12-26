# Skjámyndir og upptaka

Allt sem þú getur gripið af skjánum hangir á `Print Screen` takkanum. Einn takki út af fyrir sig tekur mynd og sértakkarnir taka upptöku, lit eða textann inni á svæði. Ef lyklaborðið þitt er alls ekki með `Print Screen` takka tekur `Super + Ctrl + Alt + C` sömu skjámyndina og `Super + Ctrl + C` opnar allt settið sem valmynd.

| Flýtilykill | Virkni |
| ------ | -------- |
| `Print Screen` | Skjámynd |
| `Super + Ctrl + Alt + C` | Skjámynd |
| `Alt + Print Screen` | Skjáupptaka (eða stöðva þá sem er í gangi) |
| `Super + Shift + Ctrl + Alt + C` | Skjáupptaka án hljóðs, sleppir valmyndinni (ýttu aftur til að stöðva) |
| `Super + Print Screen` | Litaval |
| `Super + Ctrl + Print Screen` | Draga texta út úr svæði |
| `Super + Ctrl + C` | Valmynd fyrir töku |
| `Super + Ctrl + .` | Umkóða mynd eða myndband |

## Skjámyndir

Ýttu á `Print Screen` (eða `Super + Ctrl + Alt + C`) og Omasnap, skjámyndatólið í Omarchy, tekur mynd af skjánum í fókus áður en yfirlægið þess birtist, svo ekkert færist til undir þér á meðan þú miðar. Dragðu frjálst svæði, smelltu á glugga til að taka mynd af honum eða smelltu á opið svæði til að taka mynd af öllum skjánum. Ýttu á `S` áður en þú teiknar til að taka mynd af skrunanlegu svæði. Hætt við? Ýttu aftur á sama takka til að loka Omasnap.

Eftir að þú velur svæði vistar Omasnap myndina, afritar hana á klemmuspjaldið og sýnir tilkynningu með smámynd hennar, eins og vistuð skjáupptaka gerir. Veldu Open til að skoða vistaða myndina í myndaskoðaranum þínum eða Edit til að setja athugasemdir við hana.

Athugasemdaritillinn getur teiknað örvar, línur, form, áherslumerkingar, númeruð merki, texta og öruggar felustrikanir. Hann getur líka skorið utan af eða klippt út hluta myndarinnar, dregið út textann hennar og bætt við bakgrunni. Í ritlinum ýtirðu á `Return` til að afrita og vista fullbúna PNG-skrá, `Ctrl + C` til að afrita hana án þess að vista eða `Ctrl + S` til að vista hana án þess að afrita.

Vistaðar skjámyndir lenda sjálfgefið í `~/Pictures/Screenshots`, með nafni á borð við `screenshot-2026-08-13_14-22-05-firefox.png`. Stilltu umhverfisbreytuna `OMASNAP_SCREENSHOT_DIR` til að nota aðra möppu. Sjá [algengar spurningar](51-faq.md) um hvar á að setja umhverfisbreytur. Omasnap býr möppuna til þegar það vistar fyrstu myndina. Stilltu `[output] autosave = false` í `~/.config/omasnap/omasnap.conf` til að slökkva á sjálfvirkri vistun; myndirnar eru þá aðeins afritaðar og sýndar í forskoðun í 7 sekúndur sem þú getur haldið á skjánum með festihnappinum hennar eða `Ctrl + P`.

Úr skipanalínunni opnar `omarchy screenshot` sama yfirlægið og þú getur valið upphafsstillingu þess: `omarchy capture screenshot region`, `windows`, `fullscreen` eða `scroll`. Annað viðfang af gerðinni `copy` eða `save` sendir myndina beint á þann áfangastað. Til að breyta fyrir úttak skaltu nota `omarchy screenshot --editor=overlay` fyrir ritil á öllum skjánum eða `omarchy screenshot --editor=window` fyrir sérstakan glugga.

### Að stýra valinu frá lyklaborðinu

Á meðan valið er uppi þarftu alls ekki að nota músina:

| Takki | Virkni |
| --- | -------- |
| `S` | Skipta um stillingu fyrir skrunanlegt svæði |
| `Super + Arrow keys` | Færa þig á milli glugga í gluggaham |
| `Return` | Taka mynd af auðkennda glugganum |
| `Ctrl + A` | Taka mynd af öllum skjánum í fókus |
| `R` | Endurheimta síðasta svæði sem teiknað var í þessari lotu |
| `Esc` | Loka Omasnap |

Þessar lyklabindingar eru aðeins til á meðan Omasnap er opið, svo þær geta ekki rekist á við neitt í þinni eigin stillingu.

## Skjáupptaka

`Alt + Print Screen` opnar _Trigger > Capture > Screenrecord_, sem spyr hvað þú viljir hafa á hljóðrásinni: ekkert hljóð, hljóð af skjáborðinu, skjáborð plús hljóðnemi eða skjáborð plús hljóðnemi plús vefmyndavél. Sá síðasti birtist aðeins ef þú ert raunverulega með myndavél tengda. Veldu einn og upptökuval Omarchy lætur þig draga svæði eða smella á glugga eða skjá. Til að sleppa valmyndinni og taka strax upp án hljóðs ýtirðu á `Super + Shift + Ctrl + Alt + C`.

Niðurstaðan er MP4-skrá í `~/Videos` með nafninu `screenrecording-2026-08-13_14-22-05.mp4`. Stilltu `OMARCHY_SCREENRECORD_DIR` til að breyta því, en athugaðu að ólíkt skjámyndamöppunni verður þessi að vera til þegar, annars neitar upptakan að hefjast.

Upptakan keyrir á gpu-screen-recorder, sem kóðar á GPU á 60fps og grípur til CPU ef það þarf. Allt stærra en 4K er tekið upp í 4K, svo skráin spilast alls staðar. Á GPU-um sem það styður ekki, eins og þeim í Apple Silicon, tekur Omarchy þess í stað upp með wf-recorder.

Á meðan þú tekur upp birtist lítill vísir á efstu stikunni. Smelltu á hann til að stöðva. Þú getur líka stöðvað aftur með `Alt + Print Screen` eða með færslunni _Stop Screenrecording_ undir _Trigger > Capture > Screenrecord_, sem birtist aðeins á meðan eitthvað er raunverulega í upptöku.

Þegar stöðvað er fer fram smá tiltekt áður en þú færð skrána í hendurnar: fyrsti ramminn er klipptur burt og ef það er hljóð er styrkur þess jafnaður út (í -14 LUFS) og poppið alveg í byrjun þaggað niður. Síðan birtist tilkynning með smámynd úr upptökunni. Veldu _Open_ til að spila skrána í Omaview eða _Cut_ til að stytta hana í Omacut.

### Yfirlægi vefmyndavélarinnar

Þegar þú tekur upp með vefmyndavél birtist myndavélin sem festur, afskorinn andlitsgluggi í neðra hægra horni þess sem þú ert að taka upp. Ef hún situr ofan á einhverju sem þú þarft geturðu breytt stærð hennar á flugu:

| Flýtilykill | Virkni |
| ------ | -------- |
| `Super + Alt + [` | Gera yfirlægi vefmyndavélarinnar minna |
| `Super + Alt + ]` | Gera yfirlægi vefmyndavélarinnar stærra |

Það eru þrjár stærðir (lítil, miðlungs og stór) og flýtilyklarnir færa þig á milli þeirra. Miðlungs er sjálfgefin. Þær eru í hlutfalli við upptökuna, svo myndavélin tekur sama hlutfall rammans hvort sem þú tekur upp 1080p skjá eða 6K skjá. Og ef þú tókst upp svæði frekar en allan skjáinn festist yfirlægið við horn þess svæðis frekar en horn skjásins, svo það helst inni í myndinni.

Þú getur líka kallað beint á það með `omarchy capture webcam resize small` eða `reset` til að fara aftur í miðlungs.

## Að deila skjánum þínum í símtali

Þegar þú ýtir á deilingarhnappinn í myndsímtali, hvort sem það er í Google Meet, Zoom, Teams eða Slack í vafranum eða sem vefforrit, opnar Omarchy sitt eigið val og spyr hvað hin hliðin eigi að sjá. Það fylgir þemanu þínu og sýnir forskoðun af hverjum valkosti.

1. Byrjaðu að deila úr símtalinu, á sama hátt og þú myndir gera á öðru kerfi.
2. Veldu hverju á að deila: einum af skjáunum þínum (það er flipinn sem valið opnast á), einum glugga eða svæði sem þú dregur út.
3. Smelltu á forskoðunina. Einn smellur nægir.

Hættu að deila úr símtalinu sjálfu.

Sama val birtist fyrir hvert annað forrit sem biður um að taka mynd af skjánum þínum.

## Texti, QR kóðar og litir

`Super + Ctrl + Print Screen` velur svæði og setur textann í því á klemmuspjaldið. Það er fjallað um það í [textaútdrætti](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ gerir sama bragð fyrir QR kóða. Veldu svæðið með kóðanum í og afkóðaða gildið fer á klemmuspjaldið. Það leitar aðeins að QR kóðum, ekki öðrum strikamerkjum.

Afkóðaða gildið fer á klemmuspjaldið og hvergi annars staðar. Það er ekki prentað út, það er ekki í tilkynningunni og það situr ekki eftir í [sögu klemmuspjaldsins](11-unified-clipboard-history.md#clipboard-history). QR kóðar bera reglulega leyndarmál, eins og uppsetningarkóða fyrir tveggja þátta auðkenningu, og þú vilt ekki hafa slíkt í annál. Að líma virkar samt alveg fínt.

`Super + Print Screen` (eða _Trigger > Capture > Color_) breytir bendlinum í dropateljara. Smelltu á hvað sem er á skjánum og liturinn lendir á klemmuspjaldinu. Ýttu aftur á flýtilykilinn til að hætta við án þess að velja.

## Umkóðun áður en þú deilir

4K skjáupptaka eða hrátt HEIC af símanum þínum er oft of stórt til að senda bara svona. `Super + Ctrl + .` (eða _Trigger > Transcode_) lagar það. Það gefur þér skráaval með óljósri leit yfir `~/Pictures` og `~/Videos` og spyr síðan um snið og stærð.

Myndir fara í jpg eða png í háu, miðlungs eða lágu, sem takmarka breiddina við 3160, 2160 og 1080 díla. Myndbönd fara í mp4 eða hreyft gif í 4k, 1080p eða 720p. Umbreytta skráin er skrifuð við hlið upprunalegu skráarinnar með upplausninni í nafninu (`demo-1080p.mp4`) og slóðin er afrituð á klemmuspjaldið sem skráar-URI, svo þú getur límt hana beint inn í forrit sem tekur við skráarsleppingum.

Það virkar líka úr skipanalínunni ef þú veist þegar hvað þú vilt: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Það er líka til `omarchy transcode ascii`, sem breytir mynd í ASCII-list. Sú er aðallega fyrir [vörumerkingu](42-branding.md).

## Að senda það eitthvert

Þegar þú ert kominn með skrána opnar `Super + Ctrl + S` Share-valmyndina og sendir hana á annað tæki á netinu þínu í gegnum LocalSend. Sjá [LocalSend](20-guis.md#localsend) um það.
