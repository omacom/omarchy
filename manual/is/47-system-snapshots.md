# Kerfismyndir

Við búum til kerfismyndir sjálfkrafa við hverja Omarchy uppfærslu, en ef þú vilt búa til þína eigin geturðu notað `omarchy-snapshot create`.

Hvernig þú ræsir og endurheimtir kerfismynd fer eftir ræsistjóranum sem vélin þín byrjar með. Nýjar UEFI uppsetningar nota systemd-boot; eldri uppsetningar, BIOS vélar og Intel Mac vélar nota Limine. `omarchy-boot-backend` segir þér hvorn þú ert með. Eldri uppsetning færist yfir í systemd-boot þegar þú keyrir _Uppsetning > Öryggi > Secure Boot_ (sjá [Secure Boot](48-security.md#secure-boot)). Ekki er hægt að afturkalla þá færslu og hún eyðir kerfismyndunum sem teknar voru fyrir hana, svo vertu viss um að þú þurfir enga þeirra fyrst.

## Með systemd-boot

Veldu _Kerfi > Kerfismyndir_ í Omarchy valmyndinni og veldu kerfismyndina sem þú vilt ræsa í. Vélin endurræsir sig einu sinni inn í hana. Eða haltu Space inni á meðan vélin ræsir sig til að sjá ræsivalmyndina, þar sem hver kerfismynd er skráð með nýjustu fyrst ásamt Omarchy útgáfu hennar og dagsetningu.

Kerfismynd ræsir með tímabundnu lagi ofan á, svo þú getur notað hana eins og venjulega, en allt sem þú breytir er horfið við næstu endurræsingu. Til að halda henni skaltu gera hana að kerfinu þínu: smelltu á tilkynninguna sem birtist þegar þú skráir þig inn, veldu _Kerfi > Kerfismyndir > Endurheimta þessa kerfismynd_, eða keyrðu `omarchy-snapshot restore`. Endurheimtin fer fram á meðan vélin endurræsir sig. Kerfið eins og það var áður verður áfram í ræsivalmyndinni sem _Fyrir endurheimt_, og `omarchy-snapshot restore backup` setur það aftur til baka.

Frá útstöðinni:

- `omarchy-snapshot list` listar kerfismyndirnar sem þú getur ræst;
- `omarchy-snapshot boot 12` endurræsir einu sinni inn í kerfismynd 12;
- `omarchy-snapshot restore 12` gerir kerfismynd 12 að kerfinu við næstu endurræsingu, og `omarchy-snapshot restore --cancel` lætur þig skipta um skoðun fyrir þá endurræsingu.

## Með Limine

Til að ræsa og endurheimta kerfismynd velur þú hana í Limine ræsistjóranum. Ræsivalmyndin helst falin sjálfgefið, svo ýttu á einhvern lykil um leið og Limine byrjar til að fá hana fram.

Á þeim skjá skaltu velja kerfismyndina sem þú vilt ræsa í út frá dagsetningu og útgáfu. Útgáfu Omarchy á þeim tíma sem kerfismyndin var tekin má sjá neðst í vinstra horninu.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Þegar þú ert kominn inn mun tilkynning skjóta upp kollinum og láta þig vita að þú sért í ræsanlegri kerfismynd og ef þú smellir á hana hefst endurheimtarferlið. Að öðrum kosti geturðu notað `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Hvað endurheimt nær yfir

Endurheimt færir rótarskráarkerfið þitt til baka, en ekki `/home` þitt. Svo hún virkar til að afturkalla bilaða kerfisuppfærslu, en ekki til að endurheimta týndar persónulegar skrár.

Þetta þýðir líka að `~/.config` mappan þín helst eins og hún er. Svo ef þú ert að fara til baka í eldri útgáfu af safni eða forriti sem geymir stillingaskrár á nýju sniði þarftu að laga það handvirkt.

Sama gildir um eigin skrá Omarchy yfir hvaða tilfærslur hafa þegar keyrt: hún býr í heimamöppunni þinni, svo hún lifir endurheimtina af. Tilfærslur sem keyrðu eftir að kerfismyndin var tekin haldast merktar sem búnar, þótt breytingunum sem þær gerðu á rótarskráarkerfinu hafi verið velt til baka, og næsta `omarchy update` mun ekki keyra þær aftur. Svo ef þú uppfærir aftur eftir endurheimt og eitthvað sem fyrri uppfærsla hafði sett upp vantar enn, er það líklega ástæðan.
