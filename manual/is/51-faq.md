# Algengar spurningar

Stutt svör við spurningunum sem fólk spyr á fyrstu vikunum, með tengli á kaflann sem fjallar um efnið í heild. Ef eitthvað er bilað frekar en óþekkt, sjá [Úrræðaleit](50-troubleshooting.md).

## Fyrsti dagurinn

### Hvernig opna ég valmyndina eða ræsi forrit?

Ýttu á `Super + Space`. Það opnar Omarchy-valmyndina, sem er líka ræsir forrita: byrjaðu að skrifa nafn forrits og ýttu á `Enter`. `Super + Alt + Space` sýnir öll forrit í hnitaneti. Sjá [glugga og vinnusvæði](08-navigation.md).

### Hvernig loka ég glugga?

`Super + W`. Sjá [glugga og vinnusvæði](08-navigation.md) til að færa, breyta stærð og fleira.

### Hvernig sé ég alla flýtilyklana?

`Super + K` sýnir alla helstu flýtilyklana á skjánum. Sjá [flýtilykla](10-hotkeys.md) fyrir ítarlega yfirlit.

### Hvernig set ég upp forrit?

Veldu _Install > Package_ í Omarchy-valmyndinni og skrifaðu nafn þess. Ef það er ekki þar skaltu prófa _Install > AUR_. Sjá [að setja upp og fjarlægja hugbúnað](17-other-packages.md).

### Hvernig losna ég við allan auka hugbúnaðinn?

Ef þú vilt ekki forrit eins og Obsidian eða LibreOffice eða neitt annað af foruppsetta dótinu geturðu mjög auðveldlega fjarlægt það:

- **Einn pakka í einu:** opnaðu _Remove > Package_ til að sjá alla pakka sem eru uppsettir. Veldu þá sem þú vilt fjarlægja með `Tab`, fjarlægðu síðan allt sem þú hefur valið með `Return`.
- **Vefforrit:** notaðu _Remove > Web App_ til að fjarlægja öll foruppsett vefforrit sem þú vilt ekki.
- **Allt í einu:** keyrðu _Remove > Preinstalls_ til að sópa út öllum foruppsettum aukahlutum (vefforritum, TUI-forritum og valfrjálsum forritum) í einni umferð. Flýtilyklarnir sem ræstu þau hverfa með þeim, svo þú situr uppi með hreint borð af bindingum sem þú getur fyllt með þínum eigin undir _Setup > Keyboard > Keybindings_.

### Hvernig afturkalla ég uppfærslu sem fór úrskeiðis?

Ræstu aftur í skyndimyndina sem Omarchy tók fyrir uppfærsluna. Sjá [skyndimyndir kerfis](48-system-snapshots.md).

### Hvernig breyti ég lykilorðinu mínu?

