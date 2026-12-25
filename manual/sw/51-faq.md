# FAQ

Majibu mafupi kwa maswali ambayo watu huuliza katika wiki zao za kwanza, pamoja na kiungo cha sura yenye maelezo kamili. Kama kitu kimeharibika badala ya kutokufahamika, angalia [Kutatua Matatizo](50-troubleshooting.md).

## Siku ya kwanza

### Ninafunguaje menyu au kuanzisha programu?

Bonyeza `Super + Space`. Hiyo hufungua menyu ya Omarchy, ambayo pia ni kizindua programu: anza kuandika jina la programu na ubonyeze `Enter`. `Super + Alt + Space` huonyesha kila programu kama gridi. Angalia [madirisha na sehemu za kazi](08-navigation.md).

### Ninafungaje dirisha?

`Super + W`. Angalia [madirisha na sehemu za kazi](08-navigation.md) kwa kuhamisha, kubadilisha ukubwa, na mengineyo.

### Ninaonaje vitufe vyote vya mkato?

`Super + K` huonyesha vile vikuu vyote kwenye skrini. Angalia [vitufe vya mkato](10-hotkeys.md) kwa marejeleo kamili.

### Ninasakinishaje programu?

Chagua _Sakinisha > Kifurushi_ kwenye menyu ya Omarchy na uandike jina lake. Kama haipo hapo, jaribu _Sakinisha > AUR_. Angalia [kusakinisha na kuondoa programu](17-other-packages.md).

### Ninaondoaje programu zote za ziada?

Kama hutaki programu kama Obsidian au LibreOffice au kitu chochote kingine kilichosakinishwa awali, unaweza kukiondoa kwa urahisi sana:

- **Kifurushi kimoja kwa wakati mmoja:** endesha _Ondoa > Kifurushi_ kuona kila kifurushi kilichosakinishwa. Chagua chochote unachotaka kuondoa kwa `Tab`, kisha ondoa kila ulichochagua kwa `Return`.
- **Programu za wavuti:** tumia _Ondoa > Programu ya Wavuti_ kuondoa programu yoyote ya wavuti iliyosakinishwa awali ambayo huitaki.
- **Kila kitu kwa wakati mmoja:** endesha _Ondoa > Vilivyosakinishwa Awali_ kuondoa kwa mara moja vitu vyote vya ziada vilivyosakinishwa awali (programu za wavuti, TUI, na programu za hiari). Vitufe vya mkato vilivyovizindua huondoka pamoja navyo, hivyo unabaki na ubao safi wa miunganisho ya vitufe ya kujaza kwa yako mwenyewe chini ya _Usanidi > Kibodi > Miunganisho ya Vitufe_.

### Ninaondoaje sasisho lililoenda vibaya?

Washa tena kwenye snapshot ambayo Omarchy ilichukua kabla ya sasisho. Angalia [snapshot za mfumo](48-system-snapshots.md).

### Ninabadilishaje nenosiri langu?

