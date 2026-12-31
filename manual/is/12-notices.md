# Tilkynningar og skynditilkynningar

Tilkynningar frá forritum og frá Omarchy sjálfu lenda í efra hægra horni skjásins sem er í fókus, nema þemað þitt setji þær annað. Skynditilkynningar eru tilkynningar sem þú biður um með flýtilykli: dagsetning og tími, staða rafhlöðu og veðrið núna.

## Tilkynningar

Tilkynningar frá sama forriti eða vefsvæði staflast í bunka, svo spjallmikið Slack-rás ýtir ekki bilun í smíði þinni af skjánum. Haltu bendlinum yfir bunka til að fletta honum út; ekkert nýtt rennur inn undir bendilinn á meðan þú ert að lesa. Smelltu á kort til að hoppa þangað sem það kom frá. Hægri-smelltu, smelltu með miðhnappi eða ýttu á ✕ til að henda því.

Kort bjóða upp á það sem þau bera: _Afrita kóða_ fyrir staðfestingarkóða (haldið utan [sögu klemmuspjalds](11-unified-clipboard-history.md) og hreinsað eftir mínútu), auk allra hnappa sem forritið býður upp á. Tenglar í texta tilkynningar opnast þegar smellt er á þá.

### Flýtilyklar fyrir tilkynningar

| Flýtilykill | Virkni |
| --- | --- |
| `Super + ,` | Henda nýjustu tilkynningunni, eða opna það sem hún bendir á þegar hún býður upp á það |
| `Super + Alt + ,` | Henda aðeins þeirri síðustu |
| `Super + Shift + ,` | Henda þeim öllum |
| `Super + Shift + Alt + ,` | Opna söguna |
| `Super + Ctrl + ,` | Stjórna tilkynningum með lyklaborðinu |
| `Super + Ctrl + Alt + ,` | Þagga tilkynningar, eða hætta að þagga þær |

`Super + Ctrl + ,` gerir þér kleift að nota tilkynningar án músar. Nýjasta tilkynningin er valin og hnappar hennar númeraðir: ýttu á tölu til að nota einn, `Return` til að smella á tilkynninguna, `↑` og `↓` til að fara á milli tilkynninga, `Delete` til að henda einni og `Esc` til að skila lyklaborðinu. Hún sleppir líka sjálf eftir nokkrar sekúndur í aðgerðaleysi.

### Að þagga tilkynningar

`Super + Ctrl + Alt + ,` þaggar tilkynningar (ekki trufla). Ekkert sprettur upp á meðan það er virkt og yfirstrikaða bjölluvísirinn situr í efstu stikunni til að minna þig á af hverju skjáborðið er orðið hljótt. Það er líka undir _Trigger > Toggle_ í Omarchy-valmyndinni, með hinum [rofum](16-toggles-idle-screensaver.md).

Þrjár tegundir skilaboða komast samt í gegn: eigin staðfestingar Omarchy fyrir eitthvað sem þú varst að gera ("Þema breytt", "Skjámynd vistuð"), mikilvægar viðvaranir sendar frá skipanalínunni og staðfestingarkóðar. Spjallforrit sem merkja allt sem mikilvægt til að þvinga sig fram fyrir þig eiga ekki rétt á því.

Tilkynningum er haldið eftir á sama hátt á meðan gluggi er í fullum skjá á þeim skjá, svo leikur eða myndband verður ekki truflað.

Ekkert tapast þó. Settu síðustu nokkrar aftur á skjáinn, hvort sem þeim var haldið eftir eða ekki, með `Super + Shift + Alt + ,`. Saga er geymd í einn dag.

## Skynditilkynningar með flýtilykli

### Dagsetning og tími

`Super + Ctrl + Alt + T`

![Skynditilkynning sem sýnir dag, tíma, dagsetningu og vikunúmer](images/notice-datetime.webp)

### Veður

`Super + Ctrl + Alt + W`

![Veðurskynditilkynning með núverandi hitastigi, vindi, raka og þriggja daga spá](images/notice-weather.webp)

Staðsetningin er greind út frá IP-tölu þinni, sem er yfirleitt nógu nálægt, en ekki alltaf. Þú getur fest hana með `omarchy weather location --set Malibu`, eða verið nákvæmur með því að bæta við hnitum: `omarchy weather location --set Malibu 34.0259,-118.7798`. Keyrðu `omarchy weather location` eitt og sér til að sjá hvar það heldur að þú sért, og `--clear` til að fara aftur í sjálfvirka greiningu.

Einingar (°C eða °F) fylgja landi fasta staðarins þegar eitt er vistað, og að velja leitartillögu vistar landið hennar fyrir þig. Frá útstöðinni skaltu gefa upp tveggja stafa landskóða: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` heldur Melbourne í °C jafnvel þegar kerfistungumálið þitt er bandarísk enska. Án vistaðs lands fylgja einingar landinu sem veðurþjónustan tilkynnir, síðan tungumáli og sniðum kerfisins þíns.

### Rafhlaða

`Super + Ctrl + Alt + B`

![Skynditilkynning sem sýnir prósentu rafhlöðu, tíma að fullri hleðslu og orkunotkun](images/notice-battery.webp)
