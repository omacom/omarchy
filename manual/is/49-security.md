# Öryggi

Omarchy tekur öryggi afar alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _Alvöru vinnu_ í _Alvöru heiminum_, þar sem það að týna fartölvu getur ekki leitt til öryggisneyðarástands. Beint úr kassanum, án þess að þú þurfir að setja neitt upp:

- **Núverandi Omarchy ISO dulritar kerfið þitt og skrárnar þínar.** Það notar LUKS, staðlaða diskdulritun Linux. Lykilorð disksins verndar skrárnar þínar ef tölvan þín týnist eða henni er stolið. Eldri uppsetningar gætu hafa verið settar upp án dulritunar.
- **Eldveggurinn er á.** Öll umferð inn er stöðvuð nema það litla sem heimilisnet þarf. Sjá [eldvegginn](#the-firewall).
- **Öryggislagfæringar berast hratt.** Arch, dreifingin sem Omarchy er byggt á, er rúllandi dreifing, svo lagfæring fyrir sérhvorn veikleika er fáanleg um leið og hún hefur verið pökkuð. Keyrðu `omarchy update` og þú ert með hana.
- **Hugbúnaðurinn þinn kemur frá stuttum lista yfir uppruna.** Sjá [hvaðan hugbúnaðurinn þinn kemur](#where-your-software-comes-from).

Restin af þessum kafla fjallar um það sem þú getur breytt: lykilorðin þín, hvenær vélin biður um þau, hvernig á að láta öðrum vél og Secure Boot. Um fingrafara- og FIDO2-innskráningu, sjá [vélbúnaðarauðkenningu](38-hardware-authentication.md).

## Að breyta lykilorðunum þínum

Dulrituð uppsetning hefur tvö lykilorð: annað opnar drifið við ræsingu, hitt er fyrir innskráningu og `sudo`. Uppsetningin gerir þau eins, og _Update > Password_ í Omarchy-valmyndinni (`Super + Space`) breytir báðum saman, svo þau haldast eins. Það biður um núverandi lykilorð drifsins, síðan það nýja, breytir lykilorði drifsins og stillir síðan innskráningarlykilorðið þitt þannig að það stemmi.

- Á vél án drifdulritunar breytir það aðeins innskráningarlykilorðinu þínu.
- Ef breyting er rofin skaltu keyra _Update > Password_ aftur. Það biður um lykilorðið sem opnar drifið núna, lýkur breytingunni og stillir innskráningarlykilorðið þitt á það.
- Til að breyta lykilorði annars dulritaðs drifs skaltu keyra `omarchy drive password` í skjáhermi.

## Sudo án lykilorðs

Stundum viltu að `sudo` hætti að biðja, oftast þegar AI-umboðsmaður er að vinna langa lotu kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ kveikir á því, og það helst á, einnig eftir endurræsingar, þar til þú slekkur á því. Rautt viðvörunartákn situr við hliðina á hinum vísunum í efstu stikunni allan tímann. Smelltu á það, eða keyrðu skipunina aftur, til að slökkva á sudo án lykilorðs. Frá skjáhermi er það `omarchy security passwordless sudo`.

Ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir aftur: villa þýðir ekki að slökkt sé á sudo án lykilorðs.

Vertu með augun opin fyrir þessu: á meðan þetta er á getur allt sem keyrir sem notandinn þinn gert allt sem root án þess að vera beðið um það. Það er allur tilgangurinn, og það er líka öll áhættan.

## Disklás

Á tölvu með TPM 2.0 öryggiskubbi bindur _Setup > Security > Disk Lock_ dulritaða diskinn þinn við þessa tölvu. Þú slærð samt inn sama disklykilorðið við ræsingu, en það virkar aðeins ásamt kubbnum, svo einhver sem tekur diskinn út, eða afritar hann, getur ekki opnað hann með lykilorðinu einu saman. Ný uppsetning kveikir venjulega á þessu sjálf þegar tölvan styður það, en lætur það vera slökkt á dulrituðum diski sem þú útbjóst sjálfur.

Þegar þú kveikir á því færðu endurheimtarlykil, nema diskurinn hafi þegar einn. Geymdu hann í lykilorðastjóranum þínum: hann opnar diskinn ef kubburinn er nokkurn tímann endurstilltur eða honum skipt út. Veldu Disk Lock aftur til að slökkva á því, sem þú ættir að gera áður en þú færir diskinn í aðra tölvu eða skiptir um móðurborð. Í skjáhermi gerir `omarchy security tpm` það sama.

## Innskráning án lykilorðs

Sumar vélar þurfa að ræsa án þess að nokkur sé viðstaddur til að slá inn disklykilorðið: fjarvél, heimaþjónn eða vél sem þú hefur afhent umboðsmanni. _Setup > Security > Passwordless Login_ setur lykil sem opnar diskinn inn í ræsimyndina, svo vélin ræsir beint inn á skjáborðið þitt. Þegar vakið er úr svefni hættir hún líka að biðja um lykilorðið þitt. Það helst á, með rautt viðvörunartákn í efstu stikunni, þar til þú smellir á það tákn eða keyrir það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er á verndar dulritunin ekki lengur vélina gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu á því aðeins eins lengi og þú þarft á því að halda. (Um uppsetningar án viðveru á slíkum vélum, sjá [uppsetningar án viðveru](06-unattended-installs.md).)

## SSH-lyklar

Sérhver tölva með TPM, öryggiskubbinn sem er innbyggður í flestar fartölvur frá 2016, getur haft sinn eigin SSH-lykil, bundinn við þann kubb. Ekkert leynilegt er nokkurn tímann afritað á milli tölvanna þinna, og það að týna fartölvu þýðir að fjarlægja einn lykil. Keyrðu `omarchy security ssh key` til að sjá opinbera lykil þessarar tölvu. Í fyrsta skipti býr það til einn.

Lykillinn virkar án aðgangsorðs eða kvaðningar, og skrá hans er gagnslaus á sérhverri annarri vél, svo ekki er hægt að afrita hann af og nota annars staðar. Forrit sem keyrir sem þú á þessari tölvu getur samt notað hann á meðan það keyrir. TPM-lyklar eru ECDSA, ekki Ed25519, sem bæði GitHub og OpenSSH samþykkja.

Tölva án TPM, eins og Apple Silicon Mac, fær engan lykil frá Omarchy. Komdu með þinn eigin, með aðgangsorði.

Til að nota lykilinn á milli tölvanna þinna skaltu skrá þig inn með `gh auth login` til að sýna Publish og Revoke í SSH-valmyndinni.

1. Veldu _Setup > Security > SSH > Publish Key to GitHub_ á hverri tölvu, eða keyrðu `omarchy security ssh publish`. Það býr til lykilinn ef enginn er þegar til, afritar hann og opnar síðu GitHub til að bæta honum við. Gefðu honum titil með nafni tölvunnar, svo þú getir greint þá í sundur. Það er líka það sem gerir þér kleift að `git push` yfir SSH.
2. Á tölvu sem þú vilt skrá þig inn á skaltu velja _Setup > Security > SSH > Allow Logins_ og velja að sækja lykla þína frá GitHub.
3. Þegar þú bætir við eða hættir með tölvu skaltu velja _Setup > Security > SSH > Sync Keys from GitHub_ (eða keyra `omarchy security ssh sync`) á þeim sem þú skráir þig inn á. Það bætir við lyklunum sem gefnir hafa verið út síðan og fjarlægir þá sem þú hefur eytt af GitHub. Lyklar sem þú bættir við í höndunum eru látnir í friði. Sérhver reikningur er festur við GitHub-reikningsauðkenni sitt, svo ef einhver annar tekur nokkurn tímann yfir notandanafnið þitt neitar samstilling frekar en að hleypa lyklum þeirra inn. Eftir að þú hefur endurnefnt þinn eigin reikning skaltu samstilla nýja nafnið.

Til að hætta með tölvu, eða loka á eina sem þú hefur týnt, skaltu velja _Setup > Security > SSH > Revoke Key on GitHub_ (eða keyra `omarchy security ssh revoke`). Það opnar síðu GitHub með lyklunum þínum og sýnir fingrafar þessarar tölvu, svo þú getir eytt þeim rétta, og samstilltu síðan eins og í skrefi 3. Ef þú eyðir síðasta lyklinum á GitHub-reikningnum þínum neitar samstilling frekar en að læsa þig úti, svo fjarlægðu `github:` línuna hans úr `~/.ssh/authorized_keys` í höndunum.

Ef sérhver lykill á samstilltum reikningi hefur þegar staðbundnar SSH-takmarkanir skráir samstilling GitHub-reikningsauðkenni hans í `# omarchy-ssh-sync` athugasemd í `~/.ssh/authorized_keys`. Fjarlægðu þá athugasemd til að hætta samstillingu á meðan þú heldur takmörkuðu lyklunum þínum.

GitHub fjarlægir lykla sem ekki hafa verið notaðir með því í eitt ár. Tölva sem aðeins skráir sig inn á aðrar tölvur þínar dettur út með þeim hætti, og næsta samstilling fjarlægir aðgang hennar.

## SSH-umboð

Á tölvu með TPM keyrir Omarchy SSH-umboð beint úr kassanum: TPM-umboðið, sem geymir lykil þessarar tölvu. Aðrir lyklar sem þú bætir við með `ssh-add` fara áfram til eigin umboðs OpenSSH á bak við það, svo eitt umboð þjónar báðum, og þú slærð inn aðgangsorð lykils einu sinni fyrir hverja innskráningu.

Ef þú settir upp eldra gcr-umboðið áður lét Omarchy það í friði. Veldu _Setup > Security > SSH > Switch to TPM_ til að færa þig yfir, og skráðu þig síðan út og inn aftur. Það býr til lykil þessarar tölvu, og ef `~/.ssh/config` sendir ssh til gcr vísar það þeirri línu á TPM-umboðið og heldur gömlu skránni sem `~/.ssh/config.bak`. Keyrðu `ssh-add path/to/private-key` eftir hverja innskráningu til að opna lykil sem gcr opnaði áður úr lyklakippunni þinni.

Ef þú notar 1Password fyrir SSH sendir `IdentityAgent` línan þess í `~/.ssh/config` ssh framhjá lykli þessarar tölvu, og `omarchy security ssh key` segir það. Fjarlægðu þá línu til að nota TPM-lykilinn, eða haltu báðum: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` sýnir hvernig á að láta TPM-umboðið ná líka í lykla 1Password.

## Eldveggurinn

Eldveggurinn er á sjálfgefið og stöðvar alla umferð inn, með nokkrum undantekningum:

| Leyft inn | Ástæða |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) skráadeiling |
| Multicast DNS (port 5353) | Gerir prenturum og öðrum tækjum á netinu þínu kleift að finna hvert annað. Það tilkynnir líka nafn tölvunnar þinnar þar. |
| Ping, DHCP og UPnP uppgötvun | Staðlaðar heimildir UFW, þar með talið að fá vistfang frá beininum þínum |
| DNS fyrirspurnir frá Docker gámi | Samþykktar aðeins á Docker bridge vistfanginu (172.17.0.1), eigin nafnamiðlara tölvunnar, frá einkavistfangabilunum sem Docker gefur gámunum sínum |

Tvennt annað er læst sem þú gætir búist við að væri opið:

- **SSH er slökkt** þar til þú kveikir á því með _Setup > Security > SSH > Allow Logins_, sem heimilar SSH-lykilinn þinn, slekkur á lykilorðainn skráningum og opnar aðeins þá port 22 (með hraðatakmörkun gegn þjófkeyrslu). _Stop Logins_ í sömu valmynd slekkur á því aftur.
- **Docker getur ekki opnað port út í heiminn fyrir slyśni.** Omarchy notar [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetninguna til að halda gámunum þínum frá því að verða útsettir.

## Hvaðan hugbúnaðurinn þinn kemur

Sjálfgefið treystir Omarchy aðeins á pakka frá eigin core/extra/multilib hugbúnaðarsöfnum Arch (þeim frá Arch Linux ARM á ARM vélum) og eigin Omarchy Package Repository sínu. Þú getur sett upp hugbúnað frá AUR, en grunnuppsetningin gerir það ekki. Aðeins fáar valfrjálsar uppsetningar, eins og vafrar frá þriðja aðila, sækja frá AUR.

Innviðir dreifingar Omarchy (ISO-in, Omarchy pakkarnir, Arch spegillinn) eru hýstir á CDN Cloudflare, á bak við DDoS vörn þess, sem heldur þeim tiltækum. Allt er undirritað, sjá [undirritunarlykla](#signing-keys).

## Að láta öðrum vél sem þú hefur þegar notað

Ef þú ert að afhenda öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy-valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn drifdulritunarlykilorðið þitt ef beðið er um það, og endurræstu.

Það þurrkar út sérhvern notandareikning og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu, og hreinsar auðkenni vélarinnar: nettengingar, hýsillykla og allt. Það sem kemur upp aftur er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann sinn að slá inn eigið nafn og lykilorð, sem opnar líka drifið ef það er dulritað.

Þrennt sem þarf að vita fyrst:

- Það virkar með því að endurheimta grunn [snapshot](48-system-snapshots.md) sem uppsetningarforritið tekur, svo það er aðeins tiltækt á vélum sem settar eru upp frá Omarchy ISO.
- Núllstilling til verksmiðju er ekki örugg eyðing. Á ódulrituðum diski eyðir hún skrám þínum, og á dulrituðum breytir hún lykilorðinu án þess að endurdulrita það sem þar var. Ef gögnin voru viðkvæm skaltu nota örugga eyðingaraðferð framleiðanda disksins áður en þú setur upp aftur og afhendir vélina.
- Ef þú kveiktir á Secure Boot skaltu [slökkva á því](#turn-off-secure-boot) fyrir núllstillinguna. Vél sem var færð yfir í systemd-boot fyrir Secure Boot fer aftur í upprunalega ræsiforritið sitt, svo næsti eigandi hennar setur Secure Boot upp frá byrjun.

## Undirritunarlyklar

Sérhvert Omarchy ISO og pakki er undirritaður, svo þú getir athugað að það sem þú sóttir sé það sem Omarchy gaf út. Opinberi lykillinn fyrir allar ISO undirritanir og pakka úr Omarchy safninu er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann líka, og er hvernig sérhver framtíðarlyklabreyting nær til vélarinnar þinnar.

Þú finnur undirritunina fyrir sérhverja ISO útgáfu með því að bæta `.sig` við URL hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO Kínaútgáfunnar byrja í staðinn með `omarchy-cn`, eins og `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lætur tölvuna þína athuga að ræsiforritið (litla forritið sem ræsir Omarchy) og kjarninn séu undirrituð áður en hún ræsir þau, svo ekkert sem átt hefur verið við getur hlaðist við ræsingu. Þú þarft þess ekki fyrir daglega notkun, en sumir leikir gera það, eins og [Fortnite](23-gaming.md#fortnite).

Það virkar á flestum Intel og AMD PC tölvum, og á UEFI ARM64 vélum með TPM 2.0, ARM SMMU og undirritaða ARM64 kjarnanum (`linux-omarchy-efi-signed`, eins og studdar Snapdragon fartölvur). Það er ekki tiltækt á Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eða ARM vélum án TPM 2.0 eða UEFI Secure Boot lyklastjórnunar. ZBook þarf svefnumkomuleið sem stangast á við Secure Boot.

Auðveldasta leiðin til að setja það upp er _Setup > Security > Secure Boot_ í Omarchy-valmyndinni (`Super + Space`), sem leiðir þig í gegnum uppsetninguna og opnast aftur eftir hverja endurræsingu. Ef sá valmyndarliður er ekki þar er Secure Boot ekki tiltækt á þessari uppsetningu. Skrefin hér að neðan eru það sama gert í höndunum. Á MSI borðum skaltu líka athuga forstillingu fastbúnaðarins í skrefi 4 í [Kveikja á Secure Boot](#turn-on-secure-boot).

Nokkur skref gerast í UEFI stillingunum þínum, uppsetningarskjá fastbúnaðarins sem áður var kallaður BIOS. `systemctl reboot --firmware-setup` endurræsir beint inn í hann.

### Áður en þú byrjar

Vittu hvað þú gefur upp:

- Dvali virkar ekki á meðan Secure Boot er á.
- Sum eldri skyndimyndir er ekki hægt að endurheimta.

Athugaðu síðan hvert af þessu:

- **Windows með BitLocker?** [Settu BitLocker í bið](#windows-and-bitlocker) áður en þú breytir nokkru í UEFI stillingunum þínum.
- **Uppfært?** Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- **TPM 2.0 og IOMMU á?** Í UEFI stillingunum þínum skaltu kveikja á **TPM 2.0**, öryggiskubbnum í tölvunni þinni (oft kallaður Intel PTT eða AMD fTPM), og **IOMMU**, sem girðir af það sem tæki geta náð í í minni (Intel VT-d eða AMD-Vi).
- **Getur þú hreinsað Secure Boot lykla?** UEFI stillingarnar þínar verða að leyfa þér það. Sumar fartölvur, eins og margar Razer Blades, gera það ekki, og geta ekki notað Secure Boot ennþá.
- **Ertu enn á Limine með MBR disk?** Áður en Omarchy getur skipt yfir í systemd-boot fyrir Secure Boot verður diskurinn sem geymir EFI kerfisdeildina þína að nota GPT. Skiptingin stöðvast áður en hún gerir breytingar ef hún finnur MBR (`dos`).
- **Hvaða ræsiforrit?** Keyrðu `omarchy boot backend`. Ef það segir `limine` verður þú að nota valmyndina frekar en skrefin hér að neðan, því hún færir tölvuna þína fyrst yfir í systemd-boot, ræsiforritið sem Secure Boot þarf. Það tekur tvær endurræsingar og er ekki hægt að afturkalla. Færslan eyðir eldri skyndimyndunum þínum, og Windows gæti dottið af ræsivalmyndinni, svo gakktu úr skugga um að eigin ræsivalmynd tölvunnar þinnar geti ræst Windows áður en þú byrjar.

### Kveikja á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef hún prentar ekkert ertu tilbúinn. Ef hún tilkynnir um vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklum þess, eða þú stjórnar lyklunum þínum með `sbctl`, skaltu sleppa í skref 3. Ef þú treystir á aðra sérsniðna Secure Boot lykla skaltu stöðva hér og hafa samband við þann sem stjórnar þeim lyklum. Það að hreinsa þá getur stöðvað annað stýrikerfi frá því að ræsa. Annars skaltu endurræsa inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup`, hreinsa alla Secure Boot lykla eins og sýnt er í töflunni hér að neðan, og vista síðan og hætta.

3. Aftur í Omarchy skaltu skrá Secure Boot lykla:

   ```bash
   sudo omarchy boot secure enable
   ```

   Á Snapdragon X2 HP OmniBook Ultra 14 skaltu endurræsa beint inn í UEFI stillingar með `systemctl reboot --firmware-setup` og stilla **Secure Boot** á **Enabled** áður en þú ræsir Omarchy. Við fyrstu ræsingu strax eftir **Clear All Secure Boot Keys** getur HP fastbúnaður þurrkað út nýskráða lykla einu sinni (jafnvel þegar farið er beint inn í UEFI); ef UEFI sýnir enn **Platform Key: Not Enrolled** skaltu hætta án þess að vista, skrá einu sinni enn og kveikja síðan á **Secure Boot** í UEFI. Á öðrum gerðum skaltu endurræsa venjulega.

4. Flestar tölvur kveikja á Secure Boot sjálfar eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI stillingunum þínum. Á ASUS borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**.

   Á MSI borðum, ef UEFI stillingarnar þínar hafa valkostinn **Secure Boot Preset**, skaltu ganga úr skugga um að hann sé stilltur á **Maximum Security**, jafnvel þótt kveikt hafi verið á Secure Boot sjálfkrafa. Gerðu þetta áður en þú tekur BitLocker úr bið ef þú settir það í bið. Forstillingin **Hardware/OS Compatibility** getur leyft ræsiíhluti sem standast ekki undirritunarathuganir.

5. Athugaðu að það virki. Sérhver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú settir BitLocker í bið skaltu ræsa inn í Windows og [kveikja aftur á því](#windows-and-bitlocker).

### Að hreinsa Secure Boot lykla

Veldu valkostinn sem hreinsar **alla** lykla. Ekki velja **Restore Factory Keys**, **Reset All Keys** eða **Reset BIOS Defaults**. Nöfn valmynda eru mismunandi eftir gerðum, svo athugaðu handbók tölvunnar þinnar ef þú finnur það ekki.

| Merki | Hvar þetta er að finna |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Haltu Custom Mode á. Á gerðum með InsydeH2O _Security_ valmynd (eins og XPS 13 DX13260) skaltu stilla **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, síðan undir _Expert Key Management_ virkja **Custom Mode** og stilla **Delete all Keys** á **YES**; samþykktu sérhvern staðfestingarkóða sem sýndur er við endurræsingu. Sjá [Úrræðaleit](#troubleshooting). Ef skjárinn helst svartur við ræsingu eftir það á borðtölvu með skjákorti skaltu tengja skjáinn í móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu neitandi ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eða _Boot Options_ á OmniBook): **Clear All Secure Boot Keys**, og staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Haltu **Enforce Secure Boot** á. |

### Windows og BitLocker

BitLocker er diskdulritun Windows, og það getur krafist endurheimtarlykilsins síns þegar ræsiuppsetningin breytist. Svo ef þú notar líka Windows með BitLocker skaltu setja það í bið á meðan þú setur upp Secure Boot. (Það að setja í bið er nóg hér. Það að setja Omarchy upp við hliðina á Windows er öðruvísi: fyrir það þarf að [slökkva alveg á BitLocker](04-dual-boot-install.md#bitlocker).)

Í fyrsta lagi skaltu geyma 48 stafa endurheimtarlykilinn þinn annars staðar en á þessari tölvu. Síðan, áður en þú breytir neinum UEFI stillingum, skaltu opna skjáhermi sem stjórnandi í Windows og keyra:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúinn til að kveikja aftur á BitLocker skaltu ræsa Windows frá eigin ræsivalmynd tölvunnar þinnar og keyra þetta í skjáhermi stjórnanda.

```powershell
manage-bde -protectors -enable C:
```

### Slökkva á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [setja það í bið](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup` og stilltu **Secure Boot** á **Disabled**.
3. Aftur í Omarchy skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú settir BitLocker í bið skaltu ræsa inn í Windows og [kveikja aftur á því](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lagfæring |
|---|---|
| Athugunin nefnir DKMS einingar | DKMS einingar eru reklar sem tölvan þín byggði sjálf, og Secure Boot getur ekki hlaðið þeim. Fjarlægðu `-dkms` pakkann sem hún nefnir og möppuna hans sem eftir er í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar þurfa að `linux-omarchy` sé eini kjarninn þinn, og ekki haldið aftur frá uppfærslum. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI stillingunum þínum. Ef PCR bankastilling er til staðar skaltu velja **SHA-256**. |
| IOMMU er ekki tiltækt | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy boot rebuild` og endurræstu. |
| `immutable` lyklavilla við skráningu | Fastbúnaðurinn þinn gæti aðeins hafa hreinsað einn lykil. Ef þú ert að setja upp með nýjum lyklum skaltu nota valkostinn sem hreinsar **alla** Secure Boot lykla. |
| Uppsetning biður þig sífellt um að hreinsa lyklana, eða UEFI býður aðeins upp á **Audit Mode** | Á Dell fastbúnaði sem verður fyrir áhrifum skaltu hreinsa alla Secure Boot lykla og velja **Audit Mode** í UEFI. Á XPS 13 DX13260 InsydeH2O fastbúnaði (_Security_ flipanum) skaltu stilla **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, síðan undir _Expert Key Management_ stilla **Custom Mode** á **Enabled** og **Delete all Keys** á **YES**, og samþykkja staðfestingarkóðann sem sýndur er við endurræsingu. Framfylgni Secure Boot helst slökkt á meðan fastbúnaðurinn er í Audit Mode. Ræstu Omarchy og opnaðu _Setup > Security > Secure Boot_. Veldu **Re-enroll Secure Boot keys** ef það er boðið upp á það, staðfestu síðan **Enable Secure Boot now?** og fylgdu endurræsingarleiðbeiningum hjálparinnar. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI stillingunum þínum. Á ASUS borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**. |
| `extra signature` villa | Annað tól, eins og `sbctl sign`, undirritaði aftur ræsiskrár Omarchy. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir hverja slóð sem skráð er á `sbctl tracking` línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir hleðsluforritið skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy boot rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Núllstilling til verksmiðju eða endurheimt skyndimyndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |
