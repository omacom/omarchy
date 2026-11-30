# Að byrja

Omarchy er sett upp með ISO-skrá. Þú getur valið á milli uppsetningar á öllum diskinum, sem tekur yfir allan diskinn, eða uppsetningar í lausu plássi, sem setur Omarchy í óúthlutað pláss á diski — þannig ræsir þú tvöfalt við hlið Windows eða annars stýrikerfis (sjá [uppsetning með tvöfaldri ræsingu](50-dual-boot-install.md) — athugaðu að þú þarft fyrst að slökkva á BitLocker í Windows). Hvort sem þú velur, er sjálfgefið að uppsetningin noti fulla dulritun, og valkosturinn fyrir allan diskinn mun þurrka út valda diskinn, svo vertu viss um að taka afrit áður en þú notar disk sem þegar er í notkun!

Á Apple Silicon Mac setur þú upp frá macOS í staðinn, án ISO-skrár eða USB-lykils. Sjá [Omarchy fyrir Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Sæktu Omarchy ISO-skrána](https://omarchy.org/) fyrst, settu hana á USB-lykil (notaðu [Rufus](https://rufus.ie/) á Windows, [balenaEtcher](https://etcher.balena.io/) á Mac, eða [caligula](https://github.com/ifd3f/caligula) á Linux), og ræstu af lyklinum.

_Þú verður að slökkva á Secure Boot og/eða TPM í BIOS. Þú verður að slökkva á þessu til að geta sett upp Omarchy. Þetta eru öryggiskerfi frá Microsoft sem eru ætluð fyrir Windows og Linux-dreifingar sem tengjast Microsoft._

Svaraðu síðan stillingarspurningunum og staðfestu þær svona:

 ![install-config](images/install-config.webp)

Veldu síðan disk fyrir uppsetninguna þína, og slakaðu á og fylgstu með uppsetningarsýningunni. Það getur klárast á innan við mínútu á hraðvirkustu nútímavélunum, en það ætti ekki að taka meira en 5 mínútur, jafnvel á eldri tölvu.

 ![install-done](images/install-done.webp)

Nú ertu tilbúinn í Omarchy!

### Notaðu lyklaborð með snúru eða 2.4ghz!

Dulritun alls disksins leyfir þér ekki að slá inn lykilorðið af Bluetooth-lyklaborði við ræsingu. Rétt eins og þú getur ekki notað Bluetooth-lyklaborð til að fara inn í BIOS á PC-tölvu. Þú þarft lyklaborð sem notar annaðhvort 2.4ghz-dongle eða snúru (sem er hvort eð er mun þægilegra hvað töf varðar!). Ég persónulega elska [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Uppsetning fyrir annan eiganda

Ef þú ert að setja upp vél fyrir einhvern annan — fjölskyldumeðlim, nýjan starfsmann, kaupanda — ættir þú ekki að svara persónulegu spurningunum fyrir þeirra hönd. Ýttu á `Ctrl + C` á allra fyrsta skjá uppsetningarforritsins (val á lyklaborði), og Omarchy mun bjóða þér að undirbúa vélina fyrir annan eiganda í staðinn. Kerfið setur upp strax, en allri persónulegri uppsetningu — uppröðun lyklaborðs, notendanafni, lykilorði — er frestað þar til vélin ræsir í fyrsta skipti. Diskurinn er samt dulritaður sjálfgefið, og lykilorðið sem nýi eigandinn velur við þá fyrstu ræsingu verður líka dulritunarlykilorðið. (Vél sem þú hefur þegar verið að nota er líka hægt að afhenda án enduruppsetningar — sjá [að endurstilla tölvuna](48-security.md).)

### Uppsetningar án eftirlits

ISO-skráin getur líka sett upp alveg sjálf — ekkert lyklaborð, enginn leiðarvísir — þegar henni er afhent stillingin á öðrum diski. Þannig á að meðhöndla Omarchy sem grunnmynd fyrir VM og flotavélar. Sjá [uppsetningar án eftirlits](51-unattended-installs.md).

### Dulritun

Omarchy er alltaf sett upp með dulritun. Það er örugga, ábyrga valið fyrir hverja tölvu sem mögulega getur týnst eða verið stolið. Þú vilt ekki að neinn sem hefur aðgang að vélbúnaðinum þínum geti komist í gögnin þín!

Fyrir vél sem þarf að ræsa án þess að nokkur sé viðstaddur til að slá inn lykilorð disksins, eins og fjarvél eða vél sem þú hefur afhent umboðsmanni, kveiktu á [Innskráningu án lykilorðs](48-security.md#passwordless-login) í staðinn.

### Tungumál

Omarchy talar 50 tungumál — sama safn og omarchy.org — og enska er sjálfgefin. Til að skipta skaltu opna Omarchy-valmyndina og fara í _Uppsetning > Svæði > Tungumál_, eða keyra `omarchy language <code>` í skel (`omarchy language list` sýnir kóðana). Valmyndin, skjáborðið og tilkynningar Omarchy sjálfs skipta strax um tungumál, og hvert forrit sem þú opnar á eftir fylgir með. Forrit sem þegar voru opin skipta þegar þú endurræsir þau.

Til að halda tungumálinu en skrifa dagsetningar, tíma, tölur, peninga, einingar og pappírsstærðir eins og annað svæði gerir (enska með evrópskum dagsetningum og 24 stunda klukku, til dæmis), veldu svæði undir _Uppsetning > Svæði > Snið_, þar sem hver valkostur sýnir dæmi, eða keyrðu `omarchy region formats <code>` (`omarchy region formats list` sýnir kóðana). _Sama og tungumál_ fer aftur í snið tungumálsins sjálfs. Eins og tungumálaskipti nær það til forritanna sem þú opnar á eftir.

### Hjálp ef þú festist

Ef þú festist geturðu yfirleitt fundið einhvern sem er tilbúinn að hjálpa á _#omarchy-help_ rásinni á [Discord samfélagsins](https://omarchy.org/discord).
