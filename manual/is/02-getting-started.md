# Að byrja

Omarchy er sett upp með ISO-skrá. Þú getur valið á milli uppsetningar á öllum diskinum, sem tekur yfir allan diskinn, eða uppsetningar í lausu plássi, sem setur Omarchy í óúthlutað pláss á diski — þannig ræsir þú tvöfalt við hliðina á Windows eða öðru stýrikerfi (sjá [uppsetningu fyrir tvöfalda ræsingu](50-dual-boot-install.md) — athugaðu að þú þarft fyrst að slökkva á BitLocker í Windows). Hvorn veginn sem þú velur er sjálfgefið að dulrita allt, og valkosturinn fyrir allan diskinn mun þurrka út valda diskinn, svo vertu viss um að taka öryggisafrit áður en þú notar disk sem þegar er í notkun!

Á Apple Silicon Mac setur þú þess í stað upp úr macOS, án ISO-skrár eða USB-minnislykils. Sjá [Omarchy fyrir Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Sæktu Omarchy ISO-skrána](https://omarchy.org/) fyrst, settu hana á USB-minnislykil (notaðu [Rufus](https://rufus.ie/) á Windows, [balenaEtcher](https://etcher.balena.io/) á Mac eða [caligula](https://github.com/ifd3f/caligula) á Linux) og ræstu af lyklinum.

_Þú verður að slökkva á Secure Boot og/eða TPM í BIOS. Þú verður að slökkva á þessu til að geta sett upp Omarchy. Þetta eru öryggiskerfi frá Microsoft sem ætluð eru fyrir Windows og Linux-dreifingar í samstarfi við Microsoft._

Svaraðu síðan stillingaspurningunum og staðfestu þær svona:

 ![install-config](images/install-config.webp)

Veldu síðan disk fyrir uppsetninguna þína, sestu aftur og fylgstu með uppsetningarsýningunni. Hún getur verið búin á innan við mínútu á hröðustu nútímavélum, en ætti ekki að taka meira en 5 mínútur, jafnvel á eldri tölvu.

 ![install-done](images/install-done.webp)

Nú ertu tilbúinn í Omarchy!

### Notaðu lyklaborð með snúru eða 2.4ghz!

Dulritun alls disksins leyfir þér ekki að slá inn lykilorðið af Bluetooth-lyklaborði við ræsingu. Rétt eins og þú getur ekki notað Bluetooth-lyklaborð til að fara inn í BIOS á PC-tölvu. Þú þarft lyklaborð sem annaðhvort notar 2.4ghz-móttakara eða snúru (sem er hvort sem er miklu betra hvað töf varðar!). Sjálfur elska ég [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Að setja upp fyrir annan eiganda

Ef þú ert að setja upp vél fyrir einhvern annan — fjölskyldumeðlim, nýjan starfsmann, kaupanda — ættirðu ekki að svara persónulegu spurningunum fyrir þeirra hönd. Ýttu á `Ctrl + C` á allra fyrsta skjá uppsetningarforritsins (valinu á lyklaborði) og Omarchy mun bjóða þér að undirbúa vélina fyrir annan eiganda í staðinn. Kerfið setur upp strax, en allri persónulegri uppsetningu — uppröðun lyklaborðs, notandanafni, lykilorði — er frestað þar til vélin ræsir í fyrsta sinn. Diskurinn er samt dulritaður sjálfgefið og lykilorðið sem nýi eigandinn velur við þá fyrstu ræsingu verður líka dulritunarlykilorðið. (Vél sem þú hefur þegar verið að nota er líka hægt að afhenda án þess að setja upp aftur — sjá [að endurstilla tölvuna](48-security.md).)

### Uppsetningar án viðveru

ISO-skráin getur líka sett upp alveg sjálf — ekkert lyklaborð, enginn leiðarvísir — þegar stillingar hennar eru afhentar á öðrum diski. Þannig á að meðhöndla Omarchy sem grunnmynd fyrir VMs og vélaflota. Sjá [uppsetningar án viðveru](51-unattended-installs.md).

### Dulritun

Omarchy er alltaf sett upp með dulritun. Það er öruggi, ábyrgi kosturinn fyrir hverja tölvu sem mögulega getur týnst eða verið stolið. Þú vilt ekki að neinn sem hefur aðgang að vélbúnaðinum þínum geti komist yfir gögnin þín!

Fyrir vél sem þarf að ræsa þegar enginn er á staðnum til að slá inn lykilorð disksins, eins og fjarvél eða vél sem þú hefur afhent umboðsmanni, kveiktu í staðinn á [Innskráningu án lykilorðs](48-security.md#passwordless-login).

### Tungumál

Omarchy talar 50 tungumál — sama safn og omarchy.org — og enska er sjálfgefin. Til að skipta skaltu opna Omarchy-valmyndina og fara í _Uppsetning > Svæði > Tungumál_, eða keyra `omarchy language <code>` í útstöð (`omarchy language list` sýnir kóðana). Valmyndin, skjáborðið og eigin tilkynningar Omarchy skipta strax um tungumál og hvert forrit sem þú opnar á eftir fylgir líka með. Forrit sem þegar voru opin skipta þegar þú endurræsir þau.

Til að halda tungumálinu en skrifa dagsetningar, tíma, tölur, peninga, einingar og pappírsstærðir eins og gert er á öðru svæði (enska með evrópskum dagsetningum og sólarhringsklukku, til dæmis), veldu svæði undir _Uppsetning > Svæði > Snið_, þar sem hver valkostur sýnir dæmi, eða keyrðu `omarchy region formats <code>` (`omarchy region formats list` sýnir kóðana). _Sama og tungumál_ fer aftur í eigin snið tungumálsins. Eins og tungumálaskipti nær það til forritanna sem þú opnar á eftir.

Omarchy kemur í tveimur útgáfum. Kína-útgáfan er með Kína-speglum Omarchy og forritum sem virka á meginlandi Kína í stað þeirra sem eru lokuð, ásamt flýtilyklum þeirra; hnattræna útgáfan er allt hitt. Uppsetningarforritið velur Kína-útgáfuna út frá tímabelti á meginlandi Kína. Til að skipta skaltu velja _Kína_ eða _Hnattræn_ undir _Uppsetning > Svæði > Útgáfa_, eða keyra `omarchy region set cn` eða `omarchy region set global`. Það bætir við forritum og flýtilyklum útgáfunnar og uppfærir kerfið strax af speglum hennar; þróunartól eins og npm, pip og Go fylgja eftir næstu endurræsingu þína. Á Apple Silicon koma Asahi-pakkarnir enn frá GitHub, svo til að uppfæra þar þarf GitHub að vera aðgengilegt.

### Hjálp ef þú festist

Ef þú festist geturðu yfirleitt fundið einhvern sem er til í að hjálpa á _#omarchy-help_ rásinni á [Discord-samfélaginu](https://omarchy.org/discord).
