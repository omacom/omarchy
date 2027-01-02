# Skyndimyndir kerfis

Skyndimynd er vistað afrit af kerfinu þínu sem þú getur ræst aftur í þegar eitthvað bilar. Omarchy tekur eina sjálfkrafa fyrir hverja uppfærslu, svo slæm uppfærsla er aldrei lengra en ein endurræsing frá því að vera afturkölluð. Þú getur tekið þína eigin hvenær sem er með `omarchy snapshot create`.

Skyndimynd nær yfir kerfið, ekki eigin skrár. Hún endurheimtir rótarskráakerfið, þar sem stýrikerfið og pakkar þess búa, en ekki `/home`. Svo hún er lagfæringin fyrir bilaða kerfisuppfærslu, en ekki leið til að endurheimta týndar persónulegar skrár. Til þess þarftu þitt eigið öryggisafrit: sjá [skyndimyndir eru ekki öryggisafrit](#snapshots-are-not-backups).

## Hvaða ræsistjóra ertu með?

Ræsistjórinn er litla forritið sem ræsir Omarchy þegar kveikt er á vélinni, og þar eru líka skyndimyndirnar taldar upp við ræsingu. Omarchy notar annan af tveimur, og skrefin eru mismunandi. Keyrðu `omarchy boot backend` til að sjá hvoran þú ert með:

| Það prentar | Þú ert með | Finnst á |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nýjar UEFI-uppsetningar |
| `limine` | Limine | Eldri uppsetningar, BIOS-vélar og Intel Mac-tölvur |

## Með systemd-boot

1. **Ræstu skyndimyndina.** Veldu _Kerfi > Skyndimyndir_ í Omarchy-valmyndinni (`Super + Space`) og veldu skyndimyndina sem þú vilt ræsa í. Vélin endurræsir sig einu sinni í hana. Ef kerfið ræsist ekki nógu langt til þess skaltu halda `Space` inni meðan vélin ræsist til að sjá ræsivalmyndina, þar sem hver skyndimynd er talin upp með þeirri nýjustu fyrst ásamt Omarchy-útgáfu hennar og dagsetningu.
2. **Prófaðu hana.** Skyndimynd ræsist með tímabundnu lagi ofan á, svo þú getur notað hana eins og venjulega, en allt sem þú breytir er horfið við næstu endurræsingu.
3. **Gerðu hana að kerfinu þínu.** Smelltu á tilkynninguna sem birtist þegar þú skráir þig inn, veldu _Kerfi > Skyndimyndir > Endurheimta þessa skyndimynd_, eða keyrðu `omarchy snapshot restore`. Endurheimtin fer fram meðan vélin endurræsist.

Kerfið eins og það var fyrir endurheimtina er áfram í ræsivalmyndinni sem _Fyrir endurheimt_, og `omarchy snapshot restore backup` setur það til baka.

Frá skipanalínunni:

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy snapshot list` | Listar upp skyndimyndirnar sem þú getur ræst |
| `omarchy snapshot boot 12` | Endurræsir einu sinni í skyndimynd 12 |
| `omarchy snapshot restore 12` | Gerir skyndimynd 12 að kerfinu við næstu endurræsingu |
| `omarchy snapshot restore --cancel` | Breytir skoðun þinni fyrir þá endurræsingu |

## Með Limine

1. **Opnaðu ræsivalmyndina.** Hún er falin sjálfgefið, svo ýttu á einhvern lykil um leið og Limine ræsist til að fá hana fram.
2. **Ræstu skyndimyndina.** Veldu skyndimyndina sem þú vilt ræsa í út frá dagsetningu og útgáfu. Útgáfa Omarchy á þeim tíma sem skyndimyndin var tekin sést neðst í vinstra horninu.

   ![Ræsivalmynd Limine með lista af dagsettum skyndimyndum undir Omarchy](images/snapshots-bootloader.webp)

3. **Gerðu hana að kerfinu þínu.** Þegar þú hefur skráð þig inn birtist tilkynning sem segir þér að þú sért í ræsanlegri skyndimynd. Smelltu á hana til að hefja endurheimtina, eða keyrðu `omarchy snapshot restore`.

   ![Tilkynning sem segir að þú sért í skyndimynd og ættir að endurheimta hana fyrir endurræsingu](images/snapshots-restore.webp)

Limine-uppsetning færist yfir í systemd-boot þegar þú keyrir _Uppsetning > Öryggi > Secure Boot_ (sjá [Secure Boot](49-security.md#secure-boot)). Þá færslu er ekki hægt að afturkalla og hún eyðir skyndimyndunum sem teknar voru fyrir hana, svo vertu viss um að þú þurfir enga þeirra fyrst.

## Hvað endurheimt snertir ekki

Vegna þess að `/home` er ekki rúllað til baka geta tvennt komið þér á óvart eftir endurheimt:

- **Skráasafnið `~/.config` þitt er geymt eins og það er.** Ef þú ert að rúlla til baka í eldri útgáfu af safni eða forriti sem geymir stillingarskrár sínar á nýrra sniði þarftu að laga það í höndunum.
- **Skrá Omarchy yfir hvaða færslur hafa verið keyrðar er líka geymd.** Hún býr í heimasafninu þínu, svo færslur sem keyrðu eftir að skyndimyndin var tekin eru áfram merktar sem búnar, þótt breytingunum sem þær gerðu á rótarskráakerfinu hafi verið rúllað til baka, og næsta `omarchy update` mun ekki keyra þær aftur. Svo ef þú uppfærir aftur eftir endurheimt og eitthvað sem fyrri uppfærsla hafði sett upp vantar enn, þá er það líklega ástæðan.

## Skyndimyndir eru ekki öryggisafrit

Skyndimyndir vernda kerfið, ekki vinnuna þína. Þær innihalda ekki heimasafnið þitt, og þær búa á sama drifi og allt annað, svo þær geta ekki endurheimt skrá sem þú eyddir, og þær eru horfnar ef drifið deyr eða fartölvunni er stolið. Omarchy tekur ekki öryggisafrit af skrám þínum fyrir þig. Þú þarft að velja leið og setja hana upp.

Það sem vert er að geyma er allt í heimasafninu þínu: skjölin þín, myndirnar og verkefnin, stillingarnar þínar í `~/.config`, og lyklarnir þínir í `~/.ssh`. Þrjár auðveldar leiðir til að geyma annað afrit:

- **Samstilltu við skýið.** Settu upp Dropbox með _Setja upp > Þjónusta > Dropbox_ og geymdu skjölin þín í möppu þess. Sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md).
- **Afritaðu á ytra drif.** Tengdu það og athugaðu hvar það birtist í Files. Ef það tengist við `/run/media/$USER/Backup`, keyrðu `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Seinni keyrslur afrita breyttar skrár og geyma skrár sem þú hefur eytt af fartölvunni. Notaðu dulkóðað drif ef þú ert að afrita viðkvæmar skrár eins og SSH-lykla.
- **Afritaðu á aðra vél.** Sama `rsync` virkar yfir SSH: `rsync -a ~/Work/ nas:Work/`. Fyrir möppu sem þú vilt fá speglaða samfellt á meðan þú vinnur, sjá `rsw` í [skeljarföll](28-shell-functions.md).

Kóði er öruggastur þegar honum er ýtt á git remote. Til að vita hvaða stillingarskrár eru þínar að geyma, sjá [dotfiles](44-dotfiles.md).

Hvaða leið sem þú velur, öryggisafrit sem situr í sömu tösku og fartölvan nær aðeins yfir helminginn af því sem getur farið úrskeiðis.
