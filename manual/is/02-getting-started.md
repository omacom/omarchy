# Að byrja

Omarchy er sett upp með ISO. Þú getur valið á milli uppsetningar á öllum diskinum, sem tekur yfir allan diskinn, eða uppsetningar í lausu plássi, sem setur Omarchy í óúthlutað pláss á diski — þannig tvöfaldræsir þú ásamt Windows eða öðru stýrikerfi (sjá [uppsetning fyrir tvöfalda ræsingu](50-dual-boot-install.md) — athugaðu að þú þarft fyrst að slökkva á BitLocker í Windows). Hvort sem þú velur, er uppsetningin sjálfgefið með fullri dulkóðun, og valkosturinn fyrir allan diskinn mun þurrka út valda diskinn, svo vertu viss um að taka afrit áður en þú notar disk sem þegar er í notkun!

Á Apple Silicon Mac er sett upp frá macOS í staðinn, án ISO eða USB-lykils. Sjá [Omarchy fyrir Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Sæktu Omarchy ISO](https://omarchy.org/) fyrst, settu það á USB-lykil (notaðu [Rufus](https://rufus.ie/) á Windows, [balenaEtcher](https://etcher.balena.io/) á Mac eða [caligula](https://github.com/ifd3f/caligula) á Linux) og ræstu af lyklinum.

_Þú verður að slökkva á Secure Boot og/eða TPM í BIOS. Þú verður að slökkva á þessu til að geta sett upp Omarchy. Þetta eru öryggiskerfi frá Microsoft ætluð fyrir Windows og Linux-dreifingar tengdar Microsoft._

Svaraðu síðan stillingaspurningunum og staðfestu þær svona:

 ![install-config](images/install-config.webp)

Veldu síðan disk fyrir uppsetninguna þína, og slakaðu á og fylgstu með uppsetningarsýningunni. Það getur tekið innan við mínútu á hröðustu nútímavélum, en ætti ekki að taka meira en 5 mínútur jafnvel á eldri tölvu.

 ![install-done](images/install-done.webp)

Nú ertu tilbúinn í Omarchy!

### Notaðu lyklaborð með snúru eða 2.4ghz!

Full dulkóðun disksins leyfir þér ekki að slá inn lykilorðið af Bluetooth-lyklaborði við ræsingu. Rétt eins og þú getur ekki notað Bluetooth-lyklaborð til að fara í BIOS á PC. Þú þarft lyklaborð sem notar annaðhvort 2.4ghz-dongle eða snúru (sem er hvort eð er mun þægilegra fyrir töf!). Ég persónulega elska [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Uppsetning fyrir annan eiganda

Ef þú ert að setja upp vél fyrir einhvern annan — fjölskyldumeðlim, nýjan starfsmann, kaupanda — ættir þú ekki að svara persónulegu spurningunum fyrir þeirra hönd. Ýttu á `Ctrl + C` á allra fyrsta skjá uppsetningarforritsins (val á lyklaborði), og Omarchy mun bjóða upp á að undirbúa vélina fyrir annan eiganda í staðinn. Kerfið setur upp strax, en allri persónulegri uppsetningu — uppsetningu lyklaborðs, notendanafni, lykilorði — er frestað þar til vélin ræsir í fyrsta sinn. Diskurinn er samt dulkóðaður, og lykilorðið sem nýi eigandinn velur við þá fyrstu ræsingu verður dulkóðunarlykilorðið líka. (Vél sem þú hefur þegar verið að nota er líka hægt að afhenda án enduruppsetningar — sjá [að endurstilla tölvuna](48-security.md).)

### Uppsetningar án eftirlits

ISO-ið getur líka sett upp alveg sjálft — ekkert lyklaborð, enginn leiðarvísir — þegar því er afhent stillingin á öðrum diski. Þannig á að meðhöndla Omarchy sem grunnmynd fyrir VM og vélaflota. Sjá [uppsetningar án eftirlits](51-unattended-installs.md).

### Dulkóðun

Omarchy er alltaf sett upp með dulkóðun. Það er öruggi, ábyrgi valkosturinn fyrir hverja tölvu sem mögulega getur týnst eða verið stolið. Þú vilt ekki að neinn með aðgang að vélbúnaðinum þínum geti komist yfir gögnin þín!

Fyrir vél sem þarf að ræsa án þess að neinn sé til staðar til að slá inn lykilorð disksins, eins og fjarvél eða vél sem þú hefur afhent umboðsmanni, skaltu kveikja á [Innskráning án lykilorðs](48-security.md#passwordless-login) í staðinn.

### Tungumál

Omarchy talar 50 tungumál — sama safn og omarchy.org — og enska er sjálfgefin. Til að skipta skaltu opna Omarchy-valmyndina og fara í _Setup > Region > Language_, eða keyra `omarchy language <code>` í skel (`omarchy language list` sýnir kóðana). Valmyndin, skjáborðið og eigin tilkynningar Omarchy skipta um tungumál strax, og hvert forrit sem þú opnar á eftir fylgir með. Forrit sem þegar voru opin skipta þegar þú endurræsir þau.

Til að halda tungumálinu en skrifa dagsetningar, tíma, tölur, peninga, einingar og pappírsstærðir eins og annað svæði gerir (enska með evrópskum dagsetningum og 24 stunda klukku, til dæmis), skaltu velja svæði undir _Setup > Region > Formats_, þar sem hver valkostur sýnir sýnishorn, eða keyra `omarchy region formats <code>` (`omarchy region formats list` sýnir kóðana). _Same as language_ fer aftur í snið tungumálsins sjálfs. Eins og tungumálaskipti nær það til forritanna sem þú opnar á eftir.

Omarchy kemur í tveimur útgáfum. Kínaútgáfan er með Kínaspegla Omarchy, og forrit sem virka á meginlandi Kína í stað þeirra sem eru lokuð, með flýtilyklum þeirra; alþjóðlega útgáfan er allt annað. Uppsetningarforritið velur Kínaútgáfuna út frá tímabelti á meginlandi Kína. Til að skipta skaltu velja _China_ eða _Global_ undir _Setup > Region > Edition_, eða keyra `omarchy region set cn` eða `omarchy region set global`. Það bætir við forritum og flýtilyklum útgáfunnar og uppfærir kerfið frá speglum hennar strax; þróunartól eins og npm, pip og Go fylgja eftir næstu endurræsingu þína.

### Hjálp ef þú festist

Ef þú festist geturðu yfirleitt fundið einhvern tilbúinn að hjálpa á _#omarchy-help_ rásinni á [Discord samfélagsins](https://omarchy.org/discord).
