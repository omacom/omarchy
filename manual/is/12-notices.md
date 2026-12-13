# Tilkynningar og sértilkynningar

Tilkynningar frá forritum og frá Omarchy sjálfu birtast í efra hægra horni skjásins sem er í fókus. Sértilkynningar eru tilkynningar sem þú biður um með flýtilykli: dagsetning og tími, staða rafhlöðu og veðrið núna.

## Tilkynningar

Tilkynningar frá sama forriti eða vefsíðu raðast í stokk, svo fjölræðin Slack-rás ýtir ekki bilun í byggingu þinni út af skjánum. Haltu bendlinum yfir stokki til að breiða úr honum; ekkert nýtt rennur inn undir bendilinn á meðan þú ert að lesa. Smelltu á kort til að hoppa þangað sem það kom frá. Hægrismelltu, miðsmelltu eða smelltu á ✕ til að vísa því frá.

Kort bjóða upp á það sem þau bera: _Afrita kóða_ fyrir staðfestingarkóða (haldið utan [sögu klippiborðs](11-unified-clipboard-history.md) og hreinsað eftir mínútu), ásamt öllum hnöppum sem forritið býður upp á. Tenglar í texta tilkynningar opnast þegar smellt er á þá.

### Flýtilyklar fyrir tilkynningar

| Flýtilykill | Virkni |
| --- | --- |
| `Super + ,` | Vísa nýjustu tilkynningunni frá, eða opna það sem hún bendir á þegar hún býður upp á það |
| `Super + Alt + ,` | Vísa aðeins síðustu tilkynningunni frá |
| `Super + Shift + ,` | Vísa þeim öllum frá |
| `Super + Shift + Alt + ,` | Opna söguna |
| `Super + Ctrl + ,` | Stjórna tilkynningum með lyklaborðinu |
| `Super + Ctrl + Alt + ,` | Þagga tilkynningar, eða hætta að þagga þær |

`Super + Ctrl + ,` gerir þér kleift að nota tilkynningar án músar. Nýjasta tilkynningin er valin og hnappar hennar númeraðir: ýttu á tölu til að nota einn, `Return` til að smella á tilkynninguna, `↑` og `↓` til að færa þig á milli tilkynninga, `Delete` til að vísa einni frá og `Esc` til að skila lyklaborðinu aftur. Það sleppir líka takinu af sjálfu sér eftir nokkrar sekúndur án virkni.

### Að þagga tilkynningar

`Super + Ctrl + Alt + ,` þaggar tilkynningar (ekki trufla). Ekkert birtist á meðan það er virkt og táknið með yfirstrikaða bjöllu situr í efri stikunni til að minna þig á hvers vegna skjáborðið er orðið hljótt. Það er líka undir _Trigger > Toggle_ í Omarchy-valmyndinni, með hinum [rofum](16-toggles-idle-screensaver.md).

Þrjár tegundir skilaboða komast samt í gegn: staðfestingar frá Omarchy sjálfu fyrir eitthvað sem þú varst að gera („Þema breyttist“, „Skjámynd vistuð“), mikilvægar viðvaranir sendar frá skipanalínunni og staðfestingarkóðar. Spjallforrit sem merkja allt sem mikilvægt til að þvinga sig fram fyrir þig eiga ekki rétt á því.

Tilkynningar eru haldnar aftur á sama hátt á meðan gluggi er í heilskjá á þeim skjá, svo leikur eða myndband verður ekki fyrir truflun.

Ekkert glatast þó. Settu síðustu nokkrar aftur á skjáinn, hvort sem þeim var haldið aftur eða ekki, með `Super + Shift + Alt + ,`. Saga er geymd í einn dag.

## Sértilkynningar með flýtilykli

### Dagsetning og tími

`Super + Ctrl + Alt + T`

![Tilkynning sem sýnir dag, tíma, dagsetningu og vikunúmer](images/notice-datetime.webp)

### Veður

`Super + Ctrl + Alt + W`

![Veðurtilkynning með núverandi hitastigi, vindi, rakastigi og þriggja daga spá](images/notice-weather.webp)

Staðsetningin er greind út frá IP-tölu þinni, sem er yfirleitt nógu nálægt, en ekki alltaf. Þú getur fest hana með `omarchy weather location --set Malibu`, eða verið nákvæmur um hana með því að bæta við hnitum: `omarchy weather location --set Malibu 34.0259,-118.7798`. Keyrðu `omarchy weather location` eitt og sér til að sjá hvar hún heldur að þú sért, og `--clear` til að fara aftur í sjálfvirka greiningu.

Einingar (°C eða °F) fylgja landi fastrar staðsetningar þegar ein er vistuð, og þegar þú velur leitartillögu vistast land hennar fyrir þig. Frá útstöðinni skaltu gefa upp tveggja stafa landskóða: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` heldur Melbourne í °C jafnvel þegar kerfistungumálið þitt er bandarísk enska. Án vistaðs lands fylgja einingar landinu sem veðurþjónustan gefur upp, síðan tungumáli og sniðum kerfisins þíns.

### Rafhlaða

`Super + Ctrl + Alt + B`

![Tilkynning sem sýnir prósentu rafhlöðu, tíma þar til hún er full og aflnotkun](images/notice-battery.webp)
