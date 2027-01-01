# FAQ

Majibu mafupi kwa maswali ambayo watu huuliza katika wiki zao za kwanza, pamoja na kiungo cha sura yenye hadithi kamili. Kama kuna kitu kimeharibika badala ya kutojulikana, angalia [Utatuzi wa Matatizo](50-troubleshooting.md).

## Siku ya kwanza

### Ninafunguaje menyu au kuanzisha programu?

Bonyeza `Super + Space`. Hiyo hufungua menyu ya Omarchy, ambayo pia ni kizindua programu: anza kuandika jina la programu na ubonyeze `Enter`. `Super + Alt + Space` huonyesha kila programu kama gridi. Angalia [madirisha na maeneo ya kazi](08-navigation.md).

### Ninafungaje dirisha?

`Super + W`. Angalia [madirisha na maeneo ya kazi](08-navigation.md) kwa kuhamisha, kubadilisha ukubwa, na mengineyo.

### Ninaonaje vitufe vyote vya haraka?

`Super + K` huonyesha vikuu vyote kwenye skrini. Angalia [vitufe vya haraka](10-hotkeys.md) kwa marejeleo kamili.

### Ninasakinishaje programu?

Chagua _Install > Package_ kwenye menyu ya Omarchy na uandike jina lake. Kama haipo hapo, jaribu _Install > AUR_. Angalia [kusakinisha na kuondoa programu](17-other-packages.md).

### Ninaondoaje programu zote za ziada?

Kama hutaki programu kama Obsidian au LibreOffice au kitu chochote kingine kilichosakinishwa awali, unaweza kukiondoa kwa urahisi sana:

- **Kifurushi kimoja kwa wakati:** endesha _Remove > Package_ kuona kila kifurushi kilichosakinishwa. Chagua chochote ungependa kuondoa kwa `Tab`, kisha ondoa kila kitu ulichochagua kwa `Return`.
- **Programu za wavuti:** tumia _Remove > Web App_ kuondoa programu yoyote ya wavuti iliyosakinishwa awali ambayo huitaki.
- **Kila kitu mara moja:** endesha _Remove > Preinstalls_ kuondoa vitu vyote vya ziada vilivyosakinishwa awali (programu za wavuti, TUIs, na programu za hiari) kwa mkupuo mmoja. Vitufe vya haraka vilivyovizindua huondoka navyo, kwa hiyo unabaki na orodha safi ya vifungo vya kujaza kwa vyako mwenyewe chini ya _Setup > Keyboard > Keybindings_.

### Ninawezaje kutendua sasisho lililoenda vibaya?

Washa tena kwenye snapshot ambayo Omarchy ilichukua kabla ya sasisho. Angalia [snapshot za mfumo](48-system-snapshots.md).

### Ninabadilishaje nenosiri langu?

