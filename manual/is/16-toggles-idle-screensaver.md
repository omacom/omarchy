# Rofar, aðgerðaleysi og skjáváliinn

Margt af því sem þú breytir frá degi til dags er í raun ekki stilling. Það er hamur sem þú kveikir á í klukkutíma og slekkur svo aftur á: næturljós á meðan þú vinnur fram eftir, ekki trufla á meðan þú ert að kynna, halda vakandi á meðan þú horfir á eitthvað. Omarchy kallar þá rofa, og þeir virka allir eins: flýtilykill, valmyndaratriði og skipun, allt að ýta á sama rofann.

Þessi kafli fjallar líka um hvað gerist þegar þú stígur frá: skjáváliann, aðgerðaleysilæsinguna og læsiskjáinn.

### Rofavalmyndin

`Super + Ctrl + O` opnar _Trigger > Toggle_ beint, eða þú getur farið þangað úr Omarchy valmyndinni (`Super + Space`). Rofar fyrir útlit skjáborðsins sitja við hliðina á því, undir _Appearance_.

Í skelinni eru sömu rofar `omarchy toggle <thing>`. Keyrðu `omarchy toggle` eitt og sér til að sjá allan hópinn.

| Rofi | Flýtilykill | Skipun |
| ------ | ------ | ------- |
| Næturljós | — | `omarchy toggle nightlight` |
| Þagga tilkynningar | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Halda vakandi (engin aðgerðaleysilæsing) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Hrunskráning | — | `omarchy toggle crash-capture` |
| Skjáváli | — | `omarchy toggle screensaver` |
| Samstilling [Herdr](https://herdr.dev) þema | — | `omarchy toggle theme sync` |
| Efri stika | `Super + Shift + Space` | `omarchy toggle bar` |
| Skjáborð í fullum skjá (engin stika, engin bil) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Hreyfingar, móða og skuggar | — | `omarchy toggle animations` |
| Snertiflötur | `Touchpad Toggle` lykill | `omarchy device touchpad` |
| Snertiskjár | — | `omarchy device touchscreen` |
| Svæfa | — | `omarchy toggle suspend` |
| Blönduð GPU | — | `omarchy device gpu hybrid` |

Rofarnir fyrir snertiflöt, snertiskjá og blandaða GPU eru undir _Trigger > Hardware_ (`Super + Ctrl + H`) frekar en undir Toggle, því þeir birtast aðeins þegar þú ert raunverulega með þann vélbúnað. Snertiflötur eða snertiskjár sem þú slekkur á helst slökktur eftir endurræsingu.

_Appearance_ geymir efri stikuna (undir _Menu Bar_) og hreyfingar, auk nokkurra hluta sem eru ekki `omarchy toggle` skipanir en hegða sér eins: rafhlöðuprósentu á efri stikunni, sjálfgefið skipulag vinnusvæða og, undir _Windows_, bil milli glugga (`Super + Shift + Backspace`) og ferningslaga hlutfall fyrir 1 glugga (`Super + Ctrl + Backspace`).

Þegar skjáborðið hefur enga GPU til að teikna með og þarf að teikna á CPU í staðinn, eins og á Mac tölvum þar sem GPU er ekki studd enn, í flestum sýndarvélum eða þegar grafíkrekkill hleðst ekki inn, slekkur Omarchy á hreyfingum, móðu og skuggum fyrir þá lotu og lætur þig vita einu sinni með tilkynningu. _Appearance > Animations On_ kveikir á þeim aftur, og Omarchy man það líka fyrir síðari lotur.

Til að athuga rofa úr forskrift notarðu `omarchy toggle enabled`, sem svarar með útgangskóða sínum:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Flestir rofar eru fánaskrá undir `~/.local/state/omarchy/toggles/`. Fánarnir eru nefndir eftir slökktu ástandinu (`screensaver-off`, `suspend-off`, `bar-off`), svo tilvist þeirra þýðir að eiginleikinn er óvirkur.

### Vísar á efri stikunni

Þegar hamur er virkur færðu lítið tákn á miðri efri stikunni við hliðina á klukkunni. Smelltu á það til að slökkva á hamnum aftur. Sjá [vísa](09-the-top-bar.md#indicators) um hvað hver þeirra þýðir og hvernig á að hafa þá alltaf sýnilega.

### Næturljós

Næturljós vermir skjáinn í 4000K, og að víxla því aftur setur hann aftur í 6500K. Víxlaðu því úr rofavalmyndinni (`Super + Ctrl + O`) eða með `omarchy toggle nightlight`. Það er drifið af forriti sem heitir hyprsunset, sem rofinn ræsir fyrir þig ef það er ekki þegar í gangi.

Sjálfgefið helst skjárinn ósnertur þar til þú biður um hlýju. Ef þú vilt frekar að hann skipti eftir klukkunni skaltu opna _Setup > Config > Hyprsunset_ og skipta sniðinu út fyrir tímasnið:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ræstu svo hyprsunset við innskráningu með því að bæta `o.launch_on_start("hyprsunset")` við `~/.config/hypr/autostart.lua`. 4000K/6500K parið sem rofinn notar er fast, svo _Setup > Config > Hyprsunset_ er líka þangað sem þú ferð ef þú vilt annað hitastig.

### Ekki trufla

`Super + Ctrl + Alt + ,` þaggar tilkynningar, og yfirstrikaða bjölluvísirinn situr á efri stikunni á meðan það er virkt. Ekkert tapast: þaggaðar tilkynningar er haldið eftir, og `Super + Shift + Alt + ,` setur síðustu nokkrar aftur á skjáinn. Sjá [að þagga tilkynningar](12-notices.md#silencing-notifications) um hvað kemst enn í gegn.

### Aðgerðaleysi

Þegar þú hættir að nota vélina fer skjáváliinn í gang eftir tvær og hálfa mínútu og skjárinn læsist eftir fimm. Tímarnir eru `idle` blokk á efsta stigi í `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Báðar tölurnar eru sekúndur taldar frá því augnabliki sem þú varðst aðgerðalaus, ekki frá hvor annarri. Svo með sjálfgefnu gildunum tekur læsiskjárinn yfir eftir fimm mínútur, hvort sem skjáváliinn keyrði eða ekki. Vistaðu skrána og skelin tekur upp nýju tímana strax.

Ef þú vísar skjáválianum frá áður en læsingarfresturinn rennur út telst það sem virkni og læsingin sem beið er aflýst. Þú læsist ekki úti fyrir að líta á vélina þína.

Til að hætta alveg að læsa við aðgerðaleysi víxlar `Super + Ctrl + I` (eða `omarchy toggle idle`) halda vakandi á, og kaffibollavísirinn birtist á efri stikunni. Það er sá sem á að ýta á fyrir langa kynningu eða byggingu sem þú vilt fylgjast með. Ýttu aftur til að fara aftur í eðlilegt ástand. `omarchy toggle idle status` prentar núverandi ástand sem JSON ef þú þarft það úr forskrift.

Þetta snýst um læsingu og skjáváliann, ekki afl. Svæfing og dvali hafa sína eigin uppsetningu í [kerfissvefn](37-system-sleep.md).

### Skjáváliinn

Skjáváli Omarchy er ASCII list sem keyrir í gegnum handahófskennd textaáhrif, eitt tilvik á hvern skjá. Sérhver lykill, smellur, skrun eða músahreyfing lokar honum.

Þú getur ræst hann eftir þörfum úr _System > Screensaver_ (`Super + Esc` opnar System valmyndina), sem þvingar hann upp jafnvel þótt þú hafir slökkt á aðgerðaleysis-skjáválianum. Hann hefur engan eigin flýtilykil sjálfgefið.

`omarchy toggle screensaver` er það sem slekkur á aðgerðaleysis-skjáválianum, ef þú vilt frekar fara beint úr vinnu í læst ástand.

Merkið sem hann teiknar er þitt að breyta, undir _Appearance > Branding > Screensaver_. Hladdu upp png eða svg og Omarchy breytir því í ASCII. Sjá [vörumerking](42-branding.md).

### Læsiskjárinn

`Super + Ctrl + L` læsir vélinni. Það keyrir læsiskjáinn úr Omarchy skelinni, slekkur á skjánum, endurstillir lyklaborðsskipulagið þitt í það fyrsta svo þú sért ekki að slá inn lykilorðið þitt í röngu stafrófi og, ef þú ert með það í gangi, læsir 1Password á leiðinni út.

Læsiskjárinn tekur við lykilorði, og hann tekur líka við fingrafari þegar þú hefur sett eitt upp. Það, og aðrar leiðir til að auðkenna þig, er fjallað um í [vélbúnaðarauðkenning](38-hardware-authentication.md).
