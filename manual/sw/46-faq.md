# Maswali Yanayoulizwa Mara kwa Mara

### Je, ninabadilishaje kati ya mipangilio ya kibodi?

Chagua mipangilio unayotaka chini ya _Mipangilio > Kibodi > Ingizo za Kibodi_ kwenye menyu ya Omarchy, kisha bonyeza `Super + I` kuzunguka kati yake, na `Super + Shift + I` kurudi nyuma. Upau huonyesha mpangilio wako wa sasa ukiwa na zaidi ya mmoja, na unaweza kuubofya pia ili kubadilisha. Tazama [Kibodi, Kipanya, Kiguso](34-keyboard-mouse-trackpad.md) kwa maelezo zaidi.

### Je, ninabadilishaje muundo wa saa kuwa wa saa 12?

Bofya kulia saa iliyo kwenye upau ili kuzunguka kati ya miundo ya kawaida, ikiwemo ile ya saa 12. Unaweza pia kuweka muundo moja kwa moja:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Hii itaonyesha Jumapili 10:55 AM.

### Je, ninabadilishaje eneo langu la saa?

Endesha _Mipangilio > Eneo > Eneo la Saa_ kwenye menyu ya Omarchy na uchague kutoka kwenye orodha. Ikiwa eneo la saa ni sahihi lakini saa yenyewe imepotoka, _Sasisha > Saa_ huwasha upya usawazishaji wa saa kwa ajili yako.

### Je, ninabadilishaje DNS yangu, kushiriki Wi-Fi yangu, au kukagua kasi ya muunganisho wangu?

Hayo yote yanapatikana katika [masuala ya mtandao](35-networking.md).

### Je, ninakaguaje jinsi diski yangu ilivyo na kasi?

_Kiamilishi > Jaribio la Kasi > Jaribio la Kasi ya Diski_ hupima kasi ya moja kwa moja ya kusoma na kuandika kwenye hifadhi yako, au `omarchy disk speedtest` kutoka kwenye kituo.

### Je, ninaongezaje printa?

Uchapishaji umewekwa na unafanya kazi moja kwa moja, na unaongeza kila printa mwenyewe kutoka _Mipangilio ya Printa_ kwenye kizindua programu (`Super + Alt + Space`).

Chagua _Ongeza_, na uipe muda wa kutafuta: printa iliyochomekwa kupitia USB, na printa nyingi za mtandao, hupatikana kwa ajili yako. Ikiwa yako haipo kwenye orodha, chagua _Printa ya Mtandao > Internet Printing Protocol (ipp)_ na uingize anwani yake — onyesho la printa yenyewe au ukurasa wake wa wavuti utakuambia hiyo ni nini, kwa kawaida kitu kama `192.168.1.50` chenye foleni ya `ipp/print`. _Mbele_ kisha hutoa kiendeshi, ambapo printa ya kisasa hufanya kazi vizuri zaidi kwenye wasifu usiohitaji kiendeshi wa _IPP Everywhere_ na ya zamani hutaka kiendeshi cha muundo wake yenyewe.

Bofya kulia printa na uchague _Weka kama Chaguo-msingi_ ili kuchagua ipi kati yake programu zako huanza nayo, na _Sifa_ ili kuweka ukubwa wa karatasi, uchapishaji wa pande mbili na ubora.

Ugunduzi wa kiotomatiki, ambapo printa zilizo kwenye mtandao huonekana bila kuongezwa, umezimwa kwa muda wakati unafanyiwa marekebisho, ndiyo sababu hatua ya kwanza hapo juu ni yako badala ya kuwa ya kiotomatiki. Kuchapisha hadi faili ya PDF hufanya kazi bila printa yoyote kabisa.

### Je, ninabadilishaje mahali ambapo picha za skrini au rekodi za skrini huhifadhiwa?

Picha za skrini zilizohifadhiwa huenda kwenye `~/Pictures/Screenshots` kwa chaguo-msingi. Ili kutumia saraka nyingine, ongeza hii kwenye faili iliyo chini ya `~/.config/uwsm/env.d/` (kama `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Unaweza kufanya vivyo hivyo kwa rekodi za skrini ukitumia `OMARCHY_SCREENRECORD_DIR`.

Omasnap huunda saraka yake ya picha za skrini kiotomatiki. Unda saraka ya rekodi za skrini mwenyewe, kisha anzisha upya Omarchy ili mabadiliko yoyote kati ya hayo ya mazingira yaanze kutumika.

### Je, ninapataje spika + kamera ya wavuti kufanya kazi kwenye Apple Studio Display yangu?

Ungedhani kuwa yote yanapaswa kufanya kazi kwa kuchomeka tu USB C, lakini kwa bahati mbaya sivyo ilivyo. Suluhisho nililopata ili lifanye kazi kwa uhakika ni kutumia [kebo ya WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Kisha spika na kamera ya wavuti hufanya kazi vizuri sana.

Kumbuka kuwa una udhibiti wa mwangaza uliojengwa ndani katika Omarchy kwa ajili ya Apple Displays (Studio na XDR zote mbili) ukitumia vitufe vya kawaida vya mwangaza vya kibodi.

### Je, ninaondoaje programu zote za ziada?

Ikiwa hutaki programu kama Obsidian au LibreOffice au kitu chochote kingine kilichosakinishwa awali, unaweza kuziondoa kwa urahisi sana.

Endesha _Ondoa > Kifurushi_ ili kuona kila kifurushi kilichosakinishwa. Kisha unaweza kuchagua kifurushi chochote ungependa kuondoa kwa tab, na kuanza kuondoa vyote ulivyochagua kwa return.

Na unaweza kutumia _Ondoa > Programu ya Wavuti_ kutoka kwenye menyu ya Omarchy kuondoa programu zozote za wavuti zilizosakinishwa awali usizozitaka.

Au endesha _Ondoa > Vilivyosakinishwa Awali_ ili kufagia programu zote za ziada zilizosakinishwa awali — programu za wavuti, TUI, na programu za hiari — kwa wakati mmoja. Vitufe vya mkato vilivyozizindua hutoweka pamoja nazo, kwa hivyo unabaki na viunganisho safi kabisa vya kujaza na vyako mwenyewe katika `~/.config/hypr/bindings.lua`.

---

Kwa makosa na sehemu zilizoharibika, tazama [sehemu ya Utatuzi wa Matatizo](45-troubleshooting.md).
