# Að byrja

Omarchy er sett upp með ISO-skrá. Þú getur valið á milli uppsetningar á allan diskinn, sem tekur yfir allan diskinn, eða uppsetningar í laust pláss, sem setur Omarchy í óúthlutaða plássið á diski — þannig ræsir þú tvennt samhliða Windows eða öðru stýrikerfi (sjá [uppsetningu með tvíræsingu](50-dual-boot-install.md) — athugaðu að þú þarft fyrst að slökkva á BitLocker í Windows). Hvort sem þú velur er sjálfgefið að uppsetningin sé með fullri dulkóðun, og valkosturinn fyrir allan diskinn mun eyða völdum diski, svo vertu alveg viss um að taka öryggisafrit áður en þú notar disk sem þegar er til!

Á Apple Silicon Mac setur þú upp úr macOS í staðinn, án ISO-skrár eða USB-lykils. Sjá [Omarchy fyrir Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Sæktu Omarchy ISO-skrána](https://omarchy.org/) fyrst, settu hana á USB-lykil (notaðu [Rufus](https://rufus.ie/) á Windows, [balenaEtcher](https://etcher.balena.io/) á Mac eða [caligula](https://github.com/ifd3f/caligula) á Linux) og ræstu af lyklinum.

Slökktu á **Secure Boot** í UEFI-stillingunum þínum áður en þú ræsir af USB-lyklinum, en hafðu **TPM 2.0** áfram kveikt. Þú getur [sett upp Secure Boot](48-security.md#secure-boot) þegar Omarchy er komið inn.

Svaraðu svo stillingaspurningunum og staðfestu þær svona:

 ![install-config](images/install-config.webp)

Veldu svo disk fyrir uppsetninguna þína, og sestu aftur og horfðu á uppsetningarsýninguna rúlla. Þetta getur verið búið á innan við mínútu á hröðustu nútímavélunum, en ætti ekki að taka meira en 5 mínútur jafnvel á eldri tölvu.

 ![install-done](images/install-done.webp)

Nú ertu tilbúinn í Omarchy!

### Notaðu lyklaborð með snúru eða 2.4ghz!

Full dulkóðun disksins leyfir þér ekki að slá inn lykilorðið af Bluetooth-lyklaborði við ræsingu. Rétt eins og þú getur ekki notað Bluetooth-lyklaborð til að fara inn í BIOS á PC-tölvu. Þú þarft lyklaborð sem annaðhvort notar 2.4ghz-smátæki eða snúru (sem er hvort sem er miklu þægilegra vegna tafar!). Ég elska persónulega [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Uppsetning fyrir annan eiganda

Ef þú ert að setja upp vél fyrir einhvern annan — fjölskyldumeðlim, nýjan starfsmann, kaupanda — ættirðu ekki að svara persónulegu spurningunum fyrir þeirra hönd. Ýttu á `Ctrl + C` á allra fyrsta skjá uppsetningarforritsins (valinu á lyklaborði), og Omarchy mun bjóða upp á að undirbúa vélina fyrir annan eiganda í staðinn. Kerfið setur upp strax, en allri persónulegri uppsetningu — lyklaborðsuppsetningu, notandanafni, lykilorði — er frestað þar til vélin ræsir í fyrsta sinn. Diskurinn er samt dulkóðaður, og lykilorðið sem nýi eigandinn velur við þá fyrstu ræsingu verður líka dulkóðunarlykilorðið. (Vél sem þú hefur þegar verið að nota er líka hægt að afhenda án enduruppsetningar — sjá [að endurstilla tölvuna](48-security.md).)

### Uppsetningar án eftirlits

ISO-skráin getur líka sett upp alveg sjálf — ekkert lyklaborð, enginn töframaður — þegar henni er afhent stillingin á öðrum diski. Það er leiðin til að meðhöndla Omarchy sem grunnmynd fyrir VM og vélaflota. Sjá [uppsetningar án eftirlits](51-unattended-installs.md).

### Dulkóðun

Omarchy er alltaf sett upp með dulkóðun. Það er öruggi, ábyrgi kosturinn fyrir hverja tölvu sem mögulega getur glatast eða verið stolið. Þú vilt ekki að neinn sem hefur aðgang að vélbúnaðinum þínum geti komist yfir gögnin þín!

Fyrir vél sem þarf að ræsa án þess að nokkur sé til staðar til að slá inn disklykilorðið, eins og fjarvél eða vél sem þú hefur afhent umboðsmanni, kveiktu á [Innskráningu án lykilorðs](48-security.md#passwordless-login) í staðinn.

### Tungumál

Omarchy talar 50 tungumál — sama safn og omarchy.org — og enska er sjálfgefin. Til að skipta skaltu opna Omarchy-valmyndina og fara í _Setup > Region > Language_, eða keyra `omarchy language <code>` í skipanalínu (`omarchy language list` sýnir kóðana). Valmyndin, skjáborðið og eigin tilkynningar Omarchy skipta um tungumál strax, og hvert forrit sem þú opnar eftir það fylgir með líka. Forrit sem þegar voru opin skipta þegar þú endurræsir þau.

Til að halda tungumálinu en skrifa dagsetningar, tíma, tölur, peninga, einingar og pappírsstærðir eins og annað svæði gerir (enska með evrópskum dagsetningum og 24 stunda klukku, til dæmis), veldu svæði undir _Setup > Region > Formats_, þar sem hver valkostur sýnir sýnishorn, eða keyrðu `omarchy region formats <code>` (`omarchy region formats list` sýnir kóðana). _Same as language_ fer aftur í snið tungumálsins sjálfs. Líkt og tungumálaskipti nær það til forritanna sem þú opnar eftir það.

Omarchy kemur í tveimur útgáfum. Kína-útgáfan er með Kína-spegla Omarchy, og forrit sem virka á meginlandi Kína í stað þeirra sem eru bönnuð, með flýtilyklum þeirra; alþjóðlega útgáfan er allt annað. Uppsetningarforritið velur Kína-útgáfuna út frá tímabelti á meginlandi Kína. Til að skipta skaltu velja _China_ eða _Global_ undir _Setup > Region > Edition_, eða keyra `omarchy region set cn` eða `omarchy region set global`. Það bætir við forritum og flýtilyklum útgáfunnar og uppfærir kerfið af speglum hennar strax; þróunartól eins og npm, pip og Go fylgja eftir næstu endurræsingu þína.

### Hjálp ef þú festist

Ef þú festist geturðu yfirleitt fundið einhvern sem er til í að hjálpa á _#omarchy-help_ rásinni á [Discord-samfélaginu](https://omarchy.org/discord).