_Sasisha > Nenosiri_ kwenye menyu ya Omarchy hubadilisha nenosiri lako la kuingia na nenosiri la diski pamoja. Angalia [usalama](49-security.md#changing-your-passwords).

### Ninaendeshaje Omarchy kando ya Windows?

Angalia [kuwasha maradufu na Windows](04-dual-boot-install.md). Kuendesha Windows ndani ya Omarchy badala yake, angalia [Windows VM](24-windows-vm.md).

## Kibodi, saa, na eneo

### Ninabadilishaje kati ya miundo ya kibodi?

Chagua miundo unayotaka chini ya _Usanidi > Kibodi > Miundo_ kwenye menyu ya Omarchy, kisha bonyeza `Super + I` kuzunguka kati yake, na `Super + Shift + I` kurudi nyuma. Upau wa juu huonyesha muundo wako wa sasa mara tu unapokuwa na zaidi ya mmoja, na unaweza kuubofya pia kubadilisha. Angalia [Kibodi, Kipanya, Trackpad](35-keyboard-mouse-trackpad.md).

### Ninabadilishaje umbizo la saa kuwa la saa 12?

Bofya kulia saa kwenye upau wa juu kuzunguka kati ya umbizo za kawaida, zikiwemo zile za saa 12. Unaweza pia kuweka umbizo moja kwa moja:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Hii itaonyesha Jumapili 10:55 AM.

### Ninabadilishaje saa za eneo langu?

Endesha _Usanidi > Eneo > Saa za Eneo_ kwenye menyu ya Omarchy na uchague kutoka kwenye orodha. Kama saa za eneo ni sahihi lakini saa yenyewe imetoka kwenye ulinganifu, _Sasisha > Saa_ hukuanzishia upya ulinganishaji wa saa.

## Mtandao na diski

### Ninabadilishaje DNS yangu, kushiriki Wi-Fi yangu, au kuangalia kasi ya muunganisho wangu?

DNS iko chini ya _Usanidi > Mtandao > DNS_, _Usanidi > Mtandao > Msimbo wa QR_ huonyesha msimbo ambao simu inaweza kuuchanganua ili kujiunga na Wi-Fi yako, na _Anzisha > Jaribio la Kasi > Mtandao_ hupima muunganisho wako. Angalia [mtandao](36-networking.md).

### Ninaangaliaje kasi ya diski yangu?

_Anzisha > Jaribio la Kasi > Diski_ hupima kasi ya moja kwa moja ya kusoma na kuandika kwenye diski yako, au `omarchy disk speedtest` kutoka kwenye terminal.

## Printa na skrini

### Ninaongezaje printa?

Uchapishaji umesanidiwa na unafanya kazi moja kwa moja, lakini printa zilizo kwenye mtandao hazijitokezi zenyewe, hivyo unaongeza kila moja wewe mwenyewe:

1. Fungua _Mipangilio ya Uchapishaji_ kutoka kwenye gridi ya programu (`Super + Alt + Space`).
2. Chagua _Ongeza_, na uipe muda wa kutafuta. Printa iliyochomekwa kupitia USB, na printa nyingi za mtandao, hutafutwa kwa ajili yako.
3. Kama yako haiko kwenye orodha, chagua _Printa ya Mtandao > Internet Printing Protocol (ipp)_ na uweke anwani yake. Skrini ya printa yenyewe au ukurasa wake wa wavuti utakuambia hiyo ni nini, kwa kawaida kitu kama `192.168.1.50` chenye foleni ya `ipp/print`.
4. Chagua _Endelea_ na uchague kiendeshi. Printa ya kisasa hufanya kazi vizuri zaidi kwenye wasifu usiohitaji kiendeshi wa _IPP Everywhere_, na ya zamani hutaka kiendeshi cha muundo wake wenyewe.

Bofya kulia printa na uchague _Weka kama Chaguo-msingi_ kuchagua ipi programu zako hufikia kwanza, na _Sifa_ kuweka ukubwa wa karatasi, uchapishaji wa pande mbili na ubora.

Kuchapisha kwenye faili ya PDF hufanya kazi bila printa yoyote kabisa.

### Ninapataje spika + webcam kufanya kazi kwenye Apple Studio Display yangu?

Ungedhani kuwa kila kitu kinapaswa kufanya kazi kwa kuchomeka tu USB-C, lakini kwa bahati mbaya sivyo ilivyo. Suluhisho nililoliona likifanya kazi kwa uhakika ni kutumia [kebo ya WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Kisha spika na webcam hufanya kazi bila shida yoyote.

Udhibiti wa mwangaza kwa skrini za Apple (Studio na XDR zote mbili) umejumuishwa ndani, kwenye vitufe vya kawaida vya kibodi vya mwangaza. Angalia [skrini](34-monitors.md#apple-displays).

## Faili

### Ninabadilishaje mahali ambapo picha za skrini au rekodi za skrini huhifadhiwa?

Picha za skrini zilizohifadhiwa huenda kwenye `~/Pictures/Screenshots` kama chaguo-msingi. Kutumia saraka nyingine, ongeza hii kwenye faili iliyo chini ya `~/.config/uwsm/env.d/` (kama `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Unaweza kufanya vivyo hivyo kwa rekodi za skrini kwa kutumia `OMARCHY_SCREENRECORD_DIR`.

Omasnap, zana ya picha za skrini, huunda saraka yake ya picha za skrini kiotomatiki. Unda saraka ya kurekodi skrini wewe mwenyewe, kisha anzisha upya Omarchy ili mabadiliko yoyote kati ya hayo yaanze kutumika.
