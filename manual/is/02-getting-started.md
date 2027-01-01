# Að setja upp Omarchy

Á Apple Silicon Mac setur þú upp frá macOS í staðinn, án ISO eða USB-lykils. Sjá [Omarchy fyrir Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Á öðrum studdum vélum setur Omarchy upp frá USB-lykli á aðeins nokkrum sekúndum á hraðvirkustu nútímavélunum og á ekki meira en 30 sekúndum jafnvel á eldri tölvu. Uppsetningin er alltaf að fullu dulkóðuð, og uppsetning á fullum diski þurrkar valda drifið, svo vertu viss um að taka öryggisafrit áður en þú notar drif sem þegar er til!

1. [Sæktu Omarchy ISO](https://omarchy.org/) fyrir vélina þína (sjá [hvaða ISO](#which-iso) hér að neðan).
2. Settu það á USB-lykil. Notaðu [Rufus](https://rufus.ie/) á Windows, [balenaEtcher](https://etcher.balena.io/) á Mac, eða [caligula](https://github.com/ifd3f/caligula) á Linux.
3. Slökktu á **Secure Boot** í UEFI stillingunum þínum (fastbúnaðarskjánum sem eldri PC-tölvur kalla BIOS), en láttu **TPM 2.0** vera á. Omarchy styður Secure Boot, en USB-lykillinn sjálfur getur ekki enn ræst með það á, svo þú [setur það upp](49-security.md#secure-boot) þegar Omarchy er uppsett.
4. Ræstu af lyklinum.
5. Svaraðu stillingarspurningunum, og staðfestu þær svona:

   ![Yfirlitstafla uppsetningarforritsins með svörunum þínum, með „Yes“ og „No, change it“ fyrir neðan](images/install-config.webp)

6. Veldu drif fyrir uppsetninguna þína, og hallaðu þér aftur og horfðu á uppsetningarsýninguna.

   ![Uppsetningarforritið tilkynnir að Omarchy hafi verið sett upp á 2.51 sekúndum, með „Reboot Now“ hnappi](images/install-done.webp)

Nú ertu tilbúinn að Omarchy-a!

Ekki tilbúinn að setja upp? Ýttu á `Space` á velkomuskjá uppsetningarforritsins til að prófa fulla Omarchy skjáborðið án þess að snerta diskana þína. Vélbúnaður og reklar vélarinnar þinnar eru settir upp fyrir lotuna, svo þú getur prófað Wi-Fi, hljóð, þemu og forrit fyrir alvöru.

### Hvaða ISO

Það eru þrjú ISO, svo veldu það sem er fyrir vélina þína:

- **x86** fyrir PC-tölvur með Intel eða AMD örgjörva.
- **ARM** fyrir NVIDIA DGX Spark, RTX Spark fartölvur frá ASUS og Dell, og Raspberry Pi 4.
- **Snapdragon** fyrir fartölvur með Qualcomm Snapdragon örgjörva.

Á meginlandi Kína skaltu þess í stað sækja ISO útgáfunnar fyrir Kína frá [omarchy.cn](https://omarchy.cn/).

### Fullur diskur eða tvíræsing

Uppsetningarforritið býður upp á tvenns konar uppsetningu:

- **Uppsetning á fullum diski** tekur yfir allt drifið og þurrkar það.
- **Uppsetning í lausu plássi** setur Omarchy í óúthlutaða plássið á drifi. Þannig tvíræsir þú samhliða Windows eða öðru OS. Þú þarft fyrst að slökkva á BitLocker í Windows. Sjá [uppsetningu með tvíræsingu](04-dual-boot-install.md).

### Notaðu lyklaborð með snúru eða 2.4ghz lyklaborð!

Dulkóðun alls disksins leyfir þér ekki að slá inn lykilorðið af Bluetooth lyklaborði við ræsingu, alveg eins og þú getur ekki notað Bluetooth lyklaborð til að fara inn í BIOS á PC-tölvu. Þú þarft lyklaborð sem annað hvort notar 2.4ghz dongle eða snúru (sem er hvort sem er mun þægilegra hvað töf varðar!). Ég persónulega elska [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Að setja upp fyrir annan eiganda

Ef þú ert að setja upp vél fyrir einhvern annan (fjölskyldumeðlim, nýjan starfsmann, kaupanda) ættir þú ekki að svara persónulegu spurningunum fyrir þeirra hönd. Ýttu á `Ctrl + C` á allra fyrsta skjá uppsetningarforritsins (val á lyklaborði), og Omarchy mun bjóðast til að undirbúa vélina fyrir annan eiganda í staðinn.

Kerfið setur upp strax, en allri persónulegri uppsetningu (uppsetningu lyklaborðs, notendanafni, lykilorði) er frestað þar til vélin ræsir í fyrsta skipti. Drifið er samt dulkóðað, og lykilorðið sem nýi eigandinn velur við þá fyrstu ræsingu verður dulkóðunarlykilorðið líka.

Vél sem þú hefur þegar verið að nota er líka hægt að afhenda án enduruppsetningar. Sjá [að endurstilla tölvuna](49-security.md).

### Uppsetningar án eftirlits

ISO getur líka sett upp alveg sjálft, án lyklaborðs og án leiðsagnarforrits, þegar því er afhent stillingin þess á öðru drifi. Þannig á að meðhöndla Omarchy sem grunnmynd fyrir VMs og vélar í heilum flota. Sjá [uppsetningar án eftirlits](06-unattended-installs.md).

### Dulkóðun

Það er enginn möguleiki á að setja upp án dulkóðunar. Það er örugga, ábyrga valið fyrir hverja tölvu sem mögulega getur týnst eða verið stolið. Þú vilt ekki að neinn sem hefur aðgang að vélbúnaðinum þínum geti komist yfir gögnin þín!

Fyrir vél sem þarf að ræsa án þess að neinn sé viðstaddur til að slá inn lykilorð disksins, eins og fjarvél eða vél sem þú hefur afhent agent, skaltu í staðinn kveikja á [innskráningu án lykilorðs](49-security.md#passwordless-login).

### Hjálp ef þú festist

Ef þú festist getur þú yfirleitt fundið einhvern sem er til í að hjálpa á _#omarchy-help_ rásinni á [Discord samfélagsins](https://omarchy.org/discord).
