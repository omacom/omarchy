# Að byrja

Omarchy er sett upp með ISO-skrá. Þú getur valið á milli uppsetningar á öllum diskinum, sem tekur yfir allt drifið, eða uppsetningar í laust pláss, sem setur Omarchy í óúthlutaða plássið á drifi — þannig ræsir þú tvö stýrikerfi á sömu vél, samhliða Windows eða öðru stýrikerfi (sjá [uppsetning með tveimur stýrikerfum](50-dual-boot-install.md) — athugaðu að þú þarft fyrst að slökkva á BitLocker í Windows). Í báðum tilvikum er uppsetningin alltaf að fullu dulkóðuð, og valkosturinn fyrir allan diskinn mun þurrka út valda drifið, svo vertu viss um að taka öryggisafrit áður en þú notar drif sem þegar er í notkun!

Á Apple Silicon Mac setur þú upp frá macOS í staðinn, án ISO-skrár eða USB-lykils. Sjá [Omarchy fyrir Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Sæktu Omarchy ISO-skrána](https://omarchy.org/) fyrst, settu hana á USB-lykil (notaðu [Rufus](https://rufus.ie/) á Windows, [balenaEtcher](https://etcher.balena.io/) á Mac eða [caligula](https://github.com/ifd3f/caligula) á Linux) og ræstu af lyklinum.

Til eru þrjú ISO, svo veldu það sem hentar vélinni þinni:

- **x86** fyrir PC-tölvur með Intel- eða AMD-örgjörva.
- **ARM** fyrir NVIDIA DGX Spark, RTX Spark fartölvur frá ASUS og Dell og Raspberry Pi 4.
- **Snapdragon** fyrir fartölvur með Qualcomm Snapdragon-örgjörva.

Í meginlandi Kína skaltu sækja ISO-skrár Kína-útgáfunnar frá [omarchy.cn](https://omarchy.cn/) í staðinn.

Omarchy styður Secure Boot og þú [setur það upp](48-security.md#secure-boot) þegar Omarchy er komið inn. USB-lykillinn sjálfur getur ekki enn ræst með það kveikt, svo slökktu á **Secure Boot** í UEFI-stillingunum þínum áður en þú ræsir af lyklinum, en hafðu **TPM 2.0** áfram kveikt.

Ertu ekki tilbúinn að setja upp? Ýttu á `Space` á velkomuskjá uppsetningarforritsins til að prófa allt Omarchy skjáborðið án þess að snerta diskana þína. Vélbúnaður vélarinnar þinnar og reklar eru settir upp fyrir lotuna, svo þú getur prófað Wi-Fi, hljóð, þemu og forrit í alvörunni.

Svaraðu síðan stillingaspurningunum og staðfestu þær svona:

 ![install-config](images/install-config.webp)

Veldu síðan drif fyrir uppsetninguna þína, lændu þér aftur og fylgstu með uppsetningarsýningunni. Það getur klárast á innan við mínútu á hraðvirkustu nútímavélum, en ætti ekki að taka meira en 5 mínútur, jafnvel á eldri tölvu.

 ![install-done](images/install-done.webp)

Nú ertu tilbúinn að Omarchy-a!

### Notaðu lyklaborð með snúru eða 2.4ghz lyklaborð!

Dulkóðun alls disksins leyfir þér ekki að slá inn lykilorðið af Bluetooth-lyklaborði við ræsingu. Rétt eins og þú getur ekki notað Bluetooth-lyklaborð til að fara inn í BIOS á PC-tölvu. Þú þarft lyklaborð sem notar annaðhvort 2.4ghz dongle eða snúru (sem er hvort eð er mun þægilegra vegna töfar!). Persónulega elska ég [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Uppsetning fyrir annan eiganda

Ef þú ert að setja vél upp fyrir einhvern annan — fjölskyldumeðlim, nýjan starfsmann, kaupanda — ættir þú ekki að svara persónulegu spurningunum fyrir þeirra hönd. Ýttu á `Ctrl + C` á allra fyrsta skjá uppsetningarforritsins (val á lyklaborði) og Omarchy býður þér þá að undirbúa vélina fyrir annan eiganda í staðinn. Kerfið setur upp strax, en allri persónulegri uppsetningu — uppsetningu lyklaborðs, notandanafni, lykilorði — er frestað þar til vélin ræsir í fyrsta skipti. Drifið er samt dulkóðað og lykilorðið sem nýi eigandinn velur við þá fyrstu ræsingu verður líka dulkóðunarlykilorðið. (Vél sem þú hefur þegar verið að nota er líka hægt að afhenda án enduruppsetningar — sjá [að endurstilla tölvuna](48-security.md).)

### Uppsetningar án viðveru

ISO-skráin getur líka sett upp alveg á eigin vegum — ekkert lyklaborð, enginn leiðsagnarvísir — þegar henni eru afhentar stillingarnar á öðru drifi. Þannig á að meðhöndla Omarchy sem grunnmynd fyrir VMs og vélaflota. Sjá [uppsetningar án viðveru](51-unattended-installs.md).

### Dulkóðun

Omarchy er alltaf sett upp með dulkóðun. Það er örugga, ábyrga valið fyrir hverja þá tölvu sem getur hugsanlega týnst eða verið stolið. Þú vilt ekki að neinn sem hefur aðgang að vélbúnaðinum þínum geti komist í gögnin þín!

Fyrir vél sem þarf að ræsa þegar enginn er á staðnum til að slá inn disklykilorðið, eins og fjartengda vél eða vél sem þú hefur afhent agent, skaltu kveikja á [innskráningu án lykilorðs](48-security.md#passwordless-login) í staðinn.

### Tungumál

Omarchy talar 50 tungumál — sama safn og omarchy.org — og enska er sjálfgefin. Til að skipta skaltu opna Omarchy-valmyndina og fara í _Uppsetning > Svæði > Tungumál_, eða keyra `omarchy language <code>` í skel (`omarchy language list` sýnir kóðana). Valmyndin, skjáborðið og tilkynningar Omarchy sjálfs skipta strax um tungumál og hvert forrit sem þú opnar á eftir fylgir líka með. Forrit sem þegar voru opin skipta þegar þú endurræsir þau.

Til að halda tungumálinu en skrifa dagsetningar, tíma, tölur, peninga, einingar og pappírsstærðir eins og gert er á öðru svæði (enska með evrópskum dagsetningum og 24 stunda klukku, til dæmis), skaltu velja svæði undir _Uppsetning > Svæði > Snið_, þar sem hvert val sýnir dæmi, eða keyra `omarchy region formats <code>` (`omarchy region formats list` sýnir kóðana). _Sama og tungumálið_ fer aftur í eigin snið tungumálsins. Eins og tungumálaskipti nær það til forritanna sem þú opnar á eftir.

Omarchy kemur í tveimur útgáfum. Kína-útgáfan er með Kína-spegla Omarchy og forrit sem virka á meginlandi Kína í stað þeirra sem eru lokuð, með flýtilyklum þeirra; alþjóðlega útgáfan er allt annað. Uppsetningarforritið velur Kína-útgáfuna út frá tímabelti á meginlandi Kína. Til að skipta skaltu velja _Kína_ eða _Alþjóðleg_ undir _Uppsetning > Svæði > Útgáfa_, eða keyra `omarchy region set cn` eða `omarchy region set global`. Það bætir við forritum og flýtilyklum útgáfunnar og uppfærir kerfið strax af speglum hennar; þróunartól á borð við npm, pip og Go fylgja á eftir við næstu endurræsingu þína.

### Hjálp ef þú festist

Ef þú festist geturðu venjulega fundið einhvern sem er tilbúinn að hjálpa á _#omarchy-help_ rásinni á [Discord samfélagsins](https://omarchy.org/discord).
