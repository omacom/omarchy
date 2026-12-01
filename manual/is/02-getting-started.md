# Að byrja

Omarchy er sett upp með ISO-skrá. Þú getur valið á milli uppsetningar á öllum diskinum, sem tekur yfir allt drifið, eða uppsetningar í laust pláss, sem setur Omarchy í óúthlutaða plássið á drifi — þannig geturðu ræst tvöfalt við hliðina á Windows eða öðru stýrikerfi (sjá [uppsetning fyrir tvöfalda ræsingu](50-dual-boot-install.md) — athugaðu að þú þarft fyrst að slökkva á BitLocker í Windows). Hvorn kostinn sem þú velur er sjálfgefið að nota fulla dulritun, og kosturinn fyrir allan diskinn mun þurrka út valda drifið, svo vertu viss um að taka öryggisafrit áður en þú notar drif sem þegar er í notkun!

Á Apple Silicon Mac seturðu í staðinn upp frá macOS, án ISO-skrár eða USB-lykils. Sjá [Omarchy fyrir Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Sæktu Omarchy ISO-skrána](https://omarchy.org/) fyrst, settu hana á USB-lykil (notaðu [Rufus](https://rufus.ie/) á Windows, [balenaEtcher](https://etcher.balena.io/) á Mac eða [caligula](https://github.com/ifd3f/caligula) á Linux) og ræstu af lyklinum.

_Þú verður að slökkva á Secure Boot og/eða TPM í BIOS. Þú verður að slökkva á þessu til að geta sett upp Omarchy. Þetta eru öryggiskerfi frá Microsoft sem eru ætluð fyrir Windows og Linux-dreifingar sem tengjast Microsoft._

Svaraðu síðan spurningunum um stillingar og staðfestu þær svona:

 ![install-config](images/install-config.webp)

Veldu síðan drif fyrir uppsetninguna þína, sestu aftur og fylgstu með uppsetningarsýningunni. Þetta getur tekið innan við mínútu á hraðvirkustu nútímavélunum, en ætti ekki að taka meira en 5 mínútur, jafnvel á eldri tölvu.

 ![install-done](images/install-done.webp)

Nú ertu tilbúinn í Omarchy!

### Notaðu lyklaborð með snúru eða 2.4ghz!

Með fullri dulritun disksins geturðu ekki slegið inn lykilorðið af Bluetooth-lyklaborði við ræsingu. Rétt eins og þú getur ekki notað Bluetooth-lyklaborð til að fara inn í BIOS á PC-tölvu. Þú þarft lyklaborð sem annaðhvort notar 2.4ghz-dongle eða snúru (sem er hvort sem er mun betra fyrir töf!). Ég persónulega elska [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Uppsetning fyrir annan eiganda

Ef þú ert að setja upp vél fyrir einhvern annan — fjölskyldumeðlim, nýjan starfsmann, kaupanda — ættirðu ekki að svara persónulegu spurningunum fyrir þeirra hönd. Ýttu á `Ctrl + C` á allra fyrsta skjá uppsetningarforritsins (val á lyklaborði), og Omarchy mun bjóðast til að undirbúa vélina fyrir annan eiganda í staðinn. Kerfið setur upp strax, en allri persónulegri uppsetningu — uppsetningu lyklaborðs, notandanafni, lykilorði — er frestað þar til vélin ræsir í fyrsta skipti. Drifið er þrátt fyrir það dulritað sjálfgefið, og lykilorðið sem nýi eigandinn velur við þá fyrstu ræsingu verður líka dulritunarlykilorðið. (Vél sem þú hefur þegar verið að nota er líka hægt að afhenda án enduruppsetningar — sjá [að endurstilla tölvuna](48-security.md).)

### Uppsetningar án eftirlits

ISO-skráin getur líka sett upp alveg sjálf — ekkert lyklaborð, enginn töframaður — þegar henni er afhent stillingin hennar á öðru drifi. Þannig á að meðhöndla Omarchy sem grunnmynd fyrir VM og vélaflota. Sjá [uppsetningar án eftirlits](51-unattended-installs.md).

### Dulritun

Omarchy er alltaf sett upp með dulritun. Það er öruggi, ábyrgi kosturinn fyrir hverja þá tölvu sem getur hugsanlega týnst eða verið stolið. Þú vilt ekki að neinn sem hefur aðgang að vélbúnaðinum þínum geti komist í gögnin þín!

Fyrir vél sem þarf að ræsa þegar enginn er til staðar til að slá inn lykilorð disksins, eins og fjartengda vél eða vél sem þú hefur afhent agent, skaltu í staðinn kveikja á [Innskráning án lykilorðs](48-security.md#passwordless-login).

### Tungumál

Omarchy talar 50 tungumál — sama safnið og omarchy.org — og enska er sjálfgefin. Til að skipta skaltu opna Omarchy-valmyndina og fara í _Uppsetning > Svæði > Tungumál_, eða keyra `omarchy language <code>` í skipanalínu (`omarchy language list` sýnir kóðana). Valmyndin, skjáborðið og tilkynningar frá Omarchy sjálfu skipta um tungumál strax, og hvert forrit sem þú opnar á eftir fylgir líka með. Forrit sem þegar voru opin skipta þegar þú endurræsir þau.

Til að halda tungumálinu en skrifa dagsetningar, tíma, tölur, peninga, einingar og pappírsstærðir eins og gert er á öðru svæði (enska með evrópskum dagsetningum og 24 stunda klukku, til dæmis), skaltu velja svæði undir _Uppsetning > Svæði > Snið_, þar sem hver kostur sýnir dæmi, eða keyra `omarchy region formats <code>` (`omarchy region formats list` sýnir kóðana). _Sama og tungumál_ fer aftur í snið tungumálsins sjálfs. Líkt og þegar skipt er um tungumál nær þetta til forritanna sem þú opnar á eftir.

Omarchy kemur í tveimur útgáfum. Kína-útgáfan er með Kína-spegla Omarchy og forrit sem virka á meginlandi Kína í stað þeirra sem eru bönnuð, með flýtilyklum þeirra; alþjóðlega útgáfan er allt annað. Uppsetningarforritið velur Kína-útgáfuna út frá tímabelti á meginlandi Kína. Til að skipta skaltu velja _Kína_ eða _Alþjóðlegt_ undir _Uppsetning > Svæði > Útgáfa_, eða keyra `omarchy region set cn` eða `omarchy region set global`. Það bætir við forritum og flýtilyklum útgáfunnar og uppfærir kerfið af speglum hennar strax; þróunartól á borð við npm, pip og Go fylgja eftir næstu endurræsingu þína.

### Hjálp ef þú festist

Ef þú festist geturðu yfirleitt fundið einhvern sem er tilbúinn að hjálpa á _#omarchy-help_ rásinni á [Discord samfélagsins](https://omarchy.org/discord).
