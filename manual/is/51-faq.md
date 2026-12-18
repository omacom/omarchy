# Algengar spurningar

Stutt svör við spurningunum sem fólk spyr á fyrstu vikunum, með tengli á kaflann sem segir alla söguna. Ef eitthvað er bilað frekar en óþekkt, sjá [Úrræðaleit](50-troubleshooting.md).

## Fyrsti dagurinn

### Hvernig opna ég valmyndina eða ræsi forrit?

Ýttu á `Super + Space`. Það opnar Omarchy-valmyndina, sem er líka forritaræsirinn: byrjaðu að skrifa nafn forrits og ýttu á `Enter`. `Super + Alt + Space` sýnir öll forrit sem rúðunet. Sjá [glugga og vinnusvæði](08-navigation.md).

### Hvernig loka ég glugga?

`Super + W`. Sjá [glugga og vinnusvæði](08-navigation.md) um að færa, breyta stærð og allt hitt.

### Hvernig sé ég alla flýtilyklana?

`Super + K` sýnir alla helstu á skjánum. Sjá [flýtilykla](10-hotkeys.md) fyrir fullan lista.

### Hvernig set ég upp forrit?

Veldu _Setja upp > Pakki_ í Omarchy-valmyndinni og skrifaðu nafn þess. Ef það er ekki þar, prófaðu _Setja upp > AUR_. Sjá [að setja upp og fjarlægja hugbúnað](17-other-packages.md).

### Hvernig losna ég við allan auka hugbúnaðinn?

Ef þú vilt ekki forrit eins og Obsidian eða LibreOffice eða neitt annað af fyriruppsetta efninu, geturðu mjög auðveldlega fjarlægt það:

- **Einn pakki í einu:** keyrðu _Fjarlægja > Pakki_ til að sjá hvern pakka sem er uppsettur. Veldu þá sem þú vilt fjarlægja með `Tab`, fjarlægðu síðan allt sem þú hefur valið með `Return`.
- **Vefforrit:** notaðu _Fjarlægja > Vefforrit_ til að fjarlægja þau fyriruppsettu vefforrit sem þú vilt ekki.
- **Allt í einu:** keyrðu _Fjarlægja > Fyriruppsett_ til að sópa út öllum fyriruppsettum aukahlutum (vefforritum, TUI-forritum og valfrjálsum forritum) í einu lagi. Flýtilyklarnir sem ræstu þau hverfa með þeim, svo þú situr eftir með hreint borð af bindingum til að fylla með þínum eigin undir _Uppsetning > Lyklaborð > Lyklabindingar_.

### Hvernig afturkalla ég uppfærslu sem fór úrskeiðis?

Ræstu aftur í skyndimyndina sem Omarchy tók fyrir uppfærsluna. Sjá [kerfisskyndimyndir](48-system-snapshots.md).

### Hvernig breyti ég lykilorðinu mínu?

