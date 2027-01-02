# Algengar spurningar

Stutt svör við spurningunum sem fólk spyr á fyrstu vikunum, með tengli á kaflann sem fjallar um allt málið. Ef eitthvað er bilað frekar en óþekkt, sjá [Úrræðaleit](50-troubleshooting.md).

## Fyrsti dagurinn

### Hvernig opna ég valmyndina eða ræsi forrit?

Ýttu á `Super + Space`. Það opnar Omarchy-valmyndina, sem er líka ræsir forrita: byrjaðu að skrifa nafn forrits og ýttu á `Enter`. `Super + Alt + Space` sýnir öll forrit sem yfirlit. Sjá [glugga og vinnusvæði](08-navigation.md).

### Hvernig loka ég glugga?

`Super + W`. Sjá [glugga og vinnusvæði](08-navigation.md) um að færa, breyta stærð og hitt.

### Hvernig sé ég alla flýtilyklana?

`Super + K` sýnir alla helstu á skjánum. Sjá [flýtilykla](10-hotkeys.md) fyrir fulla yfirlitið.

### Hvernig set ég upp forrit?

Veldu _Setja upp > Pakki_ í Omarchy-valmyndinni og skrifaðu nafn þess. Ef það er ekki þar skaltu prófa _Setja upp > AUR_. Sjá [að setja upp og fjarlægja hugbúnað](17-other-packages.md).

### Hvernig losna ég við allan auka hugbúnaðinn?

Ef þú vilt ekki forrit eins og Obsidian eða LibreOffice eða neitt annað foruppsett efni geturðu mjög auðveldlega fjarlægt það:

- **Einn pakka í einu:** keyrðu _Fjarlægja > Pakki_ til að sjá alla pakka sem eru uppsettir. Veldu þá sem þú vilt fjarlægja með `Tab` og fjarlægðu síðan allt sem þú hefur valið með `Return`.
- **Vefforrit:** notaðu _Fjarlægja > Vefforrit_ til að fjarlægja þau foruppsettu vefforrit sem þú vilt ekki.
- **Allt í einu:** keyrðu _Fjarlægja > Foruppsett_ til að sópa út öllum foruppsettum viðbótum (vefforritum, TUI-forritum og valfrjálsum forritum) í einu lagi. Flýtilyklarnir sem ræstu þau hverfa með þeim, svo þú situr eftir með hreint borð af lyklabindingum til að fylla með þínum eigin undir _Uppsetning > Lyklaborð > Lyklabindingar_.

### Hvernig afturkalla ég uppfærslu sem fór úrskeiðis?

Ræstu aftur í skyndimyndina sem Omarchy tók fyrir uppfærsluna. Sjá [skyndimyndir kerfis](48-system-snapshots.md).

### Hvernig breyti ég lykilorðinu mínu?