_Update > Password_ í Omarchy-valmyndinni breytir innskráningarlykilorðinu þínu og disklykilorðinu saman. Sjá [öryggi](49-security.md#changing-your-passwords).

### Hvernig keyri ég Omarchy samhliða Windows?

Sjá [tvöföld ræsing með Windows](04-dual-boot-install.md). Til að keyra Windows inni í Omarchy í staðinn, sjá [Windows VM](24-windows-vm.md).

## Lyklaborð, klukka og svæði

### Hvernig skipti ég á milli lyklaborðsuppsetninga?

Veldu uppsetningarnar sem þú vilt undir _Setup > Keyboard > Layouts_ í Omarchy-valmyndinni, ýttu síðan á `Super + I` til að fletta í gegnum þær og `Super + Shift + I` til að fara til baka. Efri stikan sýnir núverandi uppsetningu þína þegar þú ert með fleiri en eina og þú getur líka smellt á hana til að skipta. Sjá [Lyklaborð, mús, snertiflötur](35-keyboard-mouse-trackpad.md).

### Hvernig breyti ég klukkusniðinu í 12 stunda snið?

Hægrismelltu á klukkuna í efri stikunni til að fletta í gegnum algengu sniðin, þar á meðal 12 stunda sniðin. Þú getur líka stillt sniðið beint:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Þetta mun sýna sunnudag 10:55 AM.

### Hvernig breyti ég tímabeltinu mínu?

Opnaðu _Setup > Region > Timezone_ í Omarchy-valmyndinni og veldu af listanum. Ef tímabeltið er rétt en klukkan sjálf hefur hnikast til, endurræsir _Update > Time_ tímassamstillinguna fyrir þig.

## Net og diskar

### Hvernig breyti ég DNS-inu mínu, deili Wi-Fi-inu mínu eða athuga hraða tengingarinnar minnar?

DNS er undir _Setup > Network > DNS_, _Setup > Network > QR Code_ sýnir kóða sem sími getur skannað til að tengjast Wi-Fi-inu þínu og _Trigger > Speed Test > Network_ mælir tenginguna þína. Sjá [nettengingar](36-networking.md).

### Hvernig athuga ég hversu hraður diskurinn minn er?

_Trigger > Speed Test > Disk_ mælir raunhraða lesturs og skrifa á drifinu þínu, eða `omarchy disk speedtest` frá útstöðinni.

## Prentarar og skjáir

### Hvernig bæti ég við prentara?

Prentun er uppsett og í gangi beint úr kassanum, en prentarar á netinu birtast ekki af sjálfu sér, svo þú bætir hverjum og einum við sjálfur:

1. Opnaðu _Print Settings_ úr hnitaneti forrita (`Super + Alt + Space`).
2. Veldu _Add_ og gefðu því smá stund til að leita. Prentari sem er tengdur með USB og flestir netprentarar finnast fyrir þig.
3. Ef þinn er ekki á listanum skaltu velja _Network Printer > Internet Printing Protocol (ipp)_ og slá inn vistfang hans. Skjár prentarans sjálfs eða vefsíða hans segir þér hvað það er, venjulega eitthvað eins og `192.168.1.50` með biðröðina `ipp/print`.
4. Veldu _Forward_ og veldu rekil. Nútímaprentari virkar best á reklalausa _IPP Everywhere_ sniðinu og eldri prentari vill eigin rekil gerðarinnar.

Hægrismelltu á prentara og veldu _Set as Default_ til að velja hvaða prentara forritin þín nota fyrst og _Properties_ til að stilla pappírsstærð, tvíhliða prentun og gæði.

Að prenta í PDF-skrá virkar án nokkurs prentara.

### Hvernig fæ ég hátalarana + vefmyndavélina til að virka á Apple Studio Display mínum?

Maður myndi halda að allt ætti að virka bara með því að stinga USB-C í samband, en því miður er það ekki raunin. Lausnin sem ég hef fundið til að láta þetta virka áreiðanlega er að nota [WJESOG DisplayPort + USB-A => USB-C snúruna](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Þá virka hátalarar og vefmyndavél eins og smurt.

Birtustýring fyrir Apple-skjái (bæði Studio og XDR) er innbyggð, á venjulegu birtulyklunum á lyklaborðinu. Sjá [skjái](34-monitors.md#apple-displays).

## Skrár

### Hvernig breyti ég því hvar skjámyndir eða skjáupptökur eru vistaðar?

Vistaðar skjámyndir fara sjálfgefið í `~/Pictures/Screenshots`. Til að nota aðra möppu skaltu bæta þessu við skrá undir `~/.config/uwsm/env.d/` (eins og `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Þú getur gert það sama fyrir skjáupptökur með því að nota `OMARCHY_SCREENRECORD_DIR`.

Omasnap, skjámyndatólið, býr til skjámyndamöppuna sína sjálfkrafa. Búðu til skjáupptökumöppuna sjálfur og endurræstu síðan Omarchy til að önnur hvor breytingin taki gildi.