_Uppfærsla > Lykilorð_ í Omarchy-valmyndinni breytir innskráningarlykilorðinu þínu og diskalykilorðinu saman. Sjá [öryggi](49-security.md#changing-your-passwords).

### Hvernig keyri ég Omarchy við hlið Windows?

Sjá [tvöföld ræsing með Windows](04-dual-boot-install.md). Til að keyra Windows inni í Omarchy í staðinn, sjá [Windows VM](24-windows-vm.md).

## Lyklaborð, klukka og svæði

### Hvernig skipti ég á milli lyklaborðsuppsetninga?

Veldu uppsetningarnar sem þú vilt undir _Uppsetning > Lyklaborð > Lyklaborðsinntök_ í Omarchy-valmyndinni, ýttu síðan á `Super + I` til að fletta í gegnum þær, og `Super + Shift + I` til að fara til baka. Efri stikan sýnir núverandi uppsetningu þegar þú hefur fleiri en eina, og þú getur líka smellt á hana til að skipta. Sjá [Lyklaborð, mús, snertiflötur](35-keyboard-mouse-trackpad.md).

### Hvernig breyti ég klukkusniðinu í 12 stunda?

Hægrismelltu á klukkuna á efri stikunni til að fletta í gegnum algengu sniðin, þar á meðal 12 stunda sniðin. Þú getur líka stillt sniðið beint:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Þetta sýnir sunnudag 10:55 AM.

### Hvernig breyti ég tímabeltinu mínu?

Keyrðu _Uppsetning > Svæði > Tímabelti_ í Omarchy-valmyndinni og veldu af listanum. Ef tímabeltið er rétt en klukkan sjálf hefur rekið, endurræsir _Uppfærsla > Tími_ tímasamstillinguna fyrir þig.

## Net og diskar

### Hvernig breyti ég DNS-inu mínu, deili Wi-Fi-inu mínu eða athuga hraða tengingarinnar minnar?

DNS er undir _Uppsetning > Net > DNS_, _Uppsetning > Net > QR Code_ sýnir kóða sem sími getur skannað til að tengjast Wi-Fi-inu þínu, og _Kveikja > Hraðapróf > Nethraðapróf_ mælir tenginguna þína. Sjá [nettengingar](36-networking.md).

### Hvernig athuga ég hversu hraður diskurinn minn er?

_Kveikja > Hraðapróf > Diskhraðapróf_ mælir lifandi lestr- og skrifhraða á drifinu þínu, eða `omarchy disk speedtest` úr útstöðinni.

## Prentarar og skjáir

### Hvernig bæti ég við prentara?

Prentun er uppsett og í gangi beint úr kassanum, en prentarar á netinu birtast ekki af sjálfu sér, svo þú bætir hverjum og einum við sjálfur:

1. Opnaðu _Prentstillingar_ úr forritarúðunetinu (`Super + Alt + Space`).
2. Veldu _Bæta við_, og gefðu því augnablik til að leita. Prentari tengdur með USB, og flestir netprentarar, finnast fyrir þig.
3. Ef þinn er ekki á listanum, veldu _Netprentari > Internet Printing Protocol (ipp)_ og sláðu inn vistfang hans. Skjár prentarans sjálfs eða vefsíða hans segir þér hvað það er, venjulega eitthvað á borð við `192.168.1.50` með biðröðina `ipp/print`.
4. Veldu _Áfram_ og veldu rekil. Nútímaprentari virkar best á rekilalausa _IPP Everywhere_ sniðinu, og eldri prentari vill rekil eigin gerðar.

Hægrismelltu á prentara og veldu _Setja sem sjálfgefið_ til að velja hvaða prentara forritin þín leita fyrst til, og _Eiginleikar_ til að stilla pappírsstærð, tvíhliða prentun og gæði.

Að prenta í PDF-skrá virkar án nokkurs prentara yfirleitt.

### Hvernig fæ ég hátalarana + vefmyndavélina til að virka á Apple Studio Display skjánum mínum?

Þú myndir halda að allt ætti að virka bara með því að stinga USB-C í samband, en því miður er það ekki raunin. Lausnin sem ég hef fundið til að láta þetta virka áreiðanlega er að nota [WJESOG DisplayPort + USB-A => USB-C snúruna](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Þá virka hátalarar og vefmyndavél eins og smurt.

Birtustýring fyrir Apple skjái (bæði Studio og XDR) er innbyggð, á venjulegu birtulyklum lyklaborðsins. Sjá [skjái](34-monitors.md#apple-displays).

## Skrár

### Hvernig breyti ég hvar skjámyndir eða skjámupptökur eru vistaðar?

Vistaðar skjámyndir fara í `~/Pictures/Screenshots` sjálfgefið. Til að nota aðra möppu, bættu þessu við skrá undir `~/.config/uwsm/env.d/` (eins og `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Þú getur gert það sama fyrir skjámupptökur með því að nota `OMARCHY_SCREENRECORD_DIR`.

Omasnap, skjámyndatólið, býr til skjámyndamöppuna sína sjálfkrafa. Búðu til skjámupptökumöppuna sjálfur, endurræstu síðan Omarchy til að hvor breytingin sem er taki gildi.
