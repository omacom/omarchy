# Rofar, aðgerðaleysi og skjáhvílan

Margt af því sem þú breytir frá degi til dags er í raun ekki stilling. Það er hamur sem þú kveikir á í klukkutíma og slekkur svo aftur á: næturljós þegar þú vinnur fram eftir, truflaðu ekki þegar þú ert að kynna, haltu þér vakandi þegar þú horfir á eitthvað. Omarchy kallar þá rofa og þeir virka allir eins — flýtihnappur, valmyndarfærsla og skipun, allt slær á sama rofann.

### Rofavalmyndin

`Super + Ctrl + O` opnar _Kveikill > Rofi_ beint, eða þú getur farið þangað úr Omarchy-valmyndinni (`Super + Space`). Allt á þeim lista er rofi sem þú getur slegið á án þess að hugsa um hvar staðan býr. Rofar fyrir útlit skjáborðsins eru við hliðina á honum, undir _Útlit_.

Úr skipanalínunni eru sömu rofarnir `omarchy toggle <thing>`. Keyrðu `omarchy toggle` út af fyrir sig til að sjá allan hópinn.

| Rofi | Flýtihnappur | Skipun |
| ------ | ------ | ------- |
| Næturljós | — | `omarchy toggle nightlight` |
| Þagga tilkynningar | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Vera vakandi (engin læsing við aðgerðaleysi) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Taka upp hrun | — | `omarchy toggle crash-capture` |
| Skjáhvíla | — | `omarchy toggle screensaver` |
| Samstilling þema [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Valmyndarstika | `Super + Shift + Space` | `omarchy toggle bar` |
| Skjáborð á fullum skjá (engin stika, engin bil) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Hreyfingar, þoka og skuggar | — | `omarchy toggle animations` |
| Snertiflötur | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Snertiskjár | — | `omarchy device touchscreen` |
| Svefnstaða | — | `omarchy toggle suspend` |
| Blönduð GPU | — | `omarchy device gpu hybrid` |

Rofarnir fyrir snertiflöt, snertiskjá og blandaða GPU eru undir _Kveikill > Vélbúnaður_ (`Super + Ctrl + H`) frekar en undir Rofi, því þeir birtast aðeins þegar þú ert raunverulega með þann vélbúnað. Rofarnir fyrir snertiflöt og snertiskjá lifa af endurhleðslu Hyprland — nafn óvirka tækisins er vistað í litla stöðuskrá sem Hyprland les við ræsingu til að gera það óvirkt aftur.

Undir _Útliti_ eru valmyndarstikan og hreyfingar, auk nokkurra hluta sem eru ekki `omarchy toggle`-skipanir en hegða sér eins: prósenta rafhlöðu í stikunni, sjálfgefið skipulag vinnusvæða og, undir _Gluggar_, bil milli glugga (`Super + Shift + Backspace`) og ferkantað hlutfall fyrir einn glugga (`Super + Ctrl + Backspace`).

Þegar Hyprland hefur enga GPU til að teikna með og teiknar í staðinn á örgjörvanum (llvmpipe), eins og á Mac-tölvum þar sem GPU er ekki enn studd, í flestum sýndarvélum eða þegar grafíkreki hleðst ekki inn, slekkur Omarchy á hreyfingum, þoku og skuggum fyrir þá lotu og lætur þig vita einu sinni með tilkynningu. _Útlit > Hreyfingar á_ kveikir á þeim aftur og Omarchy man það líka fyrir síðari lotur.

Flestir þessara eru bara merkjaskrá undir `~/.local/state/omarchy/toggles/`. Ef þú vilt greina á þeim í forskrift gefur `omarchy-toggle-enabled` þér útgöngukóða í stað þess að láta þig fara að leita:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Merkin eru nefnd eftir slökktu stöðunni — `screensaver-off`, `suspend-off`, `bar-off` — svo tilvist þeirra þýðir að eiginleikinn er óvirkur.

### Vísar í stikunni

Þegar hamur er á færðu lítið tákn í miðju efri stikunnar við hlið klukkunnar. Það er vísagræjan og hún ber upptöku af skjá, væntanlegar áminningar, næturljós, truflaðu ekki og að vera vakandi, auk viðvarana á meðan lykilorðalaus sudo eða lykilorðalaus innskráning er á, eða einhver er tengdur við fjarlotu.

Óvirkir vísar eru faldir. Sveimaðu rétt við hlið virku vísanna, þar sem földu vísarnir myndu sitja, og þeir birtast daufir, svo þú getur smellt á einn til að kveikja á honum án þess að þekkja flýtihnapp hans. Smellur á virkan vísi slekkur á honum aftur. Ef þú vilt frekar sjá þá alla alltaf skaltu stilla `alwaysShow` á `true` á `omarchy.indicators`-færslunni í `~/.config/omarchy/shell.json` — sjá [efri stikuna](05-the-top-bar.md) um hvernig stikugræjur eru stilltar.

### Næturljós

Næturljós hitar skjáinn í 4000K og að slá á það aftur færir hann aftur í 6500K. Sláðu á það úr rofavalmyndinni (`Super + Ctrl + O`) eða með `omarchy toggle nightlight`. Það er knúið af hyprsunset, sem rofinn ræsir fyrir þig ef það er ekki þegar í gangi.

Sjálfgefið gerir hyprsunset alls ekkert við skjáinn þinn. `~/.config/hypr/hyprsunset.conf` fylgir með óbreytt snið, einmitt til að skjárinn haldist ósnortinn þangað til þú biður um hlýju. Ef þú vilt frekar láta það skipta eftir klukkunni skaltu skipta því út fyrir tímasnið:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ræstu svo hyprsunset við innskráningu með því að bæta `o.launch_on_start("hyprsunset")` við `~/.config/hypr/autostart.lua`. Parið 4000K/6500K sem rofinn notar er fast, svo stillingaskráin er staðurinn þangað sem þú ferð ef þú vilt annað hitastig.

### Truflaðu ekki

`Super + Ctrl + Alt + ,` þaggar tilkynningar. Engar tilkynningar birtast á meðan það er á og vísirinn með yfirstrikuðu bjöllunni situr í stikunni til að minna þig á hvers vegna skjáborðið er orðið hljótt.

Ekkert tapast þó. Þögguðum tilkynningum er haldið eftir: settu síðustu nokkrar aftur á skjáinn með `Super + Shift + Alt + ,`. Sjá [tilkynningar](10-notices.md) fyrir afganginn.

Þrjár tegundir skilaboða komast samt í gegn: eigin staðfestingartilkynningar Omarchy fyrir eitthvað sem þú varst að gera („Þema breytt“, „Skjámynd vistuð“), mikilvægar viðvaranir sendar af skipanalínunni og staðfestingarkóðar. Spjallforrit sem merkja allt sem mikilvægt til að þvinga sig fram fyrir þig teljast ekki með.

### Aðgerðaleysi

Omarchy-skelin á aðgerðaleysishegðunina og tímastillingarnar eru `idle`-blokk á efsta stigi í `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Báðar tölurnar eru sekúndur taldar frá augnablikinu þegar þú varðst aðgerðalaus — ekki hver frá annarri. Svo með sjálfgefnu gildunum kemur skjáhvílan upp eftir tvær og hálfa mínútu og læsiskjárinn tekur við eftir fimm mínútur, hvort sem skjáhvílan keyrði eða ekki. Vistaðu skrána og skelin tekur upp nýju tímastillingarnar strax.

Ef þú vísar skjáhvílunni frá áður en læsingarfresturinn rennur út telst það sem virkni og væntanleg læsing er aflýst. Þú læsist ekki úti fyrir að kíkja á vélina þína.

Til að hætta alveg að læsa við aðgerðaleysi slær `Super + Ctrl + I` — eða `omarchy toggle idle` — á að vera vakandi og kaffibollavísirinn birtist í stikunni. Það er sá sem á að ýta á fyrir langa kynningu eða byggingu sem þú vilt fylgjast með. Ýttu á hann aftur til að fara aftur í eðlilegt ástand. `omarchy toggle idle status` prentar núverandi stöðu sem JSON ef þú þarft hana úr forskrift.

Þetta snýst um læsingu og skjáhvíluna, ekki afl. Svefnstaða og dvali eiga sína eigin uppsetningu í [kerfissvefni](36-system-sleep.md).

### Skjáhvílan

Skjáhvíla Omarchy er ASCII-list sem keyrir í gegnum handahófskennd textaáhrif, eitt tilvik á hvern skjá. Sérhver ásláttur eða hreyfing músar hættir henni.

Þú getur ræst hana eftir þörfum úr _Kerfi > Skjáhvíla_ (`Super + Esc`), sem þvingar hana upp jafnvel þótt þú hafir slökkt á skjáhvílu við aðgerðaleysi. Enginn flýtihnappur er sjálfgefið bundinn við hana.

`omarchy toggle screensaver` er það sem slekkur á þeirri við aðgerðaleysi, ef þú vilt frekar fara beint úr vinnu í læst ástand. Sérhver hnappur, smellur, skrun eða músarhreyfing lokar henni.

Merkið sem hún teiknar er þitt að breyta, undir _Útlit > Vörumerking > Skjáhvíla_. Halaðu upp png eða svg og Omarchy breytir því í ASCII. Sjá [vörumerkingu](41-branding.md).

### Læsiskjárinn

`Super + Ctrl + L` læsir vélinni. Það keyrir læsiskjáinn úr Omarchy-skelinni, gerir skjáinn auðan, endurstillir lyklaborðsuppsetninguna þína á þá fyrstu svo þú sért ekki að slá lykilorðið þitt inn í röngu stafrófi og — ef þú ert með það í gangi — læsir 1Password á leiðinni út.

Læsiskjárinn tekur lykilorð og hann tekur líka fingrafar þegar þú hefur sett eitt upp. Það, og aðrar leiðir til auðkenningar, er fjallað um í [vélbúnaðatauðkenningu](37-hardware-authentication.md).
