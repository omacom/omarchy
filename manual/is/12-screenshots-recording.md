# Skjámyndir og upptaka

Allt sem þú getur sótt af skjánum hangir á Print Screen takkanum. Einn takki einn og sér tekur mynd, og breytitakkarnir taka upptöku, lit eða textann innan svæðis. Ef lyklaborðið þitt hefur alls engan Print Screen takka tekur `Super + Ctrl + Alt + C` sömu skjámyndina, og `Super + Ctrl + C` opnar allt settið sem valmynd.

| Flýtilykill | Virkni |
| ------ | -------- |
| `Print Screen` | Skjámynd |
| `Super + Ctrl + Alt + C` | Skjámynd |
| `Alt + Print Screen` | Skjáupptaka (eða stöðva þá sem er í gangi) |
| `Super + Shift + Ctrl + Alt + C` | Skjáupptaka án hljóðs, án valmyndar (ýttu aftur til að stöðva) |
| `Super + Print Screen` | Litaval |
| `Super + Ctrl + Print Screen` | Draga texta út úr svæði |
| `Super + Ctrl + C` | Upptökuvalmynd |
| `Super + Ctrl + .` | Umkóða mynd eða myndband |

## Skjámyndir

Ýttu á `Print Screen` (eða `Super + Ctrl + Alt + C`) og Omasnap fangar einbeittan skjá áður en yfirlagn hans birtist, svo ekkert færist undir þér á meðan þú miðar. Dragðu frjálst svæði, smelltu á glugga til að fanga hann, eða smelltu á opið rými til að fanga allan skjáinn. Ýttu á `S` áður en þú teiknar til að fanga skrunanlegt svæði. Skipt um skoðun? Ýttu aftur á sama takka til að loka Omasnap.

Eftir að þú velur svæði vistar Omasnap upptökuna, afritar hana á klippiborðið og sýnir tilkynningu með smámynd hennar, eins og vistuð skjáupptaka gerir. Veldu Open til að skoða vistaða myndina í myndaskoðaranum þínum, eða Edit til að gera athugasemdir við hana.

Athugasemdaritillinn getur teiknað örvar, línur, form, áherslumerkingar, númeruð merki, texta og öruggar afmanir; skorið til eða klippt út hluta myndarinnar; lesið texta hennar með OCR; og bætt við bakgrunni. Í ritlinum ýtir þú á `Enter` til að afrita og vista fullbúna PNG-skrá, `Ctrl + C` til að afrita hana án þess að vista, eða `Ctrl + S` til að vista hana án þess að afrita.

Vistaðar skjámyndir lenda sjálfgefið í `~/Pictures/Screenshots`, með nafni á borð við `screenshot-2026-08-13_14-22-05-firefox.png`. Stilltu `OMASNAP_SCREENSHOT_DIR` til að nota aðra möppu — sjá [algengar spurningar](46-faq.md) um hvar eigi að setja umhverfisbreytur lotu. Omasnap býr möppuna til þegar hann vistar fyrstu myndina. Stilltu `[output] autosave = false` í `~/.config/omasnap/omasnap.conf` til að slökkva á sjálfvirkri vistun; upptökur eru þá aðeins afritaðar og sýndar í forskoðun í 7 sekúndur sem þú getur haldið á skjánum með festihnappi hennar eða `Ctrl + P`.

Úr skipanalínunni opnar `omarchy screenshot` sama yfirlagn, og þú getur valið upphafsstillingu hans: `omarchy capture screenshot region`, `windows`, `fullscreen` eða `scroll`. Annað viðfang, `copy` eða `save`, sendir myndina beint á þann áfangastað. Til að breyta fyrir úttak skaltu nota `omarchy screenshot --editor=overlay` fyrir ritil á öllum skjánum eða `omarchy screenshot --editor=window` fyrir sérstakan glugga.

### Að stýra valinu með lyklaborðinu

Á meðan valið er uppi þarftu alls ekki að nota músina:

| Lykill | Virkni |
| --- | -------- |
| `S` | Kveikja/slökkva á stillingu fyrir skrunanlegt svæði |
| `Super + Arrow keys` | Færast á milli glugga í gluggastillingu |
| `Return` | Fanga merktan glugga |
| `Ctrl + A` | Fanga allan einbeittan skjá |
| `R` | Endurheimta síðasta svæði sem teiknað var í þessari lotu |
| `Esc` | Loka Omasnap |

Þessar bindingar eru aðeins til á meðan Omasnap er opið, svo þær geta ekki rekist á við neitt í þinni eigin stillingu.

## Skjáupptaka

`Alt + Print Screen` opnar _Trigger > Capture > Screenrecord_, sem spyr hvað þú viljir hafa á hljóðrásinni: ekkert hljóð, hljóð af skjáborði, skjáborð plús hljóðnema, eða skjáborð plús hljóðnema plús vefmyndavél. Sá síðasti birtist aðeins ef þú ert raunverulega með myndavél tengda. Veldu einn og upptökuval Omarchy lætur þig draga svæði eða smella á glugga eða skjá. Til að sleppa valmyndinni og taka upp án hljóðs strax skaltu ýta á `Super + Shift + Ctrl + Alt + C`.

Upptakan keyrir á gpu-screen-recorder, sem kóðar á GPU á 60fps og fellur aftur á CPU ef hann þarf þess. Allt stærra en 4K er tekið upp í 4K, svo skráin spilast alls staðar. Á GPU-um sem hann styður ekki, eins og þeim í Apple Silicon, tekur Omarchy þess í stað upp með wf-recorder. Útkoman er MP4 í `~/Videos`, með nafnið `screenrecording-2026-08-13_14-22-05.mp4`. Stilltu `OMARCHY_SCREENRECORD_DIR` til að breyta því — en athugaðu að ólíkt möppunni fyrir skjámyndir verður þessi að vera til þegar, annars neitar upptakan að hefjast.

Á meðan þú tekur upp birtist lítill vísir á stönginni. Smelltu á hann til að stöðva. Þú getur líka stöðvað með `Alt + Print Screen` aftur, eða með færslunni _Stop Screenrecording_ undir _Trigger > Capture > Screenrecord_, sem birtist aðeins á meðan eitthvað er raunverulega í upptöku.

Þegar stöðvað er er aðeins snyrt til áður en þú færð skrána í hendurnar: fyrsti ramminn er klipptur burt, og ef það er hljóð er það staðlað í -14 LUFS þar sem smellurinn úr PipeWire-upptökunni alveg í upphafi er þaggaður niður. Síðan birtist tilkynning með smámynd úr upptökunni. Veldu _Open_ til að spila skrána í Omaview, eða _Cut_ til að stytta hana í Omacut.

### Yfirlagn vefmyndavélarinnar

Þegar þú tekur upp með vefmyndavél birtist myndavélin sem festur, afskorinn andlitsgluggi í neðra hægra horni þess sem þú ert að taka upp. Ef hún situr ofan á einhverju sem þú þarft geturðu breytt stærð hennar á flugu:

| Flýtilykill | Virkni |
| ------ | -------- |
| `Super + Alt + [` | Gera yfirlagn vefmyndavélarinnar minna |
| `Super + Alt + ]` | Gera yfirlagn vefmyndavélarinnar stærra |

Til eru þrjár stærðir — lítil, miðlungs og stór — og flýtilyklarnir færa þig á milli þeirra. Miðlungs er sjálfgefið. Þær eru í hlutfalli við upptökuna, svo myndavélin tekur sama hluta rammans hvort sem þú ert að taka upp 1080p skjá eða 6K skjá. Og ef þú tókst upp svæði frekar en allan skjáinn festist yfirlagninn við horn þess svæðis frekar en horn skjásins, svo hann helst innan myndarinnar.

Þú getur líka kallað beint á hann með `omarchy-capture-webcam-resize small`, eða `reset` til að fara aftur í miðlungs.

## Texti, QR kóðar og litir

`Super + Ctrl + Print Screen` velur svæði og OCR-ar það á klippiborðið. Því er lýst almennilega í [Útdráttur texta og inntal](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ gerir sama bragð fyrir QR kóða. Veldu svæðið með kóðanum á, og afkóðaða gildið fer á klippiborðið. Hann leitar aðeins að QR kóðum — þétt skjáefni hefur það til að gefa falskar jákvæðar niðurstöður sem strikamerki annars. Gott að vita: afkóðaða gildið fer á klippiborðið og hvergi annars staðar. Það er ekki prentað út, það er ekki í tilkynningunni, og það er merkt sem viðkvæmt svo það festist ekki í [sögu klippiborðs](08-unified-clipboard-history.md). QR kóðar bera reglulega leyndarmál — `otpauth://` URI-ið á bak við uppsetningarkóða fyrir 2FA, til dæmis — og þú vilt ekki hafa það í annál. Að líma virkar samt alveg fínt.

`Super + Print Screen` (eða _Trigger > Capture > Color_) breytir bendlinum í litapípu. Smelltu á hvað sem er á skjánum og liturinn lendir á klippiborðinu. Ýttu aftur á flýtilykilinn til að hætta við án þess að velja.

## Umkóðun áður en þú deilir

4K skjáupptaka eða hrátt HEIC af símanum þínum er oft of stórt til að senda bara svona. `Super + Ctrl + .` (eða _Trigger > Transcode_) lagar það. Hann býður þér skráaveljara með óljósri leit yfir `~/Pictures` og `~/Videos` og spyr síðan um snið og stærð.

Myndir fara í jpg eða png í háu, miðlungs eða lágu, sem takmarka breiddina við 3160, 2160 og 1080 pixla. Myndbönd fara í mp4 eða hreyft gif í 4k, 1080p eða 720p. Umbreytta skráin er skrifuð við hlið frumskrárinnar með upplausninni í nafninu — `demo-1080p.mp4` — og slóðin er afrituð á klippiborðið sem skráar-URI, svo þú getir límt hana beint inn í forrit sem tekur við skrám sem sleppt er á það.

Hann virkar líka úr skipanalínunni, ef þú veist þegar hvað þú vilt: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Til er líka `omarchy transcode ascii`, sem breytir mynd í ASCII-list — það er aðallega fyrir [vörumerking](41-branding.md).

## Að senda hann eitthvert

Þegar þú ert kominn með skrána opnar `Super + Ctrl + S` Share-valmyndina og sendir hana á annað tæki á netinu þínu í gegnum LocalSend. Sjá [GUIs](22-guis.md) um það.
