# Að byrja

Omarchy er sett upp með ISO-skrá. Þú getur valið á milli uppsetningar á öllum diskinum, sem tekur yfir allt drifið, eða uppsetningar í lausu plássi, sem setur Omarchy í óúthlutaða plássið á drifi — þannig ræsir þú tvöfalt við hliðina á Windows eða öðru stýrikerfi (sjá [uppsetning fyrir tvöfalda ræsingu](50-dual-boot-install.md) — athugaðu að þú þarft fyrst að slökkva á BitLocker í Windows). Í báðum tilvikum er sjálfgefið að nota fulla dulkóðun, og valkosturinn fyrir allan diskinn mun þurrka út valda drifið, svo vertu viss um að taka öryggisafrit áður en þú notar drif sem þegar er í notkun!

Á Apple Silicon Mac setur þú þess í stað upp úr macOS, án ISO-skrár eða USB-lykils. Sjá [Omarchy fyrir Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Sæktu Omarchy ISO-skrána](https://omarchy.org/) fyrst, settu hana á USB-lykil (notaðu [Rufus](https://rufus.ie/) á Windows, [balenaEtcher](https://etcher.balena.io/) á Mac eða [caligula](https://github.com/ifd3f/caligula) á Linux) og ræstu af lyklinum.

_Þú verður að slökkva á Secure Boot og/eða TPM í BIOS. Þú verður að slökkva á þessu til að geta sett upp Omarchy. Þetta eru öryggiskerfi frá Microsoft ætluð fyrir Windows og Linux-dreifingar tengdar Microsoft._

Svaraðu síðan stillingarspurningunum og staðfestu þær svona:

 ![install-config](images/install-config.webp)

Veldu síðan drif fyrir uppsetninguna þína, og sestu aftur og horfðu á uppsetningarsýninguna. Þetta getur tekið innan við mínútu á hröðustu nútímavélum, en ætti ekki að taka meira en 5 mínútur, jafnvel á eldri tölvu.

 ![install-done](images/install-done.webp)

Nú ertu tilbúinn í Omarchy!

### Notaðu lyklaborð með snúru eða 2.4ghz!

Full dulkóðun disksins leyfir þér ekki að slá inn lykilorðið af Bluetooth-lyklaborði við ræsingu. Rétt eins og þú getur ekki notað Bluetooth-lyklaborð til að fara inn í BIOS á PC-tölvu. Þú þarft lyklaborð sem annaðhvort notar 2.4ghz-dongle eða snúru (sem er hvort sem er mun þægilegra vegna töfar!). Ég persónulega elska [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Að setja upp fyrir annan eiganda

Ef þú ert að setja upp vél fyrir einhvern annan — fjölskyldumeðlim, nýjan starfsmann, kaupanda — ættir þú ekki að svara persónulegu spurningunum fyrir þeirra hönd. Ýttu á `Ctrl + C` á allra fyrsta skjá uppsetningarforritsins (val á lyklaborði), og Omarchy mun bjóða upp á að undirbúa vélina fyrir annan eiganda í staðinn. Kerfið setur upp strax, en allri persónulegri uppsetningu — uppröðun lyklaborðs, notandanafni, lykilorði — er frestað þar til vélin ræsir í fyrsta skipti. Drifið er samt dulkóðað sjálfgefið, og lykilorðið sem nýi eigandinn velur við þá fyrstu ræsingu verður einnig dulkóðunarlykilorðið. (Vél sem þú hefur þegar verið að nota er líka hægt að afhenda án enduruppsetningar — sjá [að endurstilla tölvuna](48-security.md).)

### Uppsetningar án eftirlits

ISO-skráin getur líka sett upp alveg sjálf — ekkert lyklaborð, enginn töframaður — þegar henni er afhent stillingin á öðru drifi. Það er leiðin til að nota Omarchy sem grunnmynd fyrir VM og vélaflota. Sjá [uppsetningar án eftirlits](51-unattended-installs.md).

### Dulkóðun

Omarchy er alltaf sett upp með dulkóðun. Það er öruggt og ábyrgt val fyrir hverja tölvu sem getur hugsanlega týnst eða verið stolið. Þú vilt ekki að neinn sem hefur aðgang að vélbúnaðinum þínum geti komist yfir gögnin þín!

Fyrir vél sem verður að ræsa án þess að nokkur sé til staðar til að slá inn disklykilorðið, eins og fjarvél eða vél sem þú hefur afhent umboðsaðila, skaltu í staðinn kveikja á [Innritun án lykilorðs](48-security.md#passwordless-login).

### Tungumál

Omarchy talar 50 tungumál — sama safn og omarchy.org — og enska er sjálfgefin. Til að skipta skaltu opna Omarchy-valmyndina og fara í _Uppsetning > Svæði > Tungumál_, eða keyra `omarchy language <code>` í skel (`omarchy language list` sýnir kóðana). Valmyndin, skjáborðið og eigin tilkynningar Omarchy skipta um tungumál strax, og hvert forrit sem þú opnar á eftir fylgir með. Forrit sem þegar voru opin skipta þegar þú endurræsir þau.

Til að halda tungumálinu en skrifa dagsetningar, tíma, tölur, peninga, einingar og pappírsstærðir eins og annað svæði gerir (enska með evrópskum dagsetningum og 24 stunda klukku, til dæmis), skaltu velja svæði undir _Uppsetning > Svæði > Snið_, þar sem hver valkostur sýnir dæmi, eða keyra `omarchy region formats <code>` (`omarchy region formats list` sýnir kóðana). _Sama og tungumál_ fer aftur í snið tungumálsins sjálfs. Eins og tungumálaskipti nær það til forritanna sem þú opnar á eftir.

Omarchy kemur í tveimur útgáfum. Kínaútgáfan er með kínverska spegla Omarchy, og forrit sem virka á meginlandi Kína í stað þeirra sem eru bönnuð, með flýtilyklum þeirra; alþjóðlega útgáfan er allt annað. Uppsetningarforritið velur Kínaútgáfuna út frá tímabelti á meginlandi Kína. Til að skipta skaltu velja _Kína_ eða _Alþjóðleg_ undir _Uppsetning > Svæði > Útgáfa_, eða keyra `omarchy region set cn` eða `omarchy region set global`. Það bætir við forritum og flýtilyklum útgáfunnar og uppfærir kerfið strax frá speglum hennar; þróunartól á borð við npm, pip og Go fylgja eftir næstu endurræsingu þína. Á ARM-vélum halda kerfispakkar áfram að koma frá alþjóðlegu speglunum, þar sem þeir kínversku geyma enn sem komið er aðeins x86-pakka.

### Hjálp ef þú festist

Ef þú festist geturðu yfirleitt fundið einhvern sem er tilbúinn að hjálpa á _#omarchy-help_ rásinni á [Discord-samfélaginu](https://omarchy.org/discord).
