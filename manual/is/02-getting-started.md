# Að setja upp Omarchy

Á Apple Silicon Mac setur þú upp frá macOS í staðinn, án ISO eða USB-lykils. Sjá [Omarchy fyrir Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Á öðrum studdum vélum setur Omarchy upp af USB-lykli á innan við mínútu á hraðvirkustu nútímavélum og á ekki meira en 5 mínútum jafnvel á eldri tölvu. Uppsetningin er alltaf fulldulkóðuð og uppsetning á öllum diski þurrkar út valda drifið, svo vertu viss um að taka öryggisafrit áður en þú notar drif sem þegar er í notkun!

1. [Sæktu Omarchy ISO](https://omarchy.org/) fyrir vélina þína (sjá [hvaða ISO](#which-iso) hér að neðan).
2. Settu það á USB-lykil. Notaðu [Rufus](https://rufus.ie/) á Windows, [balenaEtcher](https://etcher.balena.io/) á Mac eða [caligula](https://github.com/ifd3f/caligula) á Linux.
3. Slökktu á **Secure Boot** í UEFI-stillingunum þínum (fastbúnaðarskjánum sem eldri tölvur kalla BIOS), en láttu **TPM 2.0** vera á. Omarchy styður Secure Boot, en USB-lykillinn sjálfur getur ekki enn ræst með það virkt, svo þú [setur það upp](49-security.md#secure-boot) þegar Omarchy er komið upp.
4. Ræstu af lyklinum.
5. Svaraðu stillingarspurningunum og staðfestu þær svona:

![Yfirlitstafla uppsetningarforritsins yfir svörin þín, með Já og „Nei, breyta þessu“ fyrir neðan](images/install-config.webp)

6. Veldu drif fyrir uppsetninguna þína, len þú þér aftur og fylgstu með uppsetningarsýningunni.

![Uppsetningarforritið tilkynnir að Omarchy hafi verið sett upp á 2.51 sekúndu, með hnappinum Endurræsa núna](images/install-done.webp)

Nú ertu klár í Omarchy!

Ekki tilbúinn að setja upp? Ýttu á `Space` á velkomuskjá uppsetningarforritsins til að prófa fulla Omarchy-skjáborðið án þess að snerta diskana þína. Vélbúnaður og reklar vélarinnar þinnar eru settir upp fyrir lotuna, svo þú getur prófað Wi-Fi, hljóð, þemu og forrit fyrir alvöru.

### Hvaða ISO

Það eru þrjú ISO, svo veldu það sem hentar vélinni þinni:

- **x86** fyrir tölvur með Intel- eða AMD-örgjörva.
- **ARM** fyrir NVIDIA DGX Spark, RTX Spark fartölvur frá ASUS og Dell og Raspberry Pi 4.
- **Snapdragon** fyrir fartölvur með Qualcomm Snapdragon-örgjörva.

Á meginlandi Kína skaltu sækja ISO Kínaútgáfunnar af [omarchy.cn](https://omarchy.cn/) í staðinn.

### Allur diskur eða tvíræsing

Uppsetningarforritið býður upp á tvenns konar uppsetningu:

- **Uppsetning á öllum diski** tekur yfir allan diskinn og þurrkar hann út.
- **Uppsetning í laust pláss** setur Omarchy í óúthlutað pláss á diski. Þannig tvíræsir þú samhliða Windows eða öðru stýrikerfi. Þú þarft fyrst að slökkva á BitLocker í Windows. Sjá [uppsetning með tvíræsingu](04-dual-boot-install.md).

### Notaðu lyklaborð með snúru eða 2.4ghz!

Dulkóðun alls disksins leyfir þér ekki að slá inn lykilorðið af Bluetooth-lyklaborði við ræsingu, rétt eins og þú getur ekki notað Bluetooth-lyklaborð til að fara inn í BIOS á tölvu. Þú þarft lyklaborð sem annaðhvort notar 2.4ghz-dongle eða snúru (sem er hvort sem er miklu þægilegra hvað töf varðar!). Sjálfur elska ég [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Að setja upp fyrir annan eiganda

Ef þú ert að setja vél upp fyrir einhvern annan (fjölskyldumeðlim, nýjan starfsmann, kaupanda) ættirðu ekki að svara persónulegu spurningunum fyrir þeirra hönd. Ýttu á `Ctrl + C` á allra fyrsta skjá uppsetningarforritsins (lyklaborðsvalinu) og Omarchy mun bjóða upp á að undirbúa vélina fyrir annan eiganda í staðinn.

Kerfið setur upp strax, en allri persónulegri uppsetningu (lyklaborðsuppsetningu, notandanafni, lykilorði) er frestað þar til vélin ræsir í fyrsta sinn. Drifið er samt dulkóðað og lykilorðið sem nýi eigandinn velur við þá fyrstu ræsingu verður dulkóðunarlykilorðið líka.

Vél sem þú hefur þegar verið að nota er líka hægt að afhenda án enduruppsetningar. Sjá [að endurstilla tölvuna](49-security.md).

### Uppsetningar án viðveru

ISO-ið getur líka sett upp alveg sjálft, án lyklaborðs og án leiðsagnarforrits, þegar því er afhent stillingin á öðru drifi. Þannig á að meðhöndla Omarchy sem grunnmynd fyrir VMs og flota véla. Sjá [uppsetningar án viðveru](06-unattended-installs.md).

### Dulkóðun

Það er enginn möguleiki að setja upp án dulkóðunar. Það er örugga, ábyrga valið fyrir hverja tölvu sem getur hugsanlega týnst eða verið stolið. Þú vilt ekki að neinn sem hefur aðgang að vélbúnaðinum þínum geti komist í gögnin þín!

Fyrir vél sem þarf að ræsa þegar enginn er á staðnum til að slá inn disklykilorðið, eins og fjartengda vél eða vél sem þú hefur afhent agent, skaltu kveikja á [innskráningu án lykilorðs](49-security.md#passwordless-login) í staðinn.

### Tungumál

Omarchy talar 50 tungumál, sama safn og omarchy.org, og enska er sjálfgefin. Til að skipta skaltu opna Omarchy-valmyndina og fara í _Uppsetning > Svæði > Tungumál_, eða keyra `omarchy language <code>` í skel (`omarchy language list` sýnir kóðana). Valmyndin, skjáborðið og eigin tilkynningar Omarchy skipta um tungumál strax, og hvert forrit sem þú opnar á eftir fylgir með. Forrit sem þegar voru opin skipta þegar þú endurræsir þau.

![Omarchy-valmyndin skiptir á milli ensku, katalónsku, grísku, pólsku og singalesísku](images/language-menu.webp)

Til að halda tungumálinu en skrifa dagsetningar, tíma, tölur, peninga, einingar og pappírsstærðir eins og annað svæði gerir (enska með evrópskum dagsetningum og 24 stunda klukku, til dæmis), veldu svæði undir _Uppsetning > Svæði > Snið_, þar sem hvert val sýnir sýnishorn, eða keyrðu `omarchy region formats <code>` (`omarchy region formats list` sýnir kóðana). _Sama og tungumál_ fer aftur í snið tungumálsins sjálfs. Eins og tungumálaskipti nær það til forritanna sem þú opnar á eftir.

Omarchy kemur í tveimur útgáfum. Kínaútgáfan er með Kínaspegla Omarchy (netþjónana sem uppfærslur sækja af) og forrit sem virka á meginlandi Kína í stað þeirra sem eru lokuð, með flýtilyklum þeirra. Alþjóðlega útgáfan er allt annað. Uppsetningarforritið velur Kínaútgáfuna út frá tímabelti á meginlandi Kína.

Til að skipta skaltu velja _Kína_ eða _Alþjóðlegt_ undir _Uppsetning > Svæði > Útgáfa_, eða keyra `omarchy region set cn` eða `omarchy region set global`. Það bætir við forritum og flýtilyklum útgáfunnar og uppfærir kerfið af speglum hennar strax; þróunartól á borð við npm, pip og Go fylgja eftir næstu endurræsingu þína.

### Hjálp ef þú festist

Ef þú festist geturðu yfirleitt fundið einhvern sem er til í að hjálpa á _#omarchy-help_ rásinni á [Discord samfélagsins](https://omarchy.org/discord).
