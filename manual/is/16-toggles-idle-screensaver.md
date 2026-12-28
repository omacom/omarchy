# Víxlar, aðgerðaleysi og skjásparinn

Margt af því sem þú breytir frá degi til dags er í raun ekki stilling. Þetta er hamur sem þú kveikir á í klukkutíma og slekkur svo aftur á: næturljós á meðan þú vinnur seint, ekki trufla á meðan þú ert með kynningu, halda vakandi á meðan þú horfir á eitthvað. Omarchy kallar þetta víxla og þeir virka allir eins: flýtilykill, valmyndarfærsla og skipun, allt að hitta sama rofann.

Þessi kafli fjallar líka um hvað gerist þegar þú stígur frá: skjásparann, læsinguna við aðgerðaleysi og lásskjáinn.

### Víxlavalmyndin

`Super + Ctrl + O` opnar _Trigger > Toggle_ beint, eða þú getur gengið þangað úr Omarchy-valmyndinni (`Super + Space`). Rofar fyrir það hvernig skjáborðið lítur út eru við hliðina á því, undir _Appearance_.

Úr skipanalínunni eru sömu rofarnir `omarchy toggle <thing>`. Keyrðu `omarchy toggle` eitt og sér til að sjá allan hópinn.

| Víxl | Flýtilykill | Skipun |
| ------ | ------ | ------- |
| Næturljós | — | `omarchy toggle nightlight` |
| Þagga tilkynningar | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Halda vakandi (engin læsing við aðgerðaleysi) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Upptaka á hruni | — | `omarchy toggle crash-capture` |
| Skjáspari | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) samstilling þema | — | `omarchy toggle theme sync` |
| Efri stika | `Super + Shift + Space` | `omarchy toggle bar` |
| Skjáborð í fullum skjá (engin stika, engin bil) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Hreyfimyndir, þoka og skuggar | — | `omarchy toggle animations` |
| Snertiflötur | `Touchpad Toggle` lykill | `omarchy device touchpad` |
| Snertiskjár | — | `omarchy device touchscreen` |
| Svæfa | — | `omarchy toggle suspend` |
| Blönduð GPU | — | `omarchy device gpu hybrid` |

Rofarnir fyrir snertiflöt, snertiskjá og blandaða GPU eru undir _Trigger > Hardware_ (`Super + Ctrl + H`) frekar en undir Toggle, þar sem þeir birtast aðeins þegar þú ert í raun með þann vélbúnað. Snertiflötur eða snertiskjár sem þú slekkur á helst slökktur eftir endurræsingu.

_Appearance_ geymir efri stikuna (undir _Menu Bar_) og hreyfimyndir, auk nokkurra hluta sem eru ekki `omarchy toggle` skipanir en hegða sér eins: prósenta rafhlöðu á efri stikunni, sjálfgefið skipulag vinnusvæða og, undir _Windows_, bil milli glugga (`Super + Shift + Backspace`) og ferningslaga hlutfallið fyrir 1 glugga (`Super + Ctrl + Backspace`).

Þegar skjáborðið hefur enga GPU til að teikna með og þarf að teikna á CPU í staðinn, eins og á Mac-tölvum þar sem GPU er ekki enn studd, í flestum sýndarvélum, eða þegar ekki tekst að hlaða inn grafíkreklum, slekkur Omarchy á hreyfimyndum, þoku og skuggum fyrir þá lotu og lætur þig vita einu sinni með tilkynningu. _Appearance > Animations On_ kveikir á þeim aftur og Omarchy man það líka fyrir síðari lotur.

Til að athuga víxl úr forskrift skaltu nota `omarchy toggle enabled`, sem svarar með útgangskóða sínum:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Flestir víxlar eru fánaskrá undir `~/.local/state/omarchy/toggles/`. Fánarnir eru nefndir eftir slökktu ástandinu (`screensaver-off`, `suspend-off`, `bar-off`), svo tilvist þeirra þýðir að eiginleikinn er óvirkur.

### Vísar á efri stikunni

