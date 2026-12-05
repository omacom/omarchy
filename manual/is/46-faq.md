# Algengar spurningar

### Hvernig skipti ég á milli lyklaborðsuppsetninga?

Veldu uppsetningarnar sem þú vilt undir _Uppsetning > Lyklaborð > Inntök lyklaborðs_ í Omarchy-valmyndinni, ýttu síðan á `Super + I` til að fletta í gegnum þær, og `Super + Shift + I` til að fara til baka. Stikan sýnir núverandi uppsetningu þína þegar þú ert með fleiri en eina, og þú getur líka smellt á hana til að skipta. Sjá [Lyklaborð, mús, snertiflötur](34-keyboard-mouse-trackpad.md) fyrir frekari upplýsingar.

### Hvernig breyti ég sniði klukkunnar í 12 stunda snið?

Hægrismelltu á klukkuna í stikunni til að fletta í gegnum algengu sniðin, þar á meðal 12 stunda sniðin. Þú getur líka stillt sniðið beint:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Þetta mun birta Sunnudagur 10:55 AM.

### Hvernig breyti ég tímabeltinu mínu?

Keyrðu _Uppsetning > Svæði > Tímabelti_ í Omarchy-valmyndinni og veldu af listanum. Ef tímabeltið er rétt en klukkan sjálf hefur rekið, endurræsir _Uppfærsla > Tími_ tímasamstillinguna fyrir þig.

### Hvernig breyti ég DNS-inu mínu, deili Wi-Fi-inu mínu eða athuga hraða tengingarinnar minnar?

Það er allt að finna í [nettengingu](35-networking.md).

### Hvernig athuga ég hversu hraður diskurinn minn er?

_Kveikja > Hraðapróf > Hraðapróf disks_ mælir les- og skrifhraða í rauntíma á drifinu þínu, eða `omarchy disk speedtest` úr skipanalínunni.

### Hvernig bæti ég við prentara?

Prentun er uppsett og í gangi beint úr kassanum, og þú bætir hverjum prentara við sjálfur úr _Prentstillingum_ í forritaræsinum (`Super + Alt + Space`).

Veldu _Bæta við_, og gefðu því augnablik til að leita: prentari sem er tengdur með USB, og flestir netprentarar, finnast fyrir þig. Ef þinn er ekki á listanum, veldu _Netprentari > Internet Printing Protocol (ipp)_ og sláðu inn vistfang hans — skjár prentarans sjálfs eða vefsíða hans segir þér hvað það er, venjulega eitthvað á borð við `192.168.1.50` með biðröðina `ipp/print`. _Áfram_ býður síðan upp á rekil, þar sem nútímalegur prentari virkar best á rekilausa _IPP Everywhere_ sniðinu og eldri prentari vill rekil eigin gerðar.

Hægrismelltu á prentara og veldu _Stilla sem sjálfgefið_ til að velja þann sem forritin þín grípa fyrst til, og _Eiginleikar_ til að stilla pappírsstærð, tvíhliða prentun og gæði.

Sjálfvirk uppgötvun, þar sem prentarar á netinu birtast án þess að þeim sé bætt við, er tímabundið slökkt á meðan verið er að endurgera hana, og þess vegna er fyrsta skrefið hér að ofan þitt frekar en sjálfvirkt. Að prenta í PDF-skrá virkar án nokkurs prentara.

### Hvernig breyti ég því hvar skjámyndir eða skjáupptökur eru vistaðar?

Vistaðar skjámyndir fara sjálfgefið í `~/Pictures/Screenshots`. Til að nota aðra möppu skaltu bæta þessu við skrá undir `~/.config/uwsm/env.d/` (eins og `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Þú getur gert það sama fyrir skjáupptökur með `OMARCHY_SCREENRECORD_DIR`.

Omasnap býr sjálfkrafa til skjámyndamöppuna sína. Búðu sjálfur til möppuna fyrir skjáupptökur og endurræstu síðan Omarchy til að önnur hvor breytingin á umhverfinu taki gildi.

### Hvernig fæ ég hátalarana + vefmyndavélina til að virka á Apple Studio Display mínum?

Þú myndir halda að þetta ætti allt að virka bara með því að stinga USB C í samband, en því miður er það ekki raunin. Lausnin sem ég hef fundið til að fá þetta til að virka áreiðanlega er að nota [WJESOG DisplayPort + USB-A => USB-C snúruna](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Þá virka hátalarar og vefmyndavél eins og draumur.

Mundu að þú ert með innbyggða birtustýringu í Omarchy fyrir Apple-skjáina (bæði Studio og XDR) með venjulegu birtuhnöppunum á lyklaborðinu.

### Hvernig losna ég við allan auka hugbúnaðinn?

Ef þú vilt ekki forrit eins og Obsidian eða LibreOffice eða eitthvað annað af foruppsetta dótinu geturðu mjög auðveldlega fjarlægt það.

Keyrðu _Fjarlægja > Pakki_ til að sjá hvern einasta pakka sem er uppsettur. Síðan geturðu valið hvaða pakka sem þú vilt fjarlægja með tab og byrjað að fjarlægja allt sem þú hefur valið með return.

Og þú getur notað _Fjarlægja > Vefforrit_ úr Omarchy-valmyndinni til að fjarlægja öll foruppsettu vefforritin sem þú vilt ekki.

Eða keyrðu _Fjarlægja > Foruppsetningar_ til að sópa út öllum foruppsettum viðbótum — vefforritum, TUI-forritum og valfrjálsum forritum — í einu lagi. Flýtilyklarnir sem ræstu þau hverfa með þeim, svo þú situr uppi með hreint borð af bindingum til að fylla með þínum eigin í `~/.config/hypr/bindings.lua`.

---

Fyrir villur og bilaða hluti, sjá [kaflann um bilanaleit](45-troubleshooting.md).
