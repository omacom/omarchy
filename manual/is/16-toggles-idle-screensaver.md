# Skiptirofar, aðgerðaleysi og skjáhvílan

Margt af því sem þú breytir dag frá degi er í raun ekki stilling. Það er hamur sem þú kveikir á í klukkutíma og slekkur svo aftur á: næturljós á meðan þú vinnur fram eftir, ekki trufla á meðan þú ert með kynningu, halda vakandi á meðan þú horfir á eitthvað. Omarchy kallar þá skiptirofa, og þeir virka allir eins: flýtilykill, valmyndaratriði og skipun, allt að ýta á sama rofann.

Þessi kafli fjallar líka um hvað gerist þegar þú ferð frá: skjáhvílan, læsingin við aðgerðaleysi og læsiskjárinn.

### Skiptirofavalmyndin

`Super + Ctrl + O` opnar _Kveikja > Skiptirofi_ beint, eða þú getur gengið þangað úr Omarchy valmyndinni (`Super + Space`). Rofar fyrir það hvernig skrifborðið lítur út sitja við hliðina á henni, undir _Útlit_.

Úr skelinni eru sömu rofarnir `omarchy toggle <thing>`. Keyrðu `omarchy toggle` eitt og sér til að sjá allan hópinn.

| Skiptirofi | Flýtilykill | Skipun |
| ------ | ------ | ------- |
| Næturljós | — | `omarchy toggle nightlight` |
| Þagga tilkynningar | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Halda vakandi (engin læsing við aðgerðaleysi) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Hrunskráning | — | `omarchy toggle crash-capture` |
| Skjáhvíla | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) samstilling þema | — | `omarchy toggle theme sync` |
| Efri stika | `Super + Shift + Space` | `omarchy toggle bar` |
| Skrifborð í fullum skjá (engin stika, engin bil) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Hreyfingar, móða og skuggar | — | `omarchy toggle animations` |
| Snertiplata | `Touchpad Toggle` takki | `omarchy device touchpad` |
| Snertiskjár | — | `omarchy device touchscreen` |
| Svæfa | — | `omarchy toggle suspend` |
| Blönduð GPU | — | `omarchy device gpu hybrid` |

Snertiplatan, snertiskjárinn og rofinn fyrir blandaða GPU eru undir _Kveikja > Vélbúnaður_ (`Super + Ctrl + H`) frekar en undir Skiptirofi, þar sem þeir birtast aðeins þegar þú ert í raun með þann vélbúnað. Snertiplata eða snertiskjár sem þú slekkur á helst slökkt eftir endurræsingu.

_Útlit_ geymir efri stikuna (undir _Valmyndastika_) og hreyfingar, auk nokkurra hluta sem eru ekki `omarchy toggle` skipanir en hegða sér eins: prósenta rafhlöðu í efri stikunni, sjálfgefið skipulag vinnusvæðis, og undir _Gluggar_, bil milli glugga (`Super + Shift + Backspace`) og ferkantað hlutfall fyrir einn glugga (`Super + Ctrl + Backspace`).

Þegar skrifborðið hefur enga GPU til að teikna með og þarf að teikna á CPU í staðinn, eins og á Mac-tölvum þar sem GPU er ekki enn studd, í flestum sýndarvélum, eða þegar grafíkrekling tekst ekki að hlaða, slekkur Omarchy á hreyfingum, móðu og skuggum fyrir þá lotu og lætur þig vita einu sinni með tilkynningu. _Útlit > Hreyfingar á_ kveikir á þeim aftur, og Omarchy man það líka fyrir síðari lotur.

Til að athuga skiptirofa úr forskrift, notaðu `omarchy toggle enabled`, sem svarar með útgöngukóða sínum:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Flestir skiptirofar eru fánaskrá undir `~/.local/state/omarchy/toggles/`. Fánarnir eru nefndir eftir slökktu ástandi (`screensaver-off`, `suspend-off`, `bar-off`), svo tilvist þeirra þýðir að eiginleikinn er óvirkur.

### Vísar í efri stikunni