Þegar hamur er á færðu lítið tákn fyrir miðju efri stikunnar við hlið klukkunnar. Smelltu á það til að slökkva aftur á hamnum. Sjá [vísa](09-the-top-bar.md#indicators) um hvað hver þeirra þýðir og hvernig á að hafa þá alltaf sýnilega.

### Næturljós

Næturljós hlýjar skjáinn í 4000K og með því að víxla því aftur fer hann aftur í 6500K. Víxlaðu því úr víxlavalmyndinni (`Super + Ctrl + O`) eða með `omarchy toggle nightlight`. Það er knúið af forriti sem heitir hyprsunset, sem víxlinn ræsir fyrir þig ef það er ekki þegar í gangi.

Sjálfgefið helst skjárinn ósnortinn þar til þú biður um hlýju. Ef þú vilt frekar að það skipti eftir klukkunni skaltu opna _Setup > Config > Hyprsunset_ og skipta sniðinu út fyrir tímasnið:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ræstu svo hyprsunset við innskráningu með því að bæta `o.launch_on_start("hyprsunset")` við `~/.config/hypr/autostart.lua`. 4000K/6500K parið sem víxlinn notar er fast, svo _Setup > Config > Hyprsunset_ er líka staðurinn þangað sem þú ferð ef þú vilt annað hitastig.

### Ekki trufla

`Super + Ctrl + Alt + ,` þaggar tilkynningar og vísirinn með yfirstrikaða bjöllu situr á efri stikunni á meðan það er á. Ekkert tapast: þaggaðar tilkynningar eru haldnar til baka og `Super + Shift + Alt + ,` setur síðustu nokkrar aftur á skjáinn. Sjá [að þagga tilkynningar](12-notices.md#silencing-notifications) um hvað sleppur enn í gegn.

### Aðgerðaleysi

Þegar þú hættir að nota vélina byrjar skjásparinn eftir tvær og hálfa mínútu og skjárinn læsist eftir fimm. Tímasetningarnar eru `idle` blokk á efsta stigi í `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Báðar tölurnar eru sekúndur taldar frá því augnabliki sem þú varðst aðgerðalaus, ekki hvor frá annarri. Svo með sjálfgefnu gildunum tekur lásskjárinn við á fimm mínútum, hvort sem skjásparinn keyrði eða ekki. Vistaðu skrána og skelin tekur upp nýju tímasetningarnar strax.

Ef þú vísar skjásparanum frá áður en læsingarfresturinn rennur út telst það sem virkni og læsingin sem bíður er aflýst. Þú læsist ekki úti fyrir að líta á vélina þína.

Til að hætta alveg að læsa við aðgerðaleysi kveikir `Super + Ctrl + I` (eða `omarchy toggle idle`) á halda vakandi og kaffibollavísirinn birtist á efri stikunni. Það er sá sem á að ýta á fyrir langa kynningu eða byggingu sem þú vilt fylgjast með. Ýttu aftur á hann til að fara aftur í eðlilegt ástand. `omarchy toggle idle status` prentar núverandi ástand sem JSON ef þú þarft það úr forskrift.

Þetta snýst um læsingu og skjásparann, ekki afl. Svæfing og dvali hafa sína eigin uppsetningu í [kerfissvefni](37-system-sleep.md).

### Skjásparinn

Skjáspari Omarchy er ASCII-list sem keyrir í gegnum handahófskennd textaáhrif, eitt tilvik á hvern skjá. Sérhver lykill, smellur, skrun eða músahreyfing lokar honum.

Þú getur ræst hann eftir þörfum úr _System > Screensaver_ (`Super + Esc` opnar System-valmyndina), sem þvingar hann upp jafnvel þótt þú hafir slökkt á skjáspara við aðgerðaleysi. Hann hefur engan eigin flýtilykil sjálfgefið.

`omarchy toggle screensaver` er það sem slekkur á þeim við aðgerðaleysi, ef þú vilt frekar fara beint úr vinnu í læst ástand.

Merkið sem hann teiknar er þitt að breyta, undir _Appearance > Branding > Screensaver_. Hladdu upp png eða svg og Omarchy breytir því í ASCII. Sjá [merkingu](42-branding.md).

Sá heitir Terminal Effects og hann er sjálfgefinn, en hann er ekki sá eini. Veldu _Medusa_ undir _Appearance > Screensaver_ fyrir hálfgagnsæjar marglyttur sem synda í átt að ljósinu, í litum þemans þíns. Að velja einn sýnir hann strax.

_Install_ fyrir neðan listann bætir við einum úr git-geymslu (`omarchy screensaver install <url>`), og _Update_ og _Remove_ birtast um leið og þú átt einhverja eigin. Eða láttu umboðsmanninn þinn búa til einn frá grunni: biddu um fljúgandi brauðristar, stjörnuhimin eða hvað annað sem þú manst með hlýju, og færnin omarchy-make-screensaver tekur það þaðan. Skjáspari sem einhver annar bjó til er kóði sem keyrir á vélinni þinni, eins og [viðbót](46-shell-plugins.md), svo settu aðeins upp frá fólki sem þú treystir. Á vél án GPU til að teikna með, eins og flestar sýndarvélar, sýnir Omarchy Terminal Effects sama hvað þú valdir.

### Lásskjárinn

`Super + Ctrl + L` læsir vélinni. Það keyrir lásskjáinn úr Omarchy-skelinni, slekkur á skjánum, endurstillir lyklaborðsuppsetninguna þína á þá fyrstu svo þú sért ekki að slá inn lykilorðið þitt í röngu stafrófi og, ef þú ert með það í gangi, læsir 1Password á leiðinni út.

Lásskjárinn tekur við lykilorði og hann tekur líka við fingrafari um leið og þú hefur sett eitt upp. Það, og aðrar leiðir til að auðkenna þig, er fjallað um í [auðkenningu með vélbúnaði](38-hardware-authentication.md).

`omarchy lock screen layout` velur hvernig hann lítur út: `field` fyrir lykilorðareitinn einan, `clock` fyrir stóra klukku yfir honum, `corner` fyrir litla klukku í horninu, eða `splash` fyrir sama skjáinn og aflæsir drifinu þínu. `omarchy lock screen blur off` lætur veggfóðrið vera skarpt og `omarchy-shell lock preview` sýnir niðurstöðuna án þess að læsa. Sum þemu koma með sinn eigin lásskjá og þinn er aftur kominn þegar þú skiptir yfir í næsta þema.
