# Bakgrunnar

Hvert þema fylgir með sitt eigið safn af bakgrunnum. Ýttu á `Super + Ctrl + W` til að velja á milli þeirra sem fylgja núverandi þema þínu. Þema sem hefur enga eigin bakgrunna fær einn sem er teiknaður út frá litunum sínum: Omarchy-merkið í áherslulit þemans á bakgrunnslit þess.

## Að bæta við þínum eigin

Aukabakgrunnar eru geymdir fyrir hvert þema, svo sá sem þú bætir við birtist aðeins með þemanu sem þú bættir honum við. Til að bæta við einum:

1. Farðu í _Útlit > Bakgrunnur > Setja inn_ í Omarchy-valmyndinni (`Super + Space`). Það opnar möppuna þar sem bakgrunnarnir fyrir núverandi þema þitt eru geymdir.
2. Ýttu á `Super + Shift + F` til að ræsa annan skráastjóra, finndu bakgrunninn þinn og afritaðu hann yfir.
3. Ýttu á `Super + Ctrl + W`, og hann er þá með í valkostunum.

Að bæta þínum eigin við þema sem hafði enga bakgrunna kemur í staðinn fyrir teiknaða merkjabakgrunninn.

Þú finnur risastórt safn af flottum, vandlega völdum bakgrunnum í [dharmx/walls](https://github.com/dharmx/walls).

## Myndbandsbakgrunnar

Bakgrunnar geta verið myndbönd jafnt sem kyrrmyndir. Slepptu `mp4`, `m4v`, `mov`, `webm`, `mkv` eða `avi` skrá í sömu möppu og hún birtist við hlið myndanna.

Myndbönd eru spiluð af OWE-veggfóðursvélinni. Hún afkóðar myndbandið einu sinni fyrir alla skjái, spilar hljóð þess í gegnum sjálfgefna hljóðúttakið og stöðvar spilun hvenær sem ekkert getur séð það. Myndbandsveggfóður kostar samt mun meiri orku en kyrrt veggfóður.

Lásskjárinn sýnir kyrran ramma úr myndbandsbakgrunni, á sama hátt og hann sýnir kyrran ramma úr hreyfðri GIF-mynd.

## Inngangar og lykkjur

Þema getur gefið kyrrum bakgrunni tvær tegundir fylgimyndbanda. Hvorugt þeirra birtist í bakgrunnsveljaranum.

| | Inngangur | Lykkja |
| --- | --- | --- |
| Hvað það er | Stutt myndband sem spilast einu sinni og snýr síðan aftur að kyrrmyndinni | Róleg útgáfa af sömu mynd sem heldur áfram að hreyfast, sýnd í stað kyrrmyndarinnar |
| Skrá fyrir `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Hvenær það spilast | Við ræsingu, þegar skipt er yfir í þema þar sem þessi bakgrunnur er valinn og þegar þessi bakgrunnur er valinn. Ekki þegar þema er endurnýjað. | Allan tímann, á eftir innganginum ef einhver er. Á rafhlöðu birtist kyrrmyndin í staðinn og lykkjan kemur aftur um leið og þú tengir tækið við rafmagn. |

Að velja _Útlit > Slökkva á hreyfimyndum_ slekkur bæði á inngöngum og lykkjum, og Omarchy gerir þetta sjálfgefið í sýndarvél. Til að slökkva aðeins á inngöngunum skaltu keyra `omarchy theme bg intro toggle`.