_Update > Password_ kwenye menyu ya Omarchy hubadilisha nenosiri lako la kuingia na nenosiri la diski pamoja. Angalia [usalama](49-security.md#changing-your-passwords).

### Ninaendeshaje Omarchy kando ya Windows?

Angalia [kuwasha pamoja na Windows](04-dual-boot-install.md). Kuendesha Windows ndani ya Omarchy badala yake, angalia [Windows VM](24-windows-vm.md).

## Kibodi, saa, na eneo

### Ninabadilishaje kati ya mipangilio ya kibodi?

Chagua mipangilio unayoitaka chini ya _Setup > Keyboard > Layouts_ kwenye menyu ya Omarchy, kisha bonyeza `Super + I` kuzunguka kati yake, na `Super + Shift + I` kurudi nyuma. Upau wa juu huonyesha mpangilio wako wa sasa mara tu unapokuwa na zaidi ya mmoja, na unaweza kuubofya ili kubadilisha pia. Angalia [Kibodi, Kipanya, Trackpad](35-keyboard-mouse-trackpad.md).

### Ninabadilishaje muundo wa saa kuwa wa saa 12?

Bofya kulia saa kwenye upau wa juu kuzunguka kati ya miundo ya kawaida, ikiwa ni pamoja na ile ya saa 12. Unaweza pia kuweka muundo moja kwa moja:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Hii itaonyesha Jumapili 10:55 AM.

### Ninabadilishaje eneo langu la saa?

Endesha _Setup > Region > Timezone_ kwenye menyu ya Omarchy na uchague kutoka kwenye orodha. Unaposafiri, Omarchy hugundua kuwa saa ya mahali hapo ni tofauti na hutoa kubadilisha. Kama eneo la saa ni sahihi lakini saa yenyewe imetoka kwenye mpangilio, _Update > Time_ huwasha upya ulandanishi wa saa kwa ajili yako.

## Mtandao na diski

### Ninabadilishaje DNS yangu, kushiriki Wi-Fi yangu, au kuangalia kasi ya muunganisho wangu?

DNS iko chini ya _Setup > Network > DNS_, _Setup > Network > QR Code_ huonyesha msimbo ambao simu inaweza kuuskani ili kujiunga na Wi-Fi yako, na _Trigger > Speed Test > Network_ hupima muunganisho wako. Angalia [mtandao](36-networking.md).

### Ninaangaliaje jinsi diski yangu ilivyo ya haraka?

_Trigger > Speed Test > Disk_ hupima kasi ya moja kwa moja ya kusoma na kuandika kwenye hifadhi yako, au `omarchy disk speedtest` kutoka kwenye terminal.

## Printa na skrini

### Ninaongezaje printa?

Uchapishaji umewekwa na unafanya kazi moja kwa moja, lakini printa zilizo kwenye mtandao hazijitokezi zenyewe, kwa hiyo unaongeza kila moja mwenyewe:

1. Fungua _Print Settings_ kutoka kwenye gridi ya programu (`Super + Alt + Space`).
2. Chagua _Add_, na uipe muda wa kutafuta. Printa iliyochomekwa kwa USB, na printa nyingi za mtandao, hupatikana kwa ajili yako.
3. Kama yako haipo kwenye orodha, chagua _Network Printer > Internet Printing Protocol (ipp)_ na uweke anwani yake. Skrini ya printa yenyewe au ukurasa wake wa wavuti itakuambia hiyo ni nini, kwa kawaida kitu kama `192.168.1.50` na foleni ya `ipp/print`.
4. Chagua _Forward_ na uchague kiendeshi. Printa ya kisasa hufanya kazi vizuri zaidi kwenye wasifu usio na kiendeshi wa _IPP Everywhere_, na ya zamani hutaka kiendeshi cha modeli yenyewe.

Bofya kulia printa na uchague _Set as Default_ kuchagua ipi programu zako hufikia kwanza, na _Properties_ kuweka ukubwa wa karatasi, duplex na ubora.

Kuchapisha kwenye faili ya PDF hufanya kazi bila printa yoyote kabisa.

### Ninawezaje kupata spika + webcam zifanye kazi kwenye Apple Studio Display yangu?

Ungedhani kuwa kila kitu kinapaswa kufanya kazi kwa kuchomeka tu USB-C, lakini kwa bahati mbaya sivyo ilivyo. Suluhisho nililopata ili lifanye kazi kwa uhakika ni kutumia [kebo ya WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Kisha spika na webcam hufanya kazi bila shida yoyote.

Udhibiti wa mwangaza kwa skrini za Apple (Studio na XDR zote) umejengwa ndani, kwenye vitufe vya kawaida vya mwangaza vya kibodi. Angalia [monita](34-monitors.md#apple-displays).

## Faili

### Ninabadilishaje mahali ambapo picha za skrini au rekodi za skrini huhifadhiwa?

Picha za skrini zilizohifadhiwa huenda kwenye `~/Pictures/Screenshots` kwa chaguo-msingi. Kutumia saraka nyingine, ongeza hii kwenye faili iliyo chini ya `~/.config/uwsm/env.d/` (kama `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Unaweza kufanya vivyo hivyo kwa rekodi za skrini kwa kutumia `OMARCHY_SCREENRECORD_DIR`.

Omasnap, zana ya picha za skrini, huunda saraka yake ya picha za skrini kiotomatiki. Unda saraka ya rekodi za skrini mwenyewe, kisha uwashe upya Omarchy ili mabadiliko yoyote kati ya hayo yaanze kutumika.
