# Rofar, aðgerðaleysi og skjáhvílan

Mikið af því sem þú breytir dag frá degi er í raun ekki stilling. Það er hamur sem þú kveikir á í klukkustund og slekkur svo á aftur: næturljós þegar þú vinnur seint, ekki trufla þegar þú ert með kynningu, halda vöku þegar þú horfir á eitthvað. Omarchy kallar þá rofa, og þeir virka allir eins: flýtilykill, valmyndaratriði og skipun, allt að ýta á sama rofann.

Þessi kafli fjallar líka um það sem gerist þegar þú stígur í burtu: skjáhvíluna, læsingu við aðgerðaleysi og læsiskjáinn.

### Rofavalmyndin

`Super + Ctrl + O` opnar _Kveikjur > Rofi_ beint, eða þú getur farið þangað úr Omarchy-valmyndinni (`Super + Space`). Rofar fyrir útlit skrifborðsins sitja við hliðina á henni, undir _Útlit_.

Frá skipanalínunni eru sömu rofarnir `omarchy toggle <thing>`. Keyrðu `omarchy toggle` eitt og sér til að sjá allan hópinn.

| Rofi | Flýtilykill | Skipun |
| ------ | ------ | ------- |
| Næturljós | — | `omarchy toggle nightlight` |
| Þagga tilkynningar | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Halda vöku (engin læsing við aðgerðaleysi) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Hrunskráning | — | `omarchy toggle crash-capture` |
| Skjáhvíla | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) samstilling þema | — | `omarchy toggle theme sync` |
| Efsta stika | `Super + Shift + Space` | `omarchy toggle bar` |
| Skrifborð í fullum skjá (engin stika, engin bil) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Hreyfingar, móða og skuggar | — | `omarchy toggle animations` |
| Snertiflötur | `Touchpad Toggle` lykill | `omarchy device touchpad` |
| Snertiskjár | — | `omarchy device touchscreen` |
| Svefn | — | `omarchy toggle suspend` |
| Blönduð GPU | — | `omarchy device gpu hybrid` |

Snertiflöturinn, snertiskjárinn og rofinn fyrir blönduðu GPU-inn eru undir _Kveikjur > Vélbúnaður_ (`Super + Ctrl + H`) frekar en undir Rofi, þar sem þeir birtast aðeins þegar þú ert í raun með þann vélbúnað. Snertiflötur eða snertiskjár sem þú slekkur á helst slökktur eftir endurræsingu.

_Útlit_ geymir efstu stikuna (undir _Valmyndarstika_) og hreyfingar, auk nokkurra hluta sem eru ekki `omarchy toggle` skipanir en hegða sér eins: prósenta rafhlöðu í efstu stikunni, sjálfgefið skipulag vinnusvæða og, undir _Gluggar_, bil milli glugga (`Super + Shift + Backspace`) og ferningslaga hlutfall fyrir 1 glugga (`Super + Ctrl + Backspace`).

Þegar skrifborðið hefur enga GPU til að teikna með og þarf að teikna á CPU í staðinn, eins og á Mac-tölvum þar sem GPU-inn er ekki studdur ennþá, í flestum sýndarvélum, eða þegar grafíkreklinn nær ekki að hlaðast inn, slekkur Omarchy á hreyfingum, móðu og skuggum fyrir þá lotu og lætur þig vita einu sinni með tilkynningu. _Útlit > Hreyfingar á_ kveikir á þeim aftur, og Omarchy man það líka fyrir síðari lotur.

Til að athuga rofa úr forskrift, notaðu `omarchy toggle enabled`, sem svarar með útgangskóðanum sínum:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Flestir rofar eru merkjaskrá undir `~/.local/state/omarchy/toggles/`. Merkin heita eftir slökktu ástandinu (`screensaver-off`, `suspend-off`, `bar-off`), svo tilvist þeirra þýðir að eiginleikinn er óvirkur.

### Vísar í efstu stikunni

