# Öryggi

Omarchy tekur öryggi afar alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _alvöruvinnu_ í _alvöruheiminum_, þar sem það að týna fartölvu má ekki leiða til öryggisneyðarástands. Úr kassanum, án þess að þú þurfir að setja neitt upp:

- **Núverandi Omarchy ISO dulritar kerfið þitt og skrárnar.** Það notar LUKS, staðlaða dulritun diska í Linux. Lykilorð disksins verndar skrárnar þínar ef tölvan týnist eða henni er stolið. Eldri uppsetningar kunna að hafa verið settar upp án dulritunar.
- **Eldveggurinn er virkur.** Öll umferð inn er lokuð nema það litla sem heimanet þarf. Sjá [eldvegginn](#the-firewall).
- **Öryggisleiðréttingar berast fljótt.** Arch, dreifingin sem Omarchy er byggt á, er rúllandi dreifing, svo leiðrétting á hvaða veikleika sem er verður tiltæk um leið og henni hefur verið pakkað. Keyrðu `omarchy update` og þú ert með hana.
- **Hugbúnaðurinn þinn kemur af stuttum lista yfir lindir.** Sjá [hvaðan hugbúnaðurinn þinn kemur](#where-your-software-comes-from).

Það sem eftir er í þessum kafla er það sem þú getur breytt: lykilorðin þín, hvenær vélin biður um þau, hvernig á að afhenda vél áfram, og Secure Boot. Um innskráningu með fingrafari og FIDO2, sjá [vélbúnaðarauðkenningu](38-hardware-authentication.md).

## Að breyta lykilorðunum þínum

Dulrituð uppsetning hefur tvö lykilorð: annað opnar drifið við ræsingu, hitt er fyrir innskráningu og `sudo`. Uppsetning gerir þau eins, og _Update > Password_ í Omarchy-valmyndinni (`Super + Space`) breytir báðum saman, svo þau haldast eins. Það biður um núverandi lykilorð drifsins, síðan það nýja, breytir lykilorði drifsins, og stillir síðan innskráningarlykilorðið þitt til að passa.

- Á vél án dulritunar drifs breytir það aðeins innskráningarlykilorðinu þínu.
- Ef breyting er rofin skaltu keyra _Update > Password_ aftur. Það biður um lykilorðið sem opnar drifið núna, lýkur breytingunni, og stillir innskráningarlykilorðið þitt á það.
- Til að breyta lykilorði annars dulritaðs drifs skaltu keyra `omarchy drive password` í útstöð.

## Lykilorðslaust sudo

Stundum viltu að `sudo` hætti að spyrja, oftast þegar gervigreindarfulltrúi vinnur langa lotu kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ spyr hversu lengi eigi að leyfa aðgang: **15 mínútur**, **1 Hour**, **1 Day**, eða **Permanently**. Rautt viðvörunartákn birtist við hliðina á hinum vísunum í efstu stikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðganginum. Þú getur líka gefið upp þinn eiginn fjölda mínútna (frá 1 til 1440) með `omarchy security passwordless sudo 30`, eða notað `omarchy security passwordless sudo permanent`.

Tímabundinn aðgangur rennur sjálfkrafa út, þar á meðal strax eftir að haldið er áfram úr svæfingu sem fór yfir frestinn. Endurræsing tölvunnar lýkur honum fyrr. Varanlegur aðgangur lifir endurræsingar og helst virkur þar til þú slekkur á honum.

Omarchy-uppfærsla getur lokið tímabundnum aðgangi fyrr. Og ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir aftur: villa þýðir ekki að lykilorðslaus aðgangur sé óvirkur.

Vertu með augun opin gagnvart þessu: á meðan hann er virkur getur allt sem keyrir sem notandinn þinn gert hvað sem er sem root án þess að vera spurt. Það er allur tilgangurinn, og það er líka öll áhættan.

## Lykilorðslaus innskráning

Sumar vélar þurfa að ræsa án þess að neinn sé til staðar til að slá inn lykilorð disksins: fjarvél, heimaþjónn, eða vél sem þú hefur afhent fulltrúa. _Setup > Security > Passwordless Login_ setur lykil sem opnar diskinn inn í ræsimyndina, svo vélin ræsir beint á skjáborðið þitt, fyrir **Next boot**, **Next 3 boots**, eða **Always**. Það að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan það er virkt verndar dulritunin vélina ekki lengur gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu á því aðeins eins lengi og þú þarft á því að halda. (Um uppsetningar slíkra véla án eftirlits, sjá [uppsetningar án eftirlits](06-unattended-installs.md).)

## SSH-lyklar

Sérhver tölva með TPM, öryggiskubbinn sem hefur verið innbyggður í flestar fartölvur síðan 2016, getur átt sinn eiginn SSH-lykil, bundinn við þann kubb. Aldrei er neinu leynilegu afritað á milli tölvanna þinna, og að týna fartölvu þýðir að fjarlægja einn lykil. Keyrðu `omarchy security ssh key` til að sjá opinbera lykil þessarar tölvu. Í fyrsta skiptið býr það til einn.

Lykillinn virkar án aðgangsorðs eða fyrirspurnar, og skrá hans er gagnslaus á öllum öðrum vélum, svo ekki er hægt að afrita hann af og nota annars staðar. Forrit sem keyrir sem þú á þessari tölvu getur samt notað hann á meðan það keyrir. TPM-lyklar eru ECDSA, ekki Ed25519, sem bæði GitHub og OpenSSH samþykkja.

Tölva án TPM, eins og Apple Silicon Mac, fær engan lykil frá Omarchy. Komdu með þinn eiginn, með aðgangsorði.

Til að nota lykilinn á milli tölvanna þinna skaltu skrá þig inn með `gh auth login` til að Publish og Revoke birtist í SSH-valmyndinni.

1. Veldu _Setup > Security > SSH > Publish SSH Key to GitHub_ á hverri tölvu, eða keyrðu `omarchy security ssh publish`. Það býr til lykilinn ef enginn er til enn, afritar hann, og opnar síðu GitHub til að bæta honum við. Titlaðu hann með nafni tölvunnar, svo þú getir greint þær að. Það er líka það sem gerir þér kleift að `git push` yfir SSH.
2. Á tölvu sem þú vilt skrá þig inn á skaltu velja _Setup > Security > SSH > Allow SSH Logins_ og velja að sækja lykla þína frá GitHub.
3. Þegar þú bætir við eða hættir með tölvu skaltu velja _Setup > Security > SSH > Sync SSH Keys from GitHub_ (eða keyra `omarchy security ssh sync`) á þeim sem þú skráir þig inn á. Það bætir við lyklunum sem birtir hafa verið síðan og fjarlægir þá sem þú hefur eytt af GitHub. Lyklum sem þú bættir við með handafli er sleppt óhreyfðum. Sérhver reikningur er festur við GitHub-reikningsauðkenni sitt, svo ef einhver annar tekur einhvern tímann yfir notendanafnið þitt neitar samstilling að hleypa lyklunum þeirra inn í stað þess. Eftir að þú hefur endurnefnt þinn eiginn reikning skaltu samstilla nýja nafnið.

Til að hætta með tölvu, eða loka á eina sem þú hefur týnt, skaltu velja _Setup > Security > SSH > Revoke SSH Key on GitHub_ (eða keyra `omarchy security ssh revoke`). Það opnar síðu GitHub með lyklunum þínum og sýnir fingrafar þessarar tölvu, svo þú getir eytt rétta lyklinum, samstilltu síðan eins og í skrefi 3. Ef þú eyðir síðasta lyklinum á GitHub-reikningnum þínum neitar samstilling frekar en að læsa þig úti, svo fjarlægðu `github:`-línuna hans úr `~/.ssh/authorized_keys` með handafli.

Ef sérhver lykill á samstilltum reikningi hefur þegar staðbundnar SSH-takmarkanir skráir samstilling GitHub-reikningsauðkenni hans í `# omarchy-ssh-sync`-athugasemd í `~/.ssh/authorized_keys`. Fjarlægðu þá athugasemd til að hætta samstillingu á meðan þú heldur takmörkuðu lyklunum þínum.

GitHub fjarlægir lykla sem ekki hafa verið notaðir með því í eitt ár. Tölva sem aðeins nokkurn tímann skráir sig inn á aðrar tölvur þínar fellur brott þannig, og næsta samstilling fjarlægir aðgang hennar.

## SSH-fulltrúi

Á tölvu með TPM keyrir Omarchy SSH-fulltrúa úr kassanum: TPM-fulltrúann, sem geymir lykil þessarar tölvu. Öðrum lyklum sem þú bætir við með `ssh-add` er haldið áfram til eigin fulltrúa OpenSSH bak við hann, svo einn fulltrúi þjónar báðum, og þú slærð inn aðgangsorð lykils einu sinni á hverja innskráningu.

Ef þú settir upp eldri gcr-fulltrúann áður lét Omarchy hann í friði. Veldu _Setup > Security > SSH > Switch SSH to TPM_ til að flytja yfir, skráðu þig síðan út og inn aftur. Það býr til lykil þessarar tölvu, og ef `~/.ssh/config` sendir ssh til gcr beinir það þeirri línu að TPM-fulltrúanum og geymir gömlu skrána sem `~/.ssh/config.bak`. Keyrðu `ssh-add path/to/private-key` eftir hverja innskráningu til að opna lykil sem gcr opnaði áður úr lyklakippunni þinni.

Ef þú notar 1Password fyrir SSH sendir `IdentityAgent`-línan þess í `~/.ssh/config` ssh framhjá lykli þessarar tölvu, og `omarchy security ssh key` segir það. Fjarlægðu þá línu til að nota TPM-lykilinn, eða haltu báðum: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` sýnir hvernig á að láta TPM-fulltrúann ná líka í lykla 1Password.

## Eldveggurinn

Eldveggurinn er virkur sjálfgefið og lokar á alla umferð inn, með nokkrum undantekningum:

| Leyft inn | Af hverju |
| --- | --- |
| Gátt 53317 | [LocalSend](https://localsend.org/) skráamiðlun |
| Fjölvarps-DNS (gátt 5353) | Gerir prenturum og öðrum tækjum á netinu þínu kleift að finna hvert annað. Það tilkynnir líka nafn tölvunnar þinnar þar. |
| Ping, DHCP og UPnP-uppgötvun | Staðlaðar heimildir UFW, þar á meðal að fá vistfang frá beininum þínum |
| DNS-fyrirspurnir frá Docker-ílátum | Tekið aðeins við á Docker-brúarvistfanginu (172.17.0.1), eigin nafnamiðlara tölvunnar, frá einkavistfangasviðunum sem Docker gefur ílátum sínum |

Tvennt annað er læst sem þú kynnir að búast við að væri opið:

- **SSH er óvirkt** þar til þú kveikir á því með _Setup > Security > SSH > Allow SSH Logins_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði, og opnar aðeins þá gátt 22 (með hraðatakmörkun gegn brute force). _Stop SSH Logins_ í sömu valmynd slekkur á því aftur.
- **Docker getur ekki opnað gáttir út í heiminn fyrir slysni.** Omarchy notar uppsetningu [ufw-docker](https://github.com/chaifeng/ufw-docker) til að hindra að ílátin þín verði opin.

## Hvaðan hugbúnaðurinn þinn kemur

Sjálfgefið treystir Omarchy aðeins á pakka úr eigin core/extra/multilib-hugbúnaðarsöfnum Arch (þeim frá Arch Linux ARM á ARM-vélum) og eigin Omarchy Package Repository. Þú getur sett upp hugbúnað úr AUR, en grunnuppsetningin gerir það ekki. Aðeins nokkrar valfrjálsar uppsetningar, eins og vafrarnir frá þriðju aðilum, sækja í AUR.

Dreifingarinnviðir Omarchy (ISO-in, Omarchy-pakkarnir, Arch-spegillinn) eru hýstir á CDN Cloudflare, bak við DDoS-vörn þess, sem heldur þeim tiltækum. Allt er undirritað, sjá [undirritunarlykla](#signing-keys).

## Að afhenda vél sem þú hefur þegar notað

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy-valmyndinni, sláðu inn `reset` til staðfestingar, sláðu inn lykilorð dulritunar disksins ef beðið er um það, og endurræstu.

Það þurrkar út sérhvern notendareikning og allt í `/home`, hendir öllum pökkunum og kerfisbreytingunum sem þú gerðir frá uppsetningu, og hreinsar auðkenni vélarinnar: nettengingar, hýsillykla og allt. Það sem kemur aftur upp er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann sinn að slá inn eigið nafn og lykilorð, sem opnar líka diskinn ef hann er dulritaður.

Þrennt sem þarf að vita fyrst:

- Það virkar með því að endurheimta grunn-[skyndimyndina](48-system-snapshots.md) sem uppsetningarforritið tekur, svo það er aðeins fáanlegt á vélum sem settar voru upp af Omarchy ISO.
- Endurstilling í verksmiðjustillingar er ekki örugg eyðing. Á ódulrituðum diski eyðir hún skrám þínum, og á dulrituðum breytir hún lykilorðinu án þess að endurdulrita það sem þar var. Ef gögnin voru viðkvæm skaltu nota örugga eyðingaraðferð framleiðanda disksins áður en þú setur upp aftur og afhendir vélina.
- Ef þú kveiktir á Secure Boot skaltu [slökkva á því](#turn-off-secure-boot) fyrir endurstillinguna. Vél sem var færð yfir í systemd-boot fyrir Secure Boot fer aftur í upprunalega ræsiforritið sitt, svo næsti eigandi hennar setur Secure Boot upp frá byrjun.

## Undirritunarlyklar

Sérhvert Omarchy ISO og sérhver pakki er undirritaður, svo þú getur athugað að það sem þú sóttir sé það sem Omarchy gaf út. Opinberi lykillinn fyrir allar ISO-undirritanir og pakka Omarchy-hugbúnaðarsafnsins er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann líka, og er hvernig framtíðarbreyting á lykli nær til vélarinnar þinnar.

Þú getur fundið undirritunina fyrir hvaða ISO-útgáfu sem er með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eða `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO Kínaútgáfunnar byrja á `omarchy-cn` í staðinn, eins og `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lætur tölvuna þína athuga að ræsiforritið (litla forritið sem ræsir Omarchy) og kjarninn séu undirrituð áður en það ræsir þau, svo ekkert sem átt hefur verið við geti hlaðist við ræsingu. Þú þarft þess ekki til daglegrar notkunar, en sumir leikir gera það, eins og [Fortnite](23-gaming.md#fortnite).

Það virkar á flestum Intel- og AMD-PC-tölvum, og á UEFI ARM64-vélum með TPM 2.0, ARM SMMU, og undirritaða ARM64-kjarnanum (`linux-omarchy-efi-signed`, eins og studdar Snapdragon-fartölvur). Það er ekki fáanlegt á Mac-tölvum, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, eða ARM-vélum án TPM 2.0 eða stjórnunar Secure Boot-lykla í UEFI. ZBook þarf lausn fyrir svefn sem stangast á við Secure Boot.

Auðveldasta leiðin til að setja það upp er _Setup > Security > Secure Boot_ í Omarchy-valmyndinni (`Super + Space`), sem leiðir þig í gegnum uppsetninguna og opnar aftur eftir hverja endurræsingu. Ef sá valmyndarliður er ekki þar er Secure Boot ekki fáanlegt á þessari uppsetningu. Skrefin hér að neðan eru það sama gert með handafli. Á MSI-borðum skaltu líka athuga forstillingu fastbúnaðar í skrefi 4 í [Kveikja á Secure Boot](#turn-on-secure-boot).

Nokkur skref gerast í UEFI-stillingunum þínum, skjánum fyrir uppsetningu fastbúnaðar sem áður var kallaður BIOS. `systemctl reboot --firmware-setup` endurræsir beint inn í hann.

### Áður en þú byrjar

Veistu hvað þú gefur eftir:

- Dvala virkar ekki á meðan Secure Boot er virkt.
- Ekki er hægt að endurheimta sumar eldri skyndimyndir.

Athugaðu síðan hvert af þessu:

- **Windows með BitLocker?** [Frestaðu BitLocker](#windows-and-bitlocker) áður en þú breytir nokkru í UEFI-stillingunum þínum.
- **Uppfært?** Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- **TPM 2.0 og IOMMU virk?** Í UEFI-stillingunum þínum skaltu kveikja á **TPM 2.0**, öryggiskubbinum í tölvunni þinni (oft kallaður Intel PTT eða AMD fTPM), og **IOMMU**, sem girðir af það sem tæki geta náð í minni (Intel VT-d eða AMD-Vi).
- **Getur þú hreinsað Secure Boot-lyklana?** UEFI-stillingarnar þínar verða að leyfa þér það. Sumar fartölvur, eins og margar Razer Blades, gera það ekki, og geta ekki notað Secure Boot enn.
- **Enn á Limine með MBR-disk?** Áður en Omarchy getur skipt yfir í systemd-boot fyrir Secure Boot verður diskurinn sem geymir EFI-kerfisskiptinguna þína að nota GPT. Skiptingin stöðvast áður en hún gerir breytingar ef hún finnur MBR (`dos`).
- **Hvaða ræsiforrit?** Keyrðu `omarchy boot backend`. Ef það segir `limine` þarftu að nota valmyndina frekar en skrefin hér að neðan, vegna þess að hún færir tölvuna þína fyrst yfir í systemd-boot, ræsiforritið sem Secure Boot þarf. Það tekur tvær endurræsingar og er ekki hægt að afturkalla það. Flutningurinn eyðir eldri skyndimyndunum þínum, og Windows kann að falla af ræsivalmyndinni, svo vertu viss um að eigin ræsivalmynd tölvunnar geti ræst Windows áður en þú byrjar.

### Kveikja á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef það prentar ekkert ertu tilbúin/tilbúinn. Ef það tilkynnir vandamál skaltu lagfæra það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklum þess, eða þú stjórnar lyklunum þínum með `sbctl`, skaltu sleppa í skref 3. Ef þú treystir á aðra sérsniðna Secure Boot-lykla skaltu stoppa hér og hafa samband við þann sem stjórnar þeim lyklum. Að hreinsa þá getur hindrað annað stýrikerfi í að ræsa. Annars skaltu endurræsa inn í UEFI-stillingarnar þínar með `systemctl reboot --firmware-setup`, hreinsa alla Secure Boot-lykla eins og sýnt er í töflunni hér að neðan, vista síðan og hætta.

3. Til baka í Omarchy skaltu skrá Secure Boot-lyklana:

   ```bash
   sudo omarchy boot secure enable
   ```

   Á Snapdragon X2 HP OmniBook Ultra 14 skaltu endurræsa beint í UEFI-stillingar með `systemctl reboot --firmware-setup` og stilla **Secure Boot** á **Enabled** áður en þú ræsir Omarchy. Við fyrstu ræsingu strax eftir **Clear All Secure Boot Keys** getur HP-fastbúnaður þurrkað út nýskráða lykla einu sinni (jafnvel þegar farið er beint inn í UEFI); ef UEFI sýnir enn **Platform Key: Not Enrolled** skaltu hætta án þess að vista, skrá einu sinni til viðbótar, og virkja síðan **Secure Boot** í UEFI. Á öðrum gerðum skaltu endurræsa venjulega.

4. Flestar tölvur kveikja sjálfar á Secure Boot eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI-stillingunum þínum. Á ASUS-borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**.

   Á MSI-borðum, ef UEFI-stillingarnar þínar hafa valkostinn **Secure Boot Preset**, skaltu ganga úr skugga um að hann sé stilltur á **Maximum Security**, jafnvel þó Secure Boot hafi kveikt sjálfkrafa. Gerðu þetta áður en þú heldur áfram með BitLocker ef þú frestaðir því. Forstillingin **Hardware/OS Compatibility** getur leyft ræsihlutum sem standast ekki undirritunareftirlit.

5. Athugaðu að það virki. Sérhver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú frestaðir BitLocker skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Að hreinsa Secure Boot-lykla

Veldu valkostinn sem hreinsar **alla** lykla. Ekki velja **Restore Factory Keys**, **Reset All Keys**, eða **Reset BIOS Defaults**. Heiti valmynda eru mismunandi eftir gerðum, svo athugaðu handbók tölvunnar þinnar ef þú finnur hann ekki.

| Merki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Láttu Custom Mode vera á. Á gerðum með InsydeH2O-_Security_-valmynd (eins og XPS 13 DX13260) skaltu stilla **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, síðan undir _Expert Key Management_ virkja **Custom Mode** og stilla **Delete all Keys** á **YES**; samþykktu hvaða staðfestingarkóða sem birtist við endurræsingu. Sjá [Úrræðaleit](#troubleshooting). Ef skjárinn helst svartur við ræsingu á eftir á borðtölvu með skjákorti skaltu tengja skjáinn í móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu neitandi ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eða _Boot Options_ á OmniBook): **Clear All Secure Boot Keys**, staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Láttu **Enforce Secure Boot** vera á. |

### Windows og BitLocker

BitLocker er dulritun diska í Windows, og það getur krafist endurheimtarlykils síns þegar ræsiuppsetningin breytist. Svo ef þú notar líka Windows með BitLocker skaltu fresta því á meðan þú setur upp Secure Boot. (Að fresta því dugar hér. Að setja Omarchy upp við hliðina á Windows er öðruvísi: fyrir það þarf að [slökkva alveg á BitLocker](04-dual-boot-install.md#bitlocker).)

Fyrst skaltu vista 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Síðan, áður en þú breytir neinum UEFI-stillingum, skaltu opna útstöð sem stjórnandi í Windows og keyra:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúin/tilbúinn til að kveikja aftur á BitLocker skaltu ræsa Windows úr eigin ræsivalmynd tölvunnar þinnar og keyra þetta í útstöð stjórnanda.

```powershell
manage-bde -protectors -enable C:
```

### Slökkva á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [fresta því](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI-stillingarnar þínar með `systemctl reboot --firmware-setup` og stilltu **Secure Boot** á **Disabled**.
3. Til baka í Omarchy skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú frestaðir BitLocker skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lagfæring |
|---|---|
| Athugunin nefnir DKMS-einingar | DKMS-einingar eru reklar sem tölvan þín byggði sjálf, og Secure Boot getur ekki hlaðið þeim. Fjarlægðu `-dkms`-pakkann sem hún nefnir og afgangsmöppu hans í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox-stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar þurfa að `linux-omarchy` sé eini kjarninn þinn, og ekki haldið frá uppfærslum. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI-stillingunum þínum. Ef PCR-bankastilling er til skaltu velja **SHA-256**. |
| IOMMU er ekki tiltækt | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI-stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy boot rebuild` og endurræstu. |
| `immutable`-lyklavilla við skráningu | Fastbúnaðurinn þinn kann að hafa hreinsað aðeins einn lykil. Ef þú ert að setja upp með nýjum lyklum skaltu nota valkostinn sem hreinsar **alla** Secure Boot-lykla. |
| Uppsetning heldur áfram að biðja þig um að hreinsa lyklana, eða UEFI býður aðeins upp á **Audit Mode** | Á Dell-fastbúnaði sem þetta hefur áhrif á skaltu hreinsa alla Secure Boot-lykla og velja **Audit Mode** í UEFI. Á XPS 13 DX13260 InsydeH2O-fastbúnaði (flipinn _Security_) skaltu stilla **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, síðan undir _Expert Key Management_ stilla **Custom Mode** á **Enabled** og **Delete all Keys** á **YES**, og samþykkja staðfestingarkóðann sem birtist við endurræsingu. Framkvæmd Secure Boot helst óvirk á meðan fastbúnaðurinn er í Audit Mode. Ræstu Omarchy og opnaðu _Setup > Security > Secure Boot_. Veldu **Re-enroll Secure Boot keys** ef það er í boði, staðfestu síðan **Enable Secure Boot now?** og fylgdu leiðbeiningum hjálparinnar um endurræsingu. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI-stillingunum þínum. Á ASUS-borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**. |
| `extra signature`-villa | Annað tól, eins og `sbctl sign`, endurundirritaði ræsiskrár Omarchy. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir sérhverja slóð sem talin er upp á `sbctl tracking`-línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir hleðsluforritið skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy boot rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Endurstilling í verksmiðjustillingar eða endurheimt skyndimyndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |
