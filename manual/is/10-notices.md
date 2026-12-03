# Tilkynningar

Tilkynningar lenda í efra hægra horni skjásins sem er í fókus. Þú getur líka fengið fljótlegan aðgang að dagsetningu og tíma, stöðu rafhlöðu og núverandi veðri með flýtilyklatilkynningum.

## Tilkynningar

Tilkynningar frá sama forriti eða vefsvæði staflast í bunka, þannig að spjallþrungin Slack-rás ýtir ekki byggingarbiluninni þinni af skjánum. Haltu bendlinum yfir bunka til að fletta honum út; ekkert nýtt rennur inn undir bendilinn á meðan þú ert að lesa. Smelltu á kort til að hoppa þangað sem það kom frá, hægrismelltu, miðsmelltu eða ýttu á ✕ til að henda því.

Kort bjóða upp á það sem þau bera: _Afrita kóða_ fyrir staðfestingarkóða (geymdir utan [sögu klippiborðs](08-unified-clipboard-history.md) og hreinsaðir eftir mínútu), auk allra hnappa sem forritið býður upp á. Tenglar í texta tilkynningar opnast þegar smellt er á þá.

`Super + ,` hendir nýjustu tilkynningunni, eða opnar það sem hún bendir á þegar hún býður upp á það, `Super + Alt + ,` hendir aðeins síðustu tilkynningunni, `Super + Shift + ,` hendir þeim öllum og `Super + Shift + Alt + ,` opnar söguna. Til að nota þær án músar skaltu ýta á `Super + Ctrl + ,`. Nýjasta tilkynningin er valin og hnappar hennar númeraðir: ýttu á tölu til að nota einn, `Enter` til að smella á tilkynninguna, `↑` og `↓` til að hreyfa þig á milli tilkynninga, `Delete` til að henda einni og `Esc` til að skila lyklaborðinu aftur. Það sleppir líka takinu af sjálfu sér eftir nokkrar sekúndur í aðgerðaleysi.

Að þagga niður í tilkynningum heldur þeim til baka, nema eigin staðfestingum Omarchy, neyðarviðvörunum og staðfestingarkóðum, sem þú baðst um fyrir augnabliki síðan. Settu síðustu tilkynningarnar aftur á skjáinn, hvort sem þeim var haldið til baka eða ekki, með `Super + Shift + Alt + ,`. Sagan er geymd í einn dag.

## Flýtilyklatilkynningar

### Dagsetning og tími

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Veður

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Staðsetningin er greind út frá IP-tölunni þinni, sem er yfirleitt nógu nálægt lagi, en ekki alltaf. Þú getur fest hana með `omarchy weather location --set Malibu`, eða verið nákvæmur með því að bæta við hnitum: `omarchy weather location --set Malibu 34.0259,-118.7798`. Keyrðu `omarchy weather location` eitt og sér til að sjá hvar það heldur að þú sért, og `--clear` til að fara aftur í sjálfvirka greiningu.

Einingar fylgja landi fasta staðarins þegar eitt er vistað, og að velja leitartillögu vistar land hennar fyrir þig. Frá CLI skaltu gefa upp tveggja stafa kóða: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` heldur Melbourne í °C í `en_US` lotu jafnvel þegar wttr.in er ekki tiltækt. Án vistaðs lands fylgja einingar landinu sem wttr.in greinir frá, síðan staðfærslu lotunnar.

### Rafhlaða

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