_Uppfæra > Lykilorð_ í Omarchy-valmyndinni breytir innskráningarlykilorðinu þínu og diskalykilorðinu saman. Sjá [öryggi](49-security.md#changing-your-passwords).

### Hvernig keyri ég Omarchy við hlið Windows?

Sjá [tvöfalda ræsingu með Windows](04-dual-boot-install.md). Til að keyra Windows inni í Omarchy í staðinn, sjá [Windows VM](24-windows-vm.md).

## Lyklaborð, klukka og svæði

### Hvernig skipti ég á milli lyklaborðsuppsetninga?

Veldu uppsetningarnar sem þú vilt undir _Uppsetning > Lyklaborð > Uppsetningar_ í Omarchy-valmyndinni, ýttu síðan á `Super + I` til að fara í gegnum þær og `Super + Shift + I` til að fara til baka. Efri stikan sýnir núverandi uppsetningu þegar þú ert með fleiri en eina og þú getur líka smellt á hana til að skipta. Sjá [Lyklaborð, mús, snertiflötur](35-keyboard-mouse-trackpad.md).

### Hvernig breyti ég klukkunni í 12 stunda snið?

Hægrismelltu á klukkuna á efri stikunni til að fara í gegnum algengu sniðin, þar á meðal 12 stunda sniðin. Þú getur líka stillt sniðið beint:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Þetta birtir sunnudag 10:55 AM.

### Hvernig breyti ég tímabeltinu mínu?

Keyrðu _Uppsetning > Svæði > Tímabelti_ í Omarchy-valmyndinni og veldu af listanum. Þegar þú ferðast tekur Omarchy eftir því að staðartíminn er annar og býður upp á að skipta. Ef tímabeltið er rétt en klukkan sjálf hefur rekið endurræsir _Uppfæra > Tími_ samstillingu tímans fyrir þig.

## Net og diskar

### Hvernig breyti ég DNS, deili Wi-Fi mínu eða athuga hraða tengingarinnar?

DNS er undir _Uppsetning > Net > DNS_, _Uppsetning > Net > QR-kóði_ sýnir kóða sem sími getur skannað til að tengjast Wi-Fi þínu og _Aðgerðir > Hraðapróf > Net_ mælir tenginguna þína. Sjá [netkerfi](36-networking.md).

### Hvernig athuga ég hversu hraður diskurinn minn er?

_Aðgerðir > Hraðapróf > Diskur_ mælir lifandi lestrar- og skrifhraða á drifinu þínu, eða `omarchy disk speedtest` úr útstöðinni.

## Prentarar og skjáir

### Hvernig bæti ég við prentara?

Prentun er sett upp og í gangi beint úr kassanum, en prentarar á netinu birtast ekki af sjálfu sér, svo þú þarft að bæta hverjum og einum við:

1. Opnaðu _Prentstillingar_ úr forritayfirlitinu (`Super + Alt + Space`).
2. Veldu _Bæta við_ og gefðu því augnablik til að leita. Prentari sem er tengdur með USB og flestir netprentarar finnast fyrir þig.
3. Ef þinn er ekki á listanum skaltu velja _Netprentari > Internet Printing Protocol (ipp)_ og slá inn heimilisfang hans. Skjár prentarans eða vefsíða hans segir þér hvað það er, venjulega eitthvað á borð við `192.168.1.50` með biðröðina `ipp/print`.
4. Veldu _Áfram_ og veldu rekil. Nútímaprentari virkar best á rekilausa _IPP Everywhere_ sniðinu og eldri prentari vill rekil viðkomandi gerðar.

Hægrismelltu á prentara og veldu _Setja sem sjálfgefinn_ til að velja þann sem forritin þín grípa fyrst í og _Eiginleikar_ til að stilla pappírsstærð, tvíhliða prentun og gæði.

Að prenta í PDF-skrá virkar án nokkurs prentara.

### Hvernig fæ ég hátalarana + vefmyndavélina til að virka á Apple Studio Display mínum?

Maður skyldi halda að allt virkaði bara með því að stinga USB-C í samband, en því miður er það ekki raunin. Lausnin sem ég hef fundið til að láta þetta virka áreiðanlega er að nota [WJESOG DisplayPort + USB-A => USB-C snúruna](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Þá virka hátalarar og vefmyndavél eins og smurt.

Birtustjórnun fyrir Apple-skjái (bæði Studio og XDR) er innbyggð, á venjulegum birtustillingarlyklum lyklaborðsins. Sjá [skjái](34-monitors.md#apple-displays).

## Skrár

### Hvernig breyti ég því hvar skjámyndir eða skjáupptökur eru vistaðar?

Vistaðar skjámyndir fara sjálfgefið í `~/Pictures/Screenshots`. Til að nota aðra möppu skaltu bæta þessu við skrá undir `~/.config/uwsm/env.d/` (eins og `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Þú getur gert það sama fyrir skjáupptökur með `OMARCHY_SCREENRECORD_DIR`.

Omasnap, skjámyndatólið, býr sjálfkrafa til skjámyndamöppuna sína. Búðu sjálfur til skjáupptökumöppuna og endurræstu síðan Omarchy til að hvor breytingin sem er taki gildi.
