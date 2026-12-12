# Maswali Yanayoulizwa Mara kwa Mara (FAQ)

Majibu mafupi kwa maswali ambayo watu huuliza katika wiki zao za kwanza, pamoja na kiungo cha sura yenye maelezo kamili. Kama kuna kitu kimeharibika badala ya kutojulikana, angalia [Utatuzi wa Matatizo](50-troubleshooting.md).

## Siku ya kwanza

### Ninafunguaje menyu au kuanzisha programu?

Bonyeza `Super + Space`. Hiyo hufungua menyu ya Omarchy, ambayo pia ni kianzishi cha programu: anza kuandika jina la programu na ubonyeze `Enter`. `Super + Alt + Space` huonyesha kila programu kama gridi. Angalia [madirisha na maeneo ya kazi](08-navigation.md).

### Ninafungaje dirisha?

`Super + W`. Angalia [madirisha na maeneo ya kazi](08-navigation.md) kwa kuhamisha, kubadilisha ukubwa, na mengine.

### Ninaonaje vifunguo vyote vya mkato?

`Super + K` huonyesha vikuu vyote kwenye skrini. Angalia [vifunguo vya mkato](10-hotkeys.md) kwa rejea kamili.

### Ninasakinishaje programu?

Chagua _Sakinisha > Kifurushi_ katika menyu ya Omarchy na uandike jina lake. Kama haipo hapo, jaribu _Sakinisha > AUR_. Angalia [kusakinisha na kuondoa programu](17-other-packages.md).

### Ninaondoaje programu zote za ziada?

Kama hutaki programu kama Obsidian au LibreOffice au kitu chochote kingine kilichosakinishwa awali, unaweza kukiondoa kwa urahisi sana:

- **Kifurushi kimoja kwa wakati:** endesha _Ondoa > Kifurushi_ ili kuona kila kifurushi kilichosakinishwa. Chagua chochote unachotaka kuondoa kwa `Tab`, kisha ondoa kila kitu ulichochagua kwa `Return`.
- **Programu za wavuti:** tumia _Ondoa > Programu ya Wavuti_ kuondoa programu zozote za wavuti zilizosakinishwa awali usizozitaka.
- **Kila kitu kwa wakati mmoja:** endesha _Ondoa > Vilivyosakinishwa Awali_ ili kufagia programu zote za ziada zilizosakinishwa awali (programu za wavuti, TUI, na programu za hiari) kwa mkupuo mmoja. Vifunguo vya mkato vilivyozianzisha huondoka pamoja nazo, kwa hivyo unabaki na orodha safi ya vifungo vya kujaza na vyako mwenyewe chini ya _Mipangilio > Kibodi > Vifungo vya Vitufe_.

### Ninawezaje kutendua sasisho lililoenda vibaya?

Washa tena ukitumia taswira ya mfumo ambayo Omarchy ilichukua kabla ya sasisho. Angalia [taswira za mfumo](48-system-snapshots.md).

### Ninawezaje kubadilisha nenosiri langu?

