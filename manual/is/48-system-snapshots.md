# Kerfisafrit

Afrit er vistað eintak af kerfinu þínu sem þú getur ræst aftur í þegar eitthvað bilar. Omarchy tekur eitt sjálfkrafa fyrir hverja uppfærslu, svo slæm uppfærsla er aldrei lengra en ein endurræsing í burtu frá því að vera afturkalluð. Þú getur tekið þitt eigið hvenær sem er með `omarchy snapshot create`.

Afrit nær yfir kerfið, ekki eigin skrár þínar. Það endurheimtir rótarskráarkerfið, þar sem stýrikerfið og pakkar þess búa, en ekki `/home`. Svo það er lagfæringin fyrir bilaða kerfisuppfærslu, en ekki leið til að endurheimta týndar persónulegar skrár. Fyrir þær þarftu eigið öryggisafrit: sjá [afrit eru ekki öryggisafrit](#snapshots-are-not-backups).

## Hvaða ræsiforrit ertu með?

Ræsiforritið er litla forritið sem ræsir Omarchy þegar vélin er sett í gang, og þar eru afritin líka skráð við ræsingu. Omarchy notar eitt af tveimur, og skrefin eru mismunandi. Keyrðu `omarchy boot backend` til að sjá hvort þú ert með:

| Það prentar | Þú ert með | Finnst á |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nýjar UEFI-uppsetningar |
| `limine` | Limine | Eldri uppsetningar, BIOS-vélar og Intel Mac-tölvur |

## Með systemd-boot

1. **Ræstu afritið.** Veldu _System > Snapshots_ í Omarchy-valmyndinni (`Super + Space`) og veldu afritið sem þú vilt ræsa í. Vélin endurræsist í það einu sinni. Ef kerfið kemst ekki nógu langt í ræsingu til þess, haltu `Space` inni á meðan vélin ræsist til að sjá ræsivalmyndina, þar sem hvert afrit er skráð með því nýjasta fyrst ásamt Omarchy-útgáfu þess og dagsetningu.
2. **Prófaðu það.** Afrit ræsist með tímabundnu lagi ofan á, svo þú getur notað það eins og venjulega, en allt sem þú breytir er horfið við næstu endurræsingu.
3. **Gerðu það að kerfinu þínu.** Smelltu á tilkynninguna sem birtist þegar þú skráir þig inn, veldu _System > Snapshots > Restore This Snapshot_, eða keyrðu `omarchy snapshot restore`. Endurheimtin fer fram á meðan vélin endurræsist.

Kerfið eins og það var fyrir endurheimtina verður áfram í ræsivalmyndinni sem _Before restore_, og `omarchy snapshot restore backup` setur það aftur í staðinn.

Frá útstöðinni:

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy snapshot list` | Skráir afritin sem þú getur ræst |
| `omarchy snapshot boot 12` | Endurræsir í afrit 12 einu sinni |
| `omarchy snapshot restore 12` | Gerir afrit 12 að kerfinu við næstu endurræsingu |
| `omarchy snapshot restore --cancel` | Breytir ákvörðun þinni fyrir þá endurræsingu |

## Með Limine

1. **Opnaðu ræsivalmyndina.** Hún er falin sjálfgefið, svo ýttu á einhvern lykil um leið og Limine ræsist til að birta hana.
2. **Ræstu afritið.** Veldu afritið sem þú vilt ræsa í út frá dagsetningu og útgáfu. Útgáfa Omarchy á þeim tíma sem afritið var tekið er sýnd í neðra vinstra horninu.

![Ræsivalmynd Limine með lista yfir dagsett afrit undir Omarchy](images/snapshots-bootloader.webp)

3. **Gerðu það að kerfinu þínu.** Þegar þú hefur skráð þig inn birtist tilkynning sem segir þér að þú sért í ræsanlegu afriti. Smelltu á hana til að hefja endurheimtina, eða keyrðu `omarchy snapshot restore`.

![Tilkynning sem segir að þú sért í afriti og ættir að endurheimta það fyrir endurræsingu](images/snapshots-restore.webp)

Limine-uppsetning færist yfir á systemd-boot þegar þú keyrir _Setup > Security > Secure Boot_ (sjá [Secure Boot](49-security.md#secure-boot)). Ekki er hægt að afturkalla þá færslu og hún eyðir afritum sem tekin voru fyrir hana, svo vertu viss um að þú þurfir engin þeirra áður.

## Það sem endurheimt snertir ekki

Vegna þess að `/home` er ekki fært aftur geta tvö atriði komið þér á óvart eftir endurheimt:

- **Mappan þín `~/.config` er geymd eins og hún er.** Ef þú ert að færa þig aftur í eldri útgáfu af forritasafni eða forriti sem geymir stillingarskrár sínar á nýrra sniði þarftu að laga það handvirkt.
- **Skrá Omarchy yfir hvaða flutningar hafa verið keyrðir er líka geymd.** Hún býr í heimamöppunni þinni, svo flutningar sem voru keyrðir eftir að afritið var tekið eru áfram merktir sem kláraðir, jafnvel þótt breytingarnar sem þeir gerðu á rótarskráarkerfinu hafi verið færðar aftur, og næsta `omarchy update` keyrir þá ekki aftur. Svo ef þú uppfærir aftur eftir endurheimt og eitthvað sem fyrri uppfærsla hafði sett upp vantar enn, er það líklega ástæðan.

## Afrit eru ekki öryggisafrit

Afrit vernda kerfið, ekki vinnuna þína. Þau innihalda ekki heimamöppuna þína og þau búa á sama drifi og allt annað, svo þau geta ekki endurheimt skrá sem þú eyddir, og þau eru horfin ef drifið deyr eða fartölvunni er stolið. Omarchy tekur ekki öryggisafrit af skránum þínum fyrir þig. Þú þarft að velja leið og setja hana upp.

Það sem vert er að geyma er allt í heimamöppunni þinni: skjöl þín, myndir og verkefni, stillingar þínar í `~/.config` og lyklar þínir í `~/.ssh`. Þrjár auðveldar leiðir til að geyma annað eintak:

- **Samstilltu við skýið.** Settu upp Dropbox með _Install > Service > Dropbox_ og geymdu skjöl þín í möppu þess. Sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md).
- **Afritaðu á ytra drif.** Tengdu það og athugaðu hvar það birtist í Files. Ef það er tengt við `/run/media/$USER/Backup`, keyrðu `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Síðari keyrslur afrita breyttar skrár og halda skránum sem þú hefur eytt af fartölvunni. Notaðu dulkóðað drif ef þú ert að afrita viðkvæmar skrár eins og SSH-lykla.
- **Afritaðu í aðra vél.** Sama `rsync` virkar yfir SSH: `rsync -a ~/Work/ nas:Work/`. Fyrir möppu sem þú vilt spegla stöðugt á meðan þú vinnur, sjá `rsw` í [skeljarföll](28-shell-functions.md).

Kóði er öruggastur þegar honum er ýtt á fjarlægt git-geymslusvæði. Um hvaða stillingarskrár eru þínar að geyma, sjá [dotfiles](44-dotfiles.md).

Hvora leiðina sem þú velur, þá nær öryggisafrit sem er í sömu tösku og fartölvan aðeins yfir helminginn af því sem getur farið úrskeiðis.