Þegar hamur er á, færðu lítið tákn í miðri efstu stikunni við hliðina á klukkunni. Smelltu á það til að slökkva á hamnum aftur. Sjá [vísa](09-the-top-bar.md#indicators) um hvað hver og einn þýðir og hvernig á að hafa þá alltaf sýnilega.

### Næturljós

Næturljós hitar skjáinn í 4000K, og með því að víxla því aftur fer hann aftur í 6500K. Víxlaðu því úr rofavalmyndinni (`Super + Ctrl + O`) eða með `omarchy toggle nightlight`. Það er knúið af forriti sem heitir hyprsunset, sem rofinn ræsir fyrir þig ef það er ekki þegar í gangi.

Sjálfgefið helst skjárinn ósnertur þar til þú biður um hlýju. Ef þú vilt frekar að hann skipti eftir klukkunni, opnaðu _Uppsetning > Stillingar > Hyprsunset_ og skiptu prófílnum út fyrir tímaprófíl:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ræstu svo hyprsunset við innskráningu með því að bæta `o.launch_on_start("hyprsunset")` við `~/.config/hypr/autostart.lua`. 4000K/6500K parið sem rofinn notar er fast, svo _Uppsetning > Stillingar > Hyprsunset_ er líka þangað sem þú ferð ef þú vilt annað hitastig.

### Ekki trufla

`Super + Ctrl + Alt + ,` þaggar tilkynningar, og táknið með yfirstrikaða bjöllu situr í efstu stikunni á meðan það er á. Ekkert tapast: þaggaðar tilkynningar eru haldnar til baka, og `Super + Shift + Alt + ,` setur síðustu nokkrar aftur á skjáinn. Sjá [þöggun tilkynninga](12-notices.md#silencing-notifications) um hvað kemst ennþá í gegn.

### Aðgerðaleysi

Þegar þú hættir að nota vélina byrjar skjáhvílan eftir tvær og hálfa mínútu og skjárinn læsist eftir fimm. Tímasetningarnar eru `idle` blokk á efsta stigi í `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Báðar tölurnar eru sekúndur taldar frá augnablikinu þegar þú varðst aðgerðalaus, ekki hvor frá annarri. Svo með sjálfgefnum stillingum tekur læsiskjárinn við eftir fimm mínútur, hvort sem skjáhvílan keyrði eða ekki. Vistaðu skrána og skelin tekur upp nýju tímasetningarnar strax.

Ef þú vísar skjáhvílunni burt áður en læsingarfresturinn rennur út, telst það sem virkni og læsingin sem beið er aflýst. Þú læsist ekki úti fyrir að líta einu sinni á vélina þína.

Til að hætta alveg að læsa við aðgerðaleysi kveikir `Super + Ctrl + I` (eða `omarchy toggle idle`) á að halda vöku, og kaffibollatáknið birtist í efstu stikunni. Það er sá sem á að slá á fyrir langa kynningu eða byggingu sem þú vilt fylgjast með. Sláðu á hann aftur til að fara aftur í eðlilegt ástand. `omarchy toggle idle status` prentar núverandi ástand sem JSON ef þú þarft það úr forskrift.

Þetta snýst um læsingu og skjáhvíluna, ekki afl. Svefn og dvali hafa sína eigin uppsetningu í [svefn kerfisins](37-system-sleep.md).

### Skjáhvílan

Skjáhvíla Omarchy er ASCII-list sem keyrir í gegnum handahófskennd textaáhrif, eitt tilvik á hvern skjá. Sérhver lykill, smellur, skrun eða hreyfing músar lokar henni.

Þú getur ræst hana eftir þörfum úr _Kerfi > Skjáhvíla_ (`Super + Esc` opnar Kerfi-valmyndina), sem þvingar hana upp jafnvel þótt þú hafir slökkt á skjáhvílunni við aðgerðaleysi. Hún hefur engan eigin flýtilykil sjálfgefið.

`omarchy toggle screensaver` er það sem slekkur á þeirri við aðgerðaleysi, ef þú vilt frekar fara beint úr vinnu í læst ástand.

Merkið sem hún teiknar er þitt til að breyta, undir _Útlit > Vörumerki > Skjáhvíla_. Hladdu upp png eða svg og Omarchy breytir því í ASCII. Sjá [vörumerki](42-branding.md).

Sú heitir Terminal Effects, og hún er sjálfgefin, en hún er ekki sú eina. Veldu _Medusa_ undir _Útlit > Skjáhvíla_ fyrir hálfgagnsæjar marglittur sem synda í átt að ljósinu, í litum þemans þíns. Að velja eina sýnir hana strax.

_Setja upp_ fyrir neðan listann bætir við einni úr git-geymslu (`omarchy screensaver install <url>`), og _Uppfæra_ og _Fjarlægja_ birtast þegar þú átt nokkrar eigin. Eða láttu umboðsmanninn þinn búa til eina frá grunni: biddu um fljúgandi brauðristar, stjörnuhimin eða það sem þú manst eftir með hlýju, og omarchy-make-screensaver færnin tekur við þaðan. Skjáhvíla sem einhver annar bjó til er kóði sem keyrir á vélinni þinni, eins og [viðbót](46-shell-plugins.md), svo settu aðeins upp frá fólki sem þú treystir. Á vél án GPU til að teikna með, eins og flestar sýndarvélar, sýnir Omarchy Terminal Effects sama hvað þú valdir.

### Læsiskjárinn

`Super + Ctrl + L` læsir vélinni. Það keyrir læsiskjáinn úr Omarchy-skelinni, slekkur á skjánum, endurstillir lyklaborðsuppsetninguna þína á þá fyrstu svo þú sért ekki að slá inn lykilorðið þitt í röngu stafrófi, og, ef þú ert með það í gangi, læsir 1Password á leiðinni út.

Læsiskjárinn tekur lykilorð, og hann tekur líka fingrafar þegar þú hefur sett eitt upp. Það, og hinar leiðirnar til að auðkenna þig, er fjallað um í [auðkenning með vélbúnaði](38-hardware-authentication.md).
