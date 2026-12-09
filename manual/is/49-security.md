# Öryggi

Omarchy tekur öryggi gríðarlega alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _alvöruverk_ í _alvöruheiminum_, þar sem það að týna fartölvu má ekki leiða til öryggisneyðar. Beint úr kassanum, án þess að þú þurfir að setja neitt upp:

- **Núverandi Omarchy ISO dulkóðar kerfið þitt og skrárnar.** Það notar LUKS, staðlaða dulkóðun diska í Linux. Lykilorð disksins verndar skrárnar þínar ef tölvan týnist eða henni er stolið. Eldri uppsetningar kunna að hafa verið settar upp án dulkóðunar.
- **Eldveggurinn er á.** Öll umferð inn er stöðvuð nema það litla sem heimilisnet þarf. Sjá [eldvegginn](#the-firewall).
- **Öryggislagfæringar berast hratt.** Arch, dreifingin sem Omarchy er byggt á, er rúllandi dreifing, þannig að lagfæring við hvaða veikleika sem er verður tiltæk um leið og hún hefur verið pökkuð. Keyrðu `omarchy update` og þú ert með hana.
- **Hugbúnaðurinn þinn kemur frá stuttum lista yfir uppruna.** Sjá [hvaðan hugbúnaðurinn þinn kemur](#where-your-software-comes-from).

Restin af þessum kafla fjallar um það sem þú getur breytt: lykilorðin þín, hvenær vélin biður um þau, hvernig þú afhendir vél áfram og Secure Boot. Um innskráningu með fingrafari og FIDO2, sjá [auðkenningu með vélbúnaði](38-hardware-authentication.md).

## Að breyta lykilorðunum þínum

Dulkóðuð uppsetning hefur tvö lykilorð: annað opnar drifið við ræsingu, hitt er fyrir innskráningu og `sudo`. Uppsetningin gerir þau eins, og _Update > Password_ í Omarchy-valmyndinni (`Super + Space`) breytir báðum saman, þannig að þau haldast eins. Það biður um núverandi lykilorð disksins, síðan það nýja, breytir lykilorði disksins og setur síðan innskráningarlykilorðið þitt eins.

- Á vél án dulkóðunar disks breytir það aðeins innskráningarlykilorðinu þínu.
- Ef breyting er rofin skaltu keyra _Update > Password_ aftur. Það biður um lykilorðið sem opnar drifið núna, lýkur breytingunni og setur innskráningarlykilorðið þitt eins og það.
- Til að breyta lykilorði annars dulkóðaðs drifs skaltu keyra `omarchy drive password` í skjáhermi.

## Sudo án lykilorðs

Stundum viltu að `sudo` hætti að biðja, oftast þegar gervigreindarumboðsmaður er að vinna langa lotu af kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ spyr hversu lengi eigi að heimila aðgang: **15 minutes**, **1 Hour**, **1 Day** eða **Permanently**. Rautt viðvörunartákn birtist við hliðina á hinum vísunum í efstu stikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðganginum. Þú getur líka gefið upp þinn eiginn fjölda mínútna (frá 1 til 1440) með `omarchy security passwordless sudo 30`, eða notað `omarchy security passwordless sudo permanent`.

Tímabundinn aðgangur rennur sjálfkrafa út, þar á meðal strax eftir að haldið er áfram úr biðstöðu sem fór yfir frestinn. Að endurræsa tölvuna lýkur honum fyrr. Varanlegur aðgangur lifir endurræsingar af og helst virkur þar til þú slekkur á honum.

Omarchy-uppfærsla getur lokið tímabundnum aðgangi fyrr. Og ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir aftur: villa þýðir ekki að slökkt sé á aðgangi án lykilorðs.

Vertu með augun opin fyrir þessu: á meðan þetta er á getur allt sem keyrir sem notandinn þinn gert hvað sem er sem root án þess að vera beðið um það. Það er allur tilgangurinn, og það er líka öll áhættan.

## Innskráning án lykilorðs

Sumar vélar þurfa að ræsa án þess að nokkur sé viðstaddur til að slá inn lykilorð disksins: fjarvél, heimaþjónn eða vél sem þú hefur afhent umboðsmanni. _Setup > Security > Passwordless Login_ setur lykil sem opnar diskinn inn í ræsimyndina, þannig að vélin ræsir beint inn á skjáborðið, fyrir **Next boot**, **Next 3 boots** eða **Always**. Að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er á verndar dulkóðunin vélina ekki lengur gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu á þessu aðeins eins lengi og þú þarft á því að halda. (Um uppsetningar slíkra véla án viðveru, sjá [uppsetningar án viðveru](06-unattended-installs.md).)

## SSH-lyklar

Sérhver tölva með TPM, öryggiskubbinn sem hefur verið innbyggður í flestar fartölvur síðan 2016, getur haft sinn eiginn SSH-lykil, bundinn við þann kubb. Ekkert leynilegt er nokkurn tíma afritað á milli tölvanna þinna, og að týna fartölvu þýðir að fjarlægja einn lykil. Keyrðu `omarchy security ssh key` til að sjá opinbera lykil þessarar tölvu. Í fyrsta skipti býr það til einn.

Lykillinn virkar án lykilsetningar eða kvaðningar, og skráin hans er gagnslaus á öllum öðrum vélum, þannig að ekki er hægt að afrita hann af og nota annars staðar. Forrit sem keyrir sem þú á þessari tölvu getur samt notað hann á meðan það keyrir. TPM-lyklar eru ECDSA, ekki Ed25519, sem bæði GitHub og OpenSSH styðja.

Tölva án TPM, eins og Apple Silicon Mac, fær engan lykil frá Omarchy. Komdu með þinn eiginn, með lykilsetningu.

Til að nota lykilinn á milli tölvanna þinna skaltu skrá þig inn með `gh auth login` til að sýna Publish og Revoke í SSH-valmyndinni.

1. Veldu _Setup > Security > SSH > Publish SSH Key to GitHub_ á hverri tölvu, eða keyrðu `omarchy security ssh publish`. Það býr til lykilinn ef enginn er til enn, afritar hann og opnar síðu GitHub til að bæta honum við. Gefðu honum titil með nafni tölvunnar, svo þú getir greint þá í sundur. Það er líka það sem gerir þér kleift að framkvæma `git push` yfir SSH.
2. Á tölvu sem þú vilt skrá þig inn á skaltu velja _Setup > Security > SSH > Allow SSH Logins_ og velja að sækja lykla þína frá GitHub.
3. Þegar þú bætir við eða hættir með tölvu skaltu velja _Setup > Security > SSH > Sync SSH Keys from GitHub_ (eða keyra `omarchy security ssh sync`) á þeim sem þú skráir þig inn á. Það bætir við lyklum sem birtir hafa verið síðan þá og fjarlægir þá sem þú hefur eytt af GitHub. Lyklar sem þú bættir við handvirkt eru látnir í friði. Hver reikningur er festur við reikningsauðkenni sitt á GitHub, þannig að ef einhver annar tekur nokkurn tíma yfir notendanafnið þitt neitar samstillingin fremur en að hleypa lyklum viðkomandi inn. Eftir að þú hefur endurnefnt reikninginn þinn skaltu samstilla nýja nafnið.

Til að hætta með tölvu, eða loka á eina sem þú hefur týnt, skaltu velja _Setup > Security > SSH > Revoke SSH Key on GitHub_ (eða keyra `omarchy security ssh revoke`). Það opnar síðu GitHub með lyklunum þínum og sýnir fingrafar þessarar tölvu, svo þú getir eytt réttum lykli, og samstilltu síðan eins og í skrefi 3. Ef þú eyðir síðasta lyklinum á GitHub-reikningnum þínum neitar samstillingin fremur en að loka þig úti, svo fjarlægðu `github:` línuna hans úr `~/.ssh/authorized_keys` handvirkt.

Ef sérhver lykill á samstilltum reikningi hefur þegar staðbundnar SSH-takmarkanir skráir samstillingin reikningsauðkenni hans á GitHub í `# omarchy-ssh-sync` athugasemd í `~/.ssh/authorized_keys`. Fjarlægðu þá athugasemd til að hætta samstillingu um leið og þú heldur takmörkuðu lyklunum þínum.

GitHub fjarlægir lykla sem ekki hafa verið notaðir með því í ár. Tölva sem aðeins skráir sig nokkurn tíma inn á aðrar tölvur þínar dettur út með þeim hætti, og næsta samstilling fjarlægir aðgang hennar.

## SSH-umboðsmaður

Á tölvu með TPM keyrir Omarchy SSH-umboðsmann beint úr kassanum: TPM-umboðsmanninn, sem geymir lykil þessarar tölvu. Aðrir lyklar sem þú bætir við með `ssh-add` fara áfram til eigin umboðsmanns OpenSSH á bak við hann, þannig að einn umboðsmaður þjónar báðum, og þú slærð lykilsetningu lykils einu sinni inn við hverja innskráningu.

Ef þú settir upp eldri gcr-umboðsmanninn áður lét Omarchy hann í friði. Veldu _Setup > Security > SSH > Switch SSH to TPM_ til að færa þig yfir, skráðu þig síðan út og inn aftur. Það býr til lykil þessarar tölvu, og ef `~/.ssh/config` sendir ssh til gcr beinir það þeirri línu að TPM-umboðsmanninum og geymir gömlu skrána sem `~/.ssh/config.bak`. Keyrðu `ssh-add path/to/private-key` eftir hverja innskráningu til að opna lykil sem gcr var vanur að opna úr lyklakippunni þinni.

Ef þú notar 1Password fyrir SSH sendir `IdentityAgent` línan hans í `~/.ssh/config` ssh fram hjá lykli þessarar tölvu, og `omarchy security ssh key` segir það. Fjarlægðu þá línu til að nota TPM-lykilinn, eða haltu báðum: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` sýnir hvernig á að láta TPM-umboðsmanninn ná líka í lykla 1Password.

## Eldveggurinn

Eldveggurinn er á sjálfkrafa og stöðvar alla umferð inn, með nokkrum undantekningum:

| Leyft inn | Ástæða |
| --- | --- |
| Gátt 53317 | [LocalSend](https://localsend.org/) skráadeiling |
| Multicast DNS (gátt 5353) | Gerir prenturum og öðrum tækjum á netinu þínu kleift að finna hvert annað. Það tilkynnir líka nafn tölvunnar þinnar þangað. |
| Ping, DHCP og UPnP uppgötvun | Venjulegar heimildir UFW, þar á meðal að fá vistfang frá beininum þínum |
| DNS-fyrirspurnir frá Docker ílátum | Tekið aðeins við á vistfangi Docker-brúarinnar (172.17.0.1), eigin nafnamiðlara tölvunnar, frá einkavistfangasviðunum sem Docker gefur ílátum sínum |

Tvennt annað er læst sem þú gætir búist við að væri opið:

- **SSH er af** þar til þú kveikir á því í gegnum _Setup > Security > SSH > Allow SSH Logins_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði og opnar aðeins þá gátt 22 (hraðatakmarkað gegn þjófárásum með ágiskunum). _Stop SSH Logins_ í sömu valmynd slekkur á því aftur.
- **Docker getur ekki opnað gáttir út í heiminn fyrir slysni.** Omarchy notar [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetninguna til að koma í veg fyrir að ílátin þín verði opin.

## Hvaðan hugbúnaðurinn þinn kemur

Sjálfkrafa reiðir Omarchy sig aðeins á pakka frá eigin core/extra/multilib hugbúnaðarsöfnum Arch (þeim frá Arch Linux ARM á ARM-vélum) og eigin Omarchy Package Repository. Þú getur sett upp hugbúnað frá AUR, en grunnuppsetningin gerir það ekki. Aðeins nokkrar valfrjálsar uppsetningar, eins og vafrar frá þriðja aðila, sækja frá AUR.

Dreifingarinnviðir Omarchy (ISO-in, Omarchy-pakkarnir, Arch-speglinn) eru hýstir á CDN frá Cloudflare, á bak við DDoS-vörn þess, sem heldur þeim tiltækum. Allt er undirritað, sjá [undirritunarlykla](#signing-keys).

## Að afhenda vél sem þú hefur þegar notað áfram

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy-valmyndinni, sláðu inn `reset` til staðfestingar, sláðu inn dulkóðunarlykilorð drifsins ef beðið er um það og endurræstu.

Það þurrkar út sérhvern notendareikning og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu, og hreinsar auðkenni vélarinnar: nettengingar, lykla vélarinnar og allt. Það sem kemur upp aftur er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann sinn að slá inn eigið nafn og lykilorð, sem opnar líka drifið ef það er dulkóðað.

Þrennt sem þarf að vita fyrst:

- Það virkar með því að endurheimta grunnlíkinda [skyndimynd](48-system-snapshots.md) sem uppsetningarforritið tekur, þannig að það er aðeins tiltækt á vélum sem settar voru upp frá Omarchy ISO.
- Endurstilling í verksmiðjustillingar er ekki örugg eyðing. Á ódulkóðuðu drifi eyðir það skrám þínum, og á dulkóðuðu breytir það lykilorðinu án þess að endurdulkóða það sem var þar. Ef gögnin voru viðkvæm skaltu nota örugga eyðingaraðferð framleiðanda drifsins áður en þú setur upp aftur og afhendir vélina.
- Ef þú kveiktir á Secure Boot skaltu [slökkva á því](#turn-off-secure-boot) fyrir endurstillinguna. Vél sem var færð yfir í systemd-boot fyrir Secure Boot fer aftur í upprunalega ræsiforritið sitt, þannig að næsti eigandi hennar setur Secure Boot upp frá byrjun.

## Undirritunarlyklar

Sérhvert Omarchy ISO og pakki er undirritað, þannig að þú getur athugað að það sem þú sóttir sé það sem Omarchy birti. Opinberi lykillinn fyrir allar undirritanir ISO og pakka í Omarchy-safninu er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann líka, og er það hvernig allar framtíðarbreytingar á lykli ná til vélarinnar þinnar.

Þú finnur undirritunina fyrir hvaða ISO-útgáfu sem er með því að bæta `.sig` við slóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO kínversku útgáfunnar byrja á `omarchy-cn` í staðinn, eins og `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lætur tölvuna þína athuga að ræsiforritið (litla forritið sem ræsir Omarchy) og kjarninn séu undirrituð áður en hún ræsir þau, þannig að ekkert sem átt hefur verið við getur hlaðist við ræsingu. Þú þarft þess ekki við daglega notkun, en sumir leikir gera það, eins og [Fortnite](23-gaming.md#fortnite).

Það virkar á flestum Intel- og AMD-tölvum, og á UEFI ARM64-vélum með TPM 2.0, ARM SMMU og undirritaða ARM64-kjarnanum (`linux-omarchy-efi-signed`, eins og studdum Snapdragon-fartölvum). Það er ekki tiltækt á Mac-tölvum, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, eða ARM-vélum án TPM 2.0 eða lykilstjórnunar UEFI Secure Boot. ZBook þarf lausn fyrir svefn sem stangast á við Secure Boot.

Auðveldasta leiðin til að setja það upp er _Setup > Security > Secure Boot_ í Omarchy-valmyndinni (`Super + Space`), sem leiðir þig í gegnum allt hér að neðan og opnast aftur eftir hverja endurræsingu. Ef sá valmyndarliður er ekki þar er Secure Boot ekki tiltækt í þessari uppsetningu. Skrefin hér að neðan eru það sama gert handvirkt.

Nokkur skref gerast í UEFI-stillingunum þínum, uppsetningarskjá fastbúnaðarins sem áður var kallaður BIOS. `systemctl reboot --firmware-setup` endurræsir beint inn í hann.

### Áður en þú byrjar

Vittu hvað þú gefur eftir:

- Dvala virkar ekki á meðan Secure Boot er á.
- Sumar eldri skyndimyndir er ekki hægt að endurheimta.

Athugaðu síðan hvert af þessu:

- **Windows með BitLocker?** [Stöðvaðu BitLocker tímabundið](#windows-and-bitlocker) áður en þú breytir einhverju í UEFI-stillingunum þínum.
- **Uppfært?** Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- **TPM 2.0 og IOMMU á?** Í UEFI-stillingunum skaltu kveikja á **TPM 2.0**, öryggiskubbnum í tölvunni þinni (oft kallaður Intel PTT eða AMD fTPM), og **IOMMU**, sem girðir af það sem tæki geta nálgast í minni (Intel VT-d eða AMD-Vi).
- **Geturðu hreinsað Secure Boot-lyklana?** UEFI-stillingarnar þínar verða að leyfa þér það. Sumar fartölvur, eins og margar Razer Blades, gera það ekki og geta ekki notað Secure Boot enn.
- **Enn á Limine með MBR-disk?** Áður en Omarchy getur skipt yfir í systemd-boot fyrir Secure Boot verður diskurinn sem geymir EFI-kerfissneiðina þína að nota GPT. Skiptingin stöðvast áður en hún gerir breytingar ef hún finnur MBR (`dos`).
- **Hvaða ræsiforrit?** Keyrðu `omarchy boot backend`. Ef það segir `limine` verðurðu að nota valmyndina frekar en skrefin hér að neðan, því hún færir tölvuna þína fyrst yfir í systemd-boot, ræsiforritið sem Secure Boot þarf. Það tekur tvær endurræsingar og er ekki hægt að afturkalla. Færslan eyðir eldri skyndimyndunum þínum, og Windows kann að detta af ræsivalmyndinni, svo vertu viss um að eigin ræsivalmynd tölvunnar geti ræst Windows áður en þú byrjar.

### Kveikja á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef það prentar ekkert ertu tilbúinn. Ef það tilkynnir vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklunum hans, eða þú stjórnar lyklunum þínum með `sbctl`, skaltu sleppa í skref 3. Ef þú reiðir þig á aðra sérsniðna Secure Boot-lykla skaltu stöðva hér og hafa samband við þann sem stjórnar þeim lyklum. Að hreinsa þá getur stöðvað annað stýrikerfi frá því að ræsa. Annars skaltu endurræsa inn í UEFI-stillingarnar með `systemctl reboot --firmware-setup`, hreinsa alla Secure Boot-lykla eins og sýnt er í töflunni hér að neðan, vista síðan og hætta.

3. Aftur í Omarchy skaltu skrá Secure Boot-lyklana:

   ```bash
   sudo omarchy boot secure enable
   ```

   Á Snapdragon X2 HP OmniBook Ultra 14 skaltu endurræsa beint inn í UEFI-stillingar með `systemctl reboot --firmware-setup` og setja **Secure Boot** á **Enabled** áður en þú ræsir Omarchy. Við fyrstu ræsingu strax eftir **Clear All Secure Boot Keys** getur fastbúnaður HP þurrkað út nýskráða lykla einu sinni (jafnvel þegar farið er beint inn í UEFI); ef UEFI sýnir enn **Platform Key: Not Enrolled** skaltu hætta án þess að vista, skrá einu sinni enn og virkja síðan **Secure Boot** í UEFI. Á öðrum gerðum skaltu endurræsa venjulega.

4. Flestar tölvur kveikja á Secure Boot af sjálfu sér eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI-stillingunum þínum. Á ASUS-borðum skaltu líka setja **OS Type** á **Windows UEFI Mode**.

5. Athugaðu að það virki. Sérhver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Að hreinsa Secure Boot-lykla

Veldu valkostinn sem hreinsar **alla** lykla. Ekki velja **Restore Factory Keys**, **Reset All Keys** eða **Reset BIOS Defaults**. Nöfn valmynda eru mismunandi eftir gerðum, svo athugaðu handbók tölvunnar ef þú finnur það ekki.

| Vörumerki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Haltu Custom Mode á. Ef skjárinn helst svartur við ræsingu eftir það á borðtölvu með skjákorti skaltu tengja skjáinn í móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu neitandi ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eða _Boot Options_ á OmniBook): **Clear All Secure Boot Keys**, staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Haltu **Enforce Secure Boot** á. |

### Windows og BitLocker

BitLocker er dulkóðun diska í Windows, og það getur krafist endurheimtarlykilsins þíns þegar ræsiuppsetningin breytist. Þannig að ef þú notar líka Windows með BitLocker skaltu stöðva það tímabundið á meðan þú setur upp Secure Boot. (Að stöðva tímabundið dugar hér. Að setja Omarchy upp við hliðina á Windows er öðruvísi: fyrir það verður að [slökkva alveg á BitLocker](04-dual-boot-install.md#bitlocker).)

Fyrst skaltu vista 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Síðan, áður en þú breytir einhverjum UEFI-stillingum, skaltu opna skjáhermi sem stjórnandi í Windows og keyra:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúinn að kveikja á BitLocker aftur skaltu ræsa Windows úr eigin ræsivalmynd tölvunnar og keyra þetta í skjáhermi stjórnanda.

```powershell
manage-bde -protectors -enable C:
```

### Slökkva á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [stöðva það tímabundið](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI-stillingarnar með `systemctl reboot --firmware-setup` og stilltu **Secure Boot** á **Disabled**.
3. Aftur í Omarchy skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lagfæring |
|---|---|
| Athugunin nefnir DKMS-einingar | DKMS-einingar eru reklar sem tölvan þín byggði sjálf, og Secure Boot getur ekki hlaðið þeim. Fjarlægðu `-dkms` pakkann sem hún nefnir og möppuna hans sem eftir er í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox-stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar þurfa að `linux-omarchy` sé eini kjarninn þinn, og ekki haldið frá uppfærslum. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI-stillingunum þínum. Ef PCR-bankastilling er til skaltu velja **SHA-256**. |
| IOMMU er ekki tiltækt | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI-stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy boot rebuild` og endurræstu. |
| `immutable` lyklavilla við skráningu | Fastbúnaðurinn þinn kann að hafa hreinsað aðeins einn lykil. Ef þú ert að setja upp með nýjum lyklum skaltu nota valkostinn sem hreinsar **alla** Secure Boot-lykla. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI-stillingunum þínum. Á ASUS-borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**. |
| `extra signature` villa | Annað tól, eins og `sbctl sign`, hefur undirritað ræsiskrár Omarchy aftur. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir hverja slóð sem talin er upp á `sbctl tracking` línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir hleðsluforritið skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy boot rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Endurstilling í verksmiðjustillingar eða endurheimt skyndimyndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |
