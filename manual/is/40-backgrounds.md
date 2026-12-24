# Bakgrunnar

Hvert þema kemur með sitt eigið safn bakgrunna. Ýttu á `Super + Ctrl + W` til að velja á milli þeirra sem eru fyrir núverandi þemað þitt. Þema sem hefur enga bakgrunna sjálft fær einn sem er teiknaður út frá litum þess: Omarchy merkið í áherslulit þemans á bakgrunnslit þess.

## Að bæta við þínum eigin

Viðbótarbakgrunnar eru geymdir fyrir hvert þema, svo sá sem þú bætir við birtist aðeins með þemanu sem þú bættir honum við. Til að bæta einum við:

1. Farðu í _Install > Style > Background_ í Omarchy valmyndinni (`Super + Space`). Það opnar möppuna þar sem bakgrunnarnir fyrir núverandi þemað þitt eru geymdir.
2. Ýttu á `Super + Shift + F` til að ræsa annan skráastjóra, finndu bakgrunninn þinn og afritaðu hann yfir.
3. Ýttu á `Super + Ctrl + W`, og hann er með í valkostunum.

Að bæta þínum eigin við þema sem hafði engan kemur í stað teiknaða merkibakgrunnsins.

Þú finnur risastórt safn flottra, vandlega valinna bakgrunna í [dharmx/walls](https://github.com/dharmx/walls).

## Myndbandsbakgrunnar

Bakgrunnar geta verið myndbönd jafnt sem kyrrmyndir. Slepptu `mp4`, `m4v`, `mov`, `webm`, `mkv` eða `avi` skrá í sömu möppu og hún birtist við hlið myndanna.

Myndbönd eru spiluð af OWE bakgrunnsvélinni. Hún afkóðar myndbandið einu sinni fyrir alla skjái, spilar hljóðið þess í gegnum sjálfgefna hljóðúttakið og stöðvar spilun hvenær sem ekkert getur séð það. Myndbandsbakgrunnur notar samt mun meiri orku en kyrr bakgrunnur.

Lásskjárinn sýnir kyrran ramma úr myndbandsbakgrunni, á sama hátt og hann sýnir kyrran ramma úr hreyfanlegu GIF.

## Inngangar og lykkjur

Þema getur gefið kyrrum bakgrunni tvær tegundir fylgimyndbanda. Hvorugt þeirra birtist í bakgrunnsveljaranum.

|  | Inngangur | Lykkja |
| --- | --- | --- |
| Hvað það er | Stutt myndband sem spilast einu sinni og fer síðan aftur í kyrrmyndina | Róleg útgáfa af sömu mynd sem heldur áfram að hreyfast, sýnd í stað kyrrmyndarinnar |
| Skrá fyrir `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Hvenær það spilast | Við ræsingu, þegar skipt er yfir í þema þar sem sá bakgrunnur er valinn, og þegar sá bakgrunnur er valinn. Ekki þegar þema er endurnýjað. | Allan tímann, á eftir innganginum ef hann er til staðar. Á rafhlöðu birtist kyrrmyndin í staðinn, og lykkjan kemur aftur um leið og þú stingur í samband. |

Að velja _Appearance > Animations Off_ slekkur á bæði inngöngum og lykkjum, og Omarchy gerir þetta sjálfgefið í sýndarvél. Til að slökkva aðeins á inngöngunum skaltu keyra `omarchy theme bg intro toggle`.