_Sasisha > Nenosiri_ katika menyu ya Omarchy hubadilisha nenosiri lako la kuingia na nenosiri la diski pamoja. Angalia [usalama](49-security.md#changing-your-passwords).

### Ninawezaje kuendesha Omarchy kando ya Windows?

Angalia [kuwasha mara mbili pamoja na Windows](04-dual-boot-install.md). Ili kuendesha Windows ndani ya Omarchy badala yake, angalia [Windows VM](24-windows-vm.md).

## Kibodi, saa, na eneo

### Ninawezaje kubadili kati ya mipangilio ya kibodi?

Chagua mipangilio unayotaka chini ya _Mipangilio > Kibodi > Ingizo za Kibodi_ katika menyu ya Omarchy, kisha bonyeza `Super + I` kuzunguka kati yake, na `Super + Shift + I` kurudi nyuma. Upau wa juu huonyesha mpangilio wako wa sasa mara tu unapokuwa na zaidi ya mmoja, na unaweza kuubofya ili kubadili pia. Angalia [Kibodi, Kipanya, Padi ya Kugusa](35-keyboard-mouse-trackpad.md).

### Ninawezaje kubadilisha umbizo la saa kuwa la saa 12?

Bofya kulia saa katika upau wa juu ili kuzunguka kati ya miundo ya kawaida, ikiwa ni pamoja na ile ya saa 12. Unaweza pia kuweka umbizo moja kwa moja:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Hii itaonyesha Jumapili 10:55 AM.

### Ninawezaje kubadilisha saa za eneo langu?

Endesha _Mipangilio > Eneo > Saa za Eneo_ katika menyu ya Omarchy na uchague kutoka kwenye orodha. Kama saa za eneo ni sahihi lakini saa yenyewe imepotoka, _Sasisha > Saa_ huwasha upya usawazishaji wa muda kwa ajili yako.

## Mtandao na diski

### Ninawezaje kubadilisha DNS yangu, kushiriki Wi-Fi yangu, au kuangalia kasi ya muunganisho wangu?

DNS iko chini ya _Mipangilio > Mtandao > DNS_, _Mipangilio > Mtandao > Msimbo wa QR_ huonyesha msimbo ambao simu inaweza kuuchanganua ili kujiunga na Wi-Fi yako, na _Anzisha > Jaribio la Kasi > Jaribio la Kasi ya Mtandao_ hupima muunganisho wako. Angalia [mtandao](36-networking.md).

### Ninawezaje kuangalia diski yangu ina kasi kiasi gani?

_Anzisha > Jaribio la Kasi > Jaribio la Kasi ya Diski_ hupima kasi ya moja kwa moja ya kusoma na kuandika kwenye kiendeshi chako, au `omarchy disk speedtest` kutoka kwenye terminali.

## Vichapishi na skrini

### Ninawezaje kuongeza kichapishi?

Uchapishaji umewekwa na unafanya kazi moja kwa moja bila kuhitaji usanidi, lakini vichapishi vilivyo kwenye mtandao havijitokezi vyenyewe, kwa hivyo unaongeza kila kimoja mwenyewe:

1. Fungua _Mipangilio ya Uchapishaji_ kutoka kwenye gridi ya programu (`Super + Alt + Space`).
2. Chagua _Ongeza_, na uipe muda wa kutafuta. Kichapishi kilichochomekwa kupitia USB, na vichapishi vingi vya mtandao, hupatikana kwa ajili yako.
3. Kama chako hakiko kwenye orodha, chagua _Kichapishi cha Mtandao > Internet Printing Protocol (ipp)_ na uingize anwani yake. Skrini ya kichapishi yenyewe au ukurasa wake wa wavuti itakuambia hiyo ni nini, kwa kawaida kitu kama `192.168.1.50` chenye foleni ya `ipp/print`.
4. Chagua _Endelea_ na uchague kiendeshi. Kichapishi cha kisasa hufanya kazi vizuri zaidi kwenye wasifu usiohitaji kiendeshi wa _IPP Everywhere_, na cha zamani hutaka kiendeshi cha modeli yenyewe.

Bofya kulia kichapishi na uchague _Weka kama Chaguo-msingi_ ili kuchagua kile ambacho programu zako hukifikia kwanza, na _Sifa_ ili kuweka ukubwa wa karatasi, uchapishaji wa pande mbili na ubora.

Kuchapisha kwenye faili ya PDF hufanya kazi bila kichapishi chochote kabisa.

### Ninawezaje kufanya spika + kamera ya wavuti zifanye kazi kwenye Apple Studio Display yangu?

Ungedhani kuwa vyote vinapaswa kufanya kazi kwa kuchomeka tu USB-C, lakini kwa bahati mbaya sivyo ilivyo. Suluhisho nililolipata ili kuifanya ifanye kazi kwa uhakika ni kutumia [kebo ya WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Kisha spika na kamera ya wavuti hufanya kazi bila shida yoyote.

Udhibiti wa mwangaza kwa skrini za Apple (Studio na XDR zote mbili) umejumuishwa ndani, kwenye vitufe vya kawaida vya mwangaza vya kibodi. Angalia [skrini](34-monitors.md#apple-displays).

## Faili

### Ninawezaje kubadilisha mahali ambapo picha za skrini au rekodi za skrini huhifadhiwa?

Picha za skrini zilizohifadhiwa huenda kwenye `~/Pictures/Screenshots` kwa chaguo-msingi. Ili kutumia saraka nyingine, ongeza hii kwenye faili iliyo chini ya `~/.config/uwsm/env.d/` (kama `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Unaweza kufanya vivyo hivyo kwa rekodi za skrini ukitumia `OMARCHY_SCREENRECORD_DIR`.

Omasnap, zana ya picha za skrini, huunda saraka yake ya picha za skrini kiotomatiki. Unda saraka ya rekodi za skrini mwenyewe, kisha anzisha upya Omarchy ili mabadiliko yoyote kati ya hayo yaanze kutumika.
