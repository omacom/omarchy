# Tilkynningar

Tilkynningar birtast í efra hægra horni skjásins sem er í fókus. Þú getur líka fljótt skoðað dagsetningu og tíma, stöðu rafhlöðunnar og veðrið eins og það er núna með flýtilykilstilkynningum.

## Tilkynningar

Tilkynningar frá sama forriti eða vefsvæði staflast í bunka, svo spjallmikil Slack-rás ýtir ekki bilun í byggingu af skjánum. Haltu bendlinum yfir bunka til að breiða úr honum; ekkert nýtt rennur inn undir bendilinn á meðan þú ert að lesa. Smelltu á kort til að hoppa þangað sem það kom frá, hægrismelltu, miðjusmelltu eða ýttu á ✕ til að vísa því frá.

Kort bjóða það sem þau bera: _Afrita kóða_ fyrir staðfestingarkóða (sem er haldið utan [sögu klemmuspjalds](08-unified-clipboard-history.md) og hreinsaður eftir mínútu), auk hvaða hnappa sem forritið býður upp á. Tenglar í texta tilkynningar opnast þegar smellt er á þá.

`Super + ,` vísar nýjustu tilkynningunni frá, eða opnar það sem hún bendir á þegar hún býður upp á það, `Super + Alt + ,` vísar aðeins síðustu tilkynningunni frá, `Super + Shift + ,` vísar þeim öllum frá, og `Super + Shift + Alt + ,` opnar söguna. Til að nota þær án músar skaltu ýta á `Super + Ctrl + ,`. Nýjasta tilkynningin er valin og hnappar hennar númeraðir: ýttu á tölu til að nota einn, `Enter` til að smella á tilkynninguna, `↑` og `↓` til að færa þig á milli tilkynninga, `Delete` til að vísa einni frá, og `Esc` til að skila lyklaborðinu aftur. Hún sleppir líka takinu af sjálfri sér eftir nokkrar aðgerðalausar sekúndur.

Að þagga niður í tilkynningum heldur þeim aftur, nema staðfestingum frá Omarchy sjálfu, neyðarviðvörunum og staðfestingarkóðum, sem þú baðst um fyrir augnabliki síðan. Tilkynningum er haldið aftur á sama hátt á meðan gluggi er í fullum skjá á þeim skjá, svo leikur eða myndband verður ekki fyrir truflun. Settu síðustu nokkrar aftur á skjáinn, hvort sem þeim var haldið aftur eða ekki, með `Super + Shift + Alt + ,`. Sagan er geymd í einn dag.

## Flýtilykilstilkynningar

### Dagsetning og tími

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Veður

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Staðsetningin er greind út frá IP-tölunni þinni, sem er yfirleitt nógu nákvæmt, en ekki alltaf. Þú getur fest hana með `omarchy weather location --set Malibu`, eða verið nákvæmur um hana með því að bæta við hnitum: `omarchy weather location --set Malibu 34.0259,-118.7798`. Keyrðu `omarchy weather location` eitt og sér til að sjá hvar það heldur að þú sért, og `--clear` til að fara aftur í sjálfvirka greiningu.

Einingar fylgja landi festa staðarins þegar eitt er vistað, og þegar þú velur tillögu úr leit vistast land hennar fyrir þig. Frá CLI skaltu gefa upp tveggja stafa kóða: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` heldur Melbourne í °C í `en_US` lotu jafnvel þegar wttr.in er ekki tiltækt. Án vistaðs lands fylgja einingar landinu sem wttr.in gefur upp, síðan staðfærslu lotunnar.

### Rafhlaða

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