Þegar hamur er virkur færðu lítið tákn í miðri efri stikunni við hliðina á klukkunni. Smelltu á það til að slökkva aftur á hamnum. Sjá [vísa](09-the-top-bar.md#indicators) fyrir hvað hver og einn þýðir og hvernig á að hafa þá alltaf sýnilega.

### Næturljós

Næturljós hitar skjáinn upp í 4000K, og ef þú notar rofann aftur fer hann aftur í 6500K. Kveiktu og slökktu í skiptirofavalmyndinni (`Super + Ctrl + O`) eða með `omarchy toggle nightlight`. Það er knúið af forriti sem heitir hyprsunset, sem skiptirofinn ræsir fyrir þig ef það er ekki þegar í gangi.

Sjálfgefið helst skjárinn óbreyttur þangað til þú biður um hlýju. Ef þú vilt frekar að hann skipti eftir klukkunni, opnaðu _Uppsetning > Stillingar > Hyprsunset_ og skiptu prófílnum út fyrir tímaprófíl:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ræstu svo hyprsunset við innskráningu með því að bæta `o.launch_on_start("hyprsunset")` við `~/.config/hypr/autostart.lua`. 4000K/6500K parið sem rofinn notar er fast, svo _Uppsetning > Stillingar > Hyprsunset_ er líka staðurinn þangað sem þú ferð ef þú vilt annað hitastig.

### Ekki trufla

`Super + Ctrl + Alt + ,` þaggar tilkynningar, og táknið með yfirstrikaðri bjöllu situr í efri stikunni á meðan það er virkt. Ekkert tapast: þögguðum tilkynningum er haldið eftir, og `Super + Shift + Alt + ,` setur síðustu nokkrar aftur á skjáinn. Sjá [að þagga tilkynningar](12-notices.md#silencing-notifications) fyrir hvað kemst enn í gegn.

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

Báðar tölurnar eru sekúndur taldar frá því aðgerðaleysi hófst, ekki hvor frá annarri. Svo með sjálfgefnu gildunum tekur læsiskjárinn yfir eftir fimm mínútur, hvort sem skjáhvílan keyrði eða ekki. Vistaðu skrána og skelin sækir nýju tímasetningarnar strax.

Ef þú vísar skjáhvílunni frá áður en læsingarfresturinn rennur út telst það sem virkni og læsingunni sem beið er aflýst. Þú læsist ekki úti fyrir það að líta á vélina þína.

Til að hætta alveg að læsa við aðgerðaleysi kveikir `Super + Ctrl + I` (eða `omarchy toggle idle`) á að halda vakandi, og kaffibollatáknið birtist í efri stikunni. Það er sá sem á að ýta á fyrir langa kynningu eða byggingu sem þú vilt fylgjast með. Ýttu á hann aftur til að fara aftur í eðlilegt ástand. `omarchy toggle idle status` prentar núverandi ástand sem JSON ef þú þarft á því að halda úr forskrift.

Þetta fjallar um læsingu og skjáhvíluna, ekki afl. Svæfing og dvala hafa sína eigin uppsetningu í [kerfissvefn](37-system-sleep.md).

### Skjáhvílan

Skjáhvíla Omarchy er ASCII-list sem keyrir í gegnum handahófskennd textaáhrif, eitt tilvik á hvern skjá. Sérhver lykill, smellur, skrun eða hreyfing músar lokar henni.

Þú getur ræst hana eftir þörfum úr _Kerfi > Skjáhvíla_ (`Super + Esc` opnar Kerfi valmyndina), sem þvingar hana upp jafnvel þótt þú hafir slökkt á skjáhvílu við aðgerðaleysi. Sjálfgefið hefur hún engan eigin flýtilykil.

`omarchy toggle screensaver` er það sem slekkur á þeirri við aðgerðaleysi, ef þú vilt frekar fara beint úr vinnu í læst ástand.

Merkið sem hún teiknar er þitt að breyta, undir _Útlit > Vörumerki > Skjáhvíla_. Hladdu upp png eða svg og Omarchy breytir því í ASCII. Sjá [vörumerki](42-branding.md).

Sú heitir Terminal Effects, og hún er sjálfgefin, en hún er ekki sú eina. Veldu _Medusa_ undir _Útlit > Skjáhvíla_ fyrir hálfgagnsæjar marglyttur sem synda í átt að ljósinu, í litum þemans þíns. Að velja eina sýnir hana strax.

_Setja upp_ fyrir neðan listann bætir við einni úr git geymslu (`omarchy screensaver install <url>`), og _Uppfæra_ og _Fjarlægja_ birtast þegar þú átt einhverjar eigin. Eða láttu agentinn þinn búa til eina frá grunni: biddu um fljúgandi brauðristar, stjörnuhimin, eða hvað sem þú manst eftir með hlýju, og færnin omarchy-make-screensaver tekur við þaðan. Skjáhvíla sem einhver annar bjó til er kóði sem keyrir á vélinni þinni, eins og [viðbót](46-shell-plugins.md), svo settu aðeins upp frá fólki sem þú treystir. Á vél án GPU til að teikna með, eins og flestar sýndarvélar, sýnir Omarchy Terminal Effects sama hvað þú valdir.

### Læsiskjárinn

`Super + Ctrl + L` læsir vélinni. Það keyrir læsiskjáinn úr Omarchy skelinni, gerir skjáinn auðan, endurstillir lyklaborðsuppsetninguna þína á þá fyrstu svo þú sért ekki að slá inn lykilorðið þitt í röngu stafrófi, og, ef þú ert með það í gangi, læsir 1Password á leiðinni út.

Læsiskjárinn tekur lykilorð, og hann tekur líka fingrafar þegar þú hefur sett eitt upp. Það, og aðrar leiðir til að auðkenna, er fjallað um í [vélbúnaðarauðkenningu](38-hardware-authentication.md).

`omarchy lock screen layout` velur hvernig hann lítur út: `field` fyrir lykilorðareitinn einan, `clock` fyrir stóra klukku yfir honum, `corner` fyrir litla klukku í horninu, eða `splash` fyrir sama skjáinn og aflæsir drifinu þínu. `omarchy lock screen blur off` lætur veggfóðrið haldast skarpt, og `omarchy-shell lock preview` sýnir útkomuna án þess að læsa. Sum þemu koma með sinn eigin læsiskjá, og þinn kemur aftur þegar þú skiptir yfir í næsta þema. Ef þú velur annað útlit fram yfir hann fer `omarchy lock screen layout theme` aftur í útlit þemans.
