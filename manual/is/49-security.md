# Öryggi

Omarchy tekur öryggi mjög alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna raunverulega vinnu í raunverulegum heimi, þar sem það að týna fartölvu getur ekki leitt til öryggisneyðarástands. Beint úr kassanum, án þess að þú þurfir að setja neitt upp:

- **Núverandi Omarchy ISO dulkóðar kerfið þitt og skrárnar þínar.** Það notar LUKS, staðlaða dulkóðun diska í Linux. Lykilorð disksins verndar skrárnar þínar ef tölvan týnist eða henni er stolið. Eldri uppsetningar kunna að hafa verið settar upp án dulkóðunar.
- **Eldveggurinn er kveiktur.** Öll umferð inn er lokuð nema það litla sem heimilisnet þarf. Sjá [eldvegginn](#the-firewall).
- **Öryggisviðgerðir berast fljótt.** Arch, dreifingin sem Omarchy er byggt á, er rúllandi dreifing, svo viðgerð fyrir hvaða veikleika sem er er tiltæk um leið og hún hefur verið pökkuð. Keyrðu `omarchy update` og þú hefur hana.
- **Hugbúnaðurinn þinn kemur af stuttum lista yfir lindir.** Sjá [hvaðan hugbúnaðurinn þinn kemur](#where-your-software-comes-from).

Restin af þessum kafla er það sem þú getur breytt: lykilorðin þín, hvenær vélin biður um þau, hvernig á að láta vél áfram, og Secure Boot. Um innskráningu með fingrafari og FIDO2, sjá [auðkenningu með vélbúnaði](38-hardware-authentication.md).

## Að breyta lykilorðunum þínum

Dulkóðuð uppsetning hefur tvö lykilorð: annað opnar drifið við ræsingu, hitt er fyrir innskráningu og `sudo`. Uppsetningin gerir þau eins, og _Update > Password_ í Omarchy-valmyndinni (`Super + Space`) breytir báðum saman, svo þau haldast eins. Það biður um núverandi lykilorð drifsins, síðan það nýja, breytir lykilorði drifsins, og setur síðan innskráningarlykilorðið þitt eins.

- Á vél án dulkóðunar drifs breytir það aðeins innskráningarlykilorðinu þínu.
- Ef breytingunni er truflað skaltu keyra _Update > Password_ aftur. Það biður um lykilorðið sem opnar drifið núna, lýkur breytingunni, og setur innskráningarlykilorðið þitt eins og það.
- Til að breyta lykilorði annars dulkóðaðs drifs skaltu keyra `omarchy drive password` í skel.

## Sudo án lykilorðs

Stundum viltu að `sudo` hætti að biðja, oftast þegar AI-umboðsmaður er að vinna langa lotu af kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ spyr hversu lengi eigi að leyfa aðgang: **15 mínútur**, **1 Hour**, **1 Day**, eða **Permanently**. Rautt viðvörunartákn birtist við hliðina á hinum vísunum í efstu stikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðganginum. Þú getur líka gefið upp þinn eigin fjölda mínútna (frá 1 til 1440) með `omarchy security passwordless sudo 30`, eða notað `omarchy security passwordless sudo permanent`.

Tímabundinn aðgangur rennur sjálfkrafa út, þar á meðal strax eftir að haldið er áfram úr svæði sem fór yfir frestinn. Endurræsing tölvunnar endar hann snemma. Varanlegur aðgangur lifir endurræsingar og helst virkur þar til þú slekkur á honum.

Omarchy-uppfærsla getur endað tímabundinn aðgang snemma. Og ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir aftur: villa þýðir ekki að slökkt sé á aðgangi án lykilorðs.

Vertu skýr í hugsun um þennan: á meðan hann er kveiktur getur allt sem keyrir sem notandinn þinn gert allt sem root án þess að vera beðið um það. Það er allur tilgangurinn, og það er líka öll áhættan.

## Innskráning án lykilorðs

Sumar vélar þurfa að ræsa án þess að nokkur sé þar til að slá inn lykilorð disksins: fjarvél, heimaþjónn, eða vél sem þú hefur afhent umboðsmanni. _Setup > Security > Passwordless Login_ setur lykil sem opnar diskinn í ræsimyndina, svo vélin ræsir beint á skjáborðið þitt, fyrir **Next boot**, **Next 3 boots**, eða **Always**. Það að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan það er kveikt verndar dulkóðunin ekki lengur vélina gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu á því aðeins eins lengi og þú þarft á því að halda. (Um uppsetningar án handavinnu á slíkum vélum, sjá [uppsetningar án eftirlits](06-unattended-installs.md).)

## SSH-lyklar

Sérhver tölva með TPM, öryggiskubburinn sem er innbyggður í flestar fartölvur síðan 2016, getur haft sinn eigin SSH-lykil, bundinn við þann kubb. Ekkert leyndarmál er nokkurn tíma afritað á milli tölvanna þinna, og það að týna fartölvu þýðir að fjarlægja einn lykil. Keyrðu `omarchy security ssh key` til að sjá opinbera lykil þessarar tölvu. Í fyrsta skipti býr það til einn.

Lykillinn virkar án lykilsetningar eða fyrirspurnar, og skrá hans er gagnslaus á öllum öðrum vélum, svo ekki er hægt að afrita hann af og nota annars staðar. Forrit sem keyrir sem þú á þessari tölvu getur samt notað hann á meðan það keyrir. TPM-lyklar eru ECDSA, ekki Ed25519, sem bæði GitHub og OpenSSH samþykkja.

Tölva án TPM, eins og Apple Silicon Mac, fær engan lykil frá Omarchy. Komdu með þinn eigin, með lykilsetningu.

Til að nota lykilinn á milli tölvanna þinna skaltu skrá þig inn með `gh auth login` til að sýna Publish og Revoke í SSH-valmyndinni.

1. Veldu _Setup > Security > SSH > Publish SSH Key to GitHub_ á hverri tölvu, eða keyrðu `omarchy security ssh publish`. Það býr til lykilinn ef enginn er til enn, afritar hann, og opnar síðu GitHub til að bæta honum við. Gefðu honum titil með nafni tölvunnar, svo þú getir greint þá að. Það er líka það sem leyfir þér að `git push` yfir SSH.
2. Á tölvu sem þú vilt skrá þig inn á skaltu velja _Setup > Security > SSH > Allow SSH Logins_ og velja að sækja lyklana þína frá GitHub.
3. Þegar þú bætir við eða hættir með tölvu skaltu velja _Setup > Security > SSH > Sync SSH Keys from GitHub_ (eða keyra `omarchy security ssh sync`) á þeim sem þú skráir þig inn á. Það bætir við lyklunum sem birtir voru síðan og fjarlægir þá sem þú hefur eytt af GitHub. Lyklar sem þú bættir við handvirkt eru látnir í friði. Sérhvert reikning er fest við GitHub-reikningsauðkenni sitt, svo ef einhver annar tekur nokkurn tíma yfir notendanafnið þitt neitar samstillingin frekar en að hleypa lyklunum þeirra inn. Eftir að þú endurnefnir þinn eigin reikning skaltu samstilla nýja nafnið.

Til að hætta með tölvu, eða loka á eina sem þú hefur týnt, skaltu velja _Setup > Security > SSH > Revoke SSH Key on GitHub_ (eða keyra `omarchy security ssh revoke`). Það opnar síðu GitHub með lyklunum þínum og sýnir fingrafar þessarar tölvu, svo þú getir eytt réttum, síðan samstilltu eins og í skrefi 3. Ef þú eyðir síðasta lyklinum á GitHub-reikningnum þínum neitar samstillingin frekar en að læsa þig úti, svo fjarlægðu `github:` línuna hans úr `~/.ssh/authorized_keys` handvirkt.

Ef sérhver lykill á samstilltum reikningi hefur þegar staðbundnar SSH-takmarkanir skráir samstillingin GitHub-reikningsauðkenni hans í `# omarchy-ssh-sync` athugasemd í `~/.ssh/authorized_keys`. Fjarlægðu þá athugasemd til að hætta samstillingu á meðan þú heldur takmörkuðu lyklunum þínum.

GitHub fjarlægir lykla sem ekki hafa verið notaðir með því í ár. Tölva sem aðeins skráir sig inn á aðrar tölvur þínar dettur út með þeim hætti, og næsta samstilling fjarlægir aðgang hennar.

## SSH-agent

Á tölvu með TPM keyrir Omarchy SSH-agent beint úr kassanum: TPM-agentinn, sem heldur lykli þessarar tölvu. Aðrir lyklar sem þú bætir við með `ssh-add` fara áfram til eigin agent OpenSSH á bak við hann, svo einn agent þjónar báðum, og þú slærð inn lykilsetningu lykils einu sinni fyrir hverja innskráningu.

Ef þú settir upp eldri gcr-agentinn áður lét Omarchy hann í friði. Veldu _Setup > Security > SSH > Switch SSH to TPM_ til að færa þig yfir, síðan skráðu þig út og aftur inn. Það býr til lykil þessarar tölvu, og ef `~/.ssh/config` sendir ssh til gcr beinir það þeirri línu að TPM-agentinum og heldur gömlu skránni sem `~/.ssh/config.bak`. Keyrðu `ssh-add path/to/private-key` eftir hverja innskráningu til að opna lykil sem gcr opnaði áður úr lyklakippunni þinni.

Ef þú notar 1Password fyrir SSH sendir `IdentityAgent` línan hans í `~/.ssh/config` ssh framhjá lykli þessarar tölvu, og `omarchy security ssh key` segir það. Fjarlægðu þá línu til að nota TPM-lykilinn, eða haltu báðum: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` sýnir hvernig á að leyfa TPM-agentinum að ná líka í lykla 1Password.

## Eldveggurinn

Eldveggurinn er kveiktur sjálfgefið og lokar allri umferð inn, með nokkrum undantekningum:

| Leyft inn | Ástæða |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) skráamiðlun |
| Multicast DNS (port 5353) | Leyfir prenturum og öðrum tækjum á netinu þínu að finna hvert annað. Það tilkynnir líka nafn tölvunnar þinnar þar. |
| Ping, DHCP, and UPnP discovery | Staðlaðar heimildir UFW, þar á meðal að fá vistfang frá beininum þínum |
| DNS queries from Docker containers | Samþykkt aðeins á Docker bridge vistfanginu (172.17.0.1), eigin nafnleysara tölvunnar, frá einkavistfangabilunum sem Docker gefur gámum sínum |

Tveir hlutir í viðbót eru læstir sem þú gætir búist við að væru opnir:

- **SSH er slökkt** þar til þú kveikir á því með _Setup > Security > SSH > Allow SSH Logins_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði, og opnar aðeins þá port 22 (takmarkað að hraða gegn þvingunartilraunum). _Stop SSH Logins_ í sömu valmynd slekkur á því aftur.
- **Docker getur ekki opnað port út í heiminn fyrir slysni.** Omarchy notar [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetninguna til að koma í veg fyrir að gámarnir þínir verði afhjúpaðir.

## Hvaðan hugbúnaðurinn þinn kemur

Sjálfgefið treystir Omarchy aðeins á pakka frá eigin core/extra/multilib hugbúnaðarsöfnum Arch (Arch Linux ARM á ARM vélum) og eigin Omarchy Package Repository. Þú getur sett upp hugbúnað frá AUR, en grunnuppsetningin gerir það ekki. Aðeins nokkrar valfrjálsar uppsetningar, eins og vafrar frá þriðja aðila, sækja frá AUR.

Dreifingarinnviðir Omarchy (ISO-in, Omarchy-pakkarnir, Arch-speglinn) eru hýstir á CDN Cloudflare, á bak við DDoS-vörn þess, sem heldur þeim tiltækum. Allt er undirritað, sjá [undirritunarlykla](#signing-keys).

## Að láta vél sem þú hefur þegar notað áfram

Ef þú ert að afhenda vélina þína einhverjum öðrum þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy-valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn lykilorð dulkóðunar drifsins ef beðið er um það, og endurræstu.

Það þurrkar út sérhvern notendareikning og allt í `/home`, hendir öllum pökkunum og kerfisbreytingunum sem þú gerðir síðan uppsetningu, og hreinsar auðkenni vélarinnar: nettengingar, host-lykla, og allt. Það sem kemur aftur upp er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann sinn að slá inn sitt eigið nafn og lykilorð, sem opnar líka drifið ef það er dulkóðað.

Þrjá hluti á að vita fyrst:

- Það virkar með því að endurheimta grunn [skyndimyndina](48-system-snapshots.md) sem uppsetningarforritið tekur, svo það er aðeins tiltækt á vélum sem settar eru upp frá Omarchy ISO.
- Factory reset er ekki örugg þurrkun. Á ódulkóðuðu drifi eyðir það skrám þínum, og á dulkóðuðu breytir það lykilorðinu án þess að endurdulkóða það sem þar var. Ef gögnin voru viðkvæm skaltu nota örugga þurrkunaraðferð framleiðanda drifsins áður en þú setur upp aftur og afhendir vélina.
- Ef þú kveiktir á Secure Boot skaltu [slökkva á því](#turn-off-secure-boot) fyrir endurstillinguna. Vél sem var færð yfir í systemd-boot fyrir Secure Boot fer aftur í upprunalega boot loader sinn, svo næsti eigandi hennar setur Secure Boot upp frá byrjun.

## Undirritunarlyklar

Sérhvert Omarchy ISO og pakki er undirritað, svo þú getur athugað að það sem þú sóttir er það sem Omarchy birti. Opinberi lykillinn fyrir allar ISO-undirritanir og pakka Omarchy-hugbúnaðarsafnsins er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu hjá openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann líka, og er hvernig öll framtíðarbreyting á lykli nær til vélarinnar þinnar.

Þú getur fundið undirritunina fyrir hvaða ISO-útgáfu sem er með því að bæta `.sig` við URL þess, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eða `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO Kína-útgáfunnar byrja með `omarchy-cn` í staðinn, eins og `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fær tölvuna þína til að athuga að boot loaderinn (litla forritið sem ræsir Omarchy) og kjarninn séu undirrituð áður en hún ræsir þau, svo ekkert sem átt hefur verið við getur hlaðist við ræsingu. Þú þarft þess ekki fyrir daglega notkun, en sumir leikir gera það, eins og [Fortnite](23-gaming.md#fortnite).

Það virkar á flestum Intel og AMD PC tölvum, og á UEFI ARM64 vélum með TPM 2.0, ARM SMMU, og undirritaða ARM64 kjarnanum (`linux-omarchy-efi-signed`, eins og studdar Snapdragon fartölvur). Það er ekki tiltækt á Mac tölvum, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, eða ARM vélum án TPM 2.0 eða stjórnun UEFI Secure Boot lykla. ZBook þarf lausn fyrir svefn sem stangast á við Secure Boot.

Auðveldasta leiðin til að setja það upp er _Setup > Security > Secure Boot_ í Omarchy-valmyndinni (`Super + Space`), sem leiðir þig í gegnum allt hér að neðan og opnast aftur eftir hverja endurræsingu. Ef sá valmyndarliður er ekki þar er Secure Boot ekki tiltækt á þessari uppsetningu. Skrefin hér að neðan eru sami hluturinn gerður handvirkt.

Nokkur skref gerast í UEFI stillingunum þínum, uppsetningarskjá fastbúnaðarins sem áður var kallaður BIOS. `systemctl reboot --firmware-setup` endurræsir beint inn í hann.

### Áður en þú byrjar

Veistu hvað þú gefur upp:

- Dvala virkar ekki á meðan Secure Boot er kveikt.
- Ekki er hægt að endurheimta sumar eldri skyndimyndir.

Athugaðu síðan hvert af þessu:

- **Windows með BitLocker?** [Settu BitLocker í bið](#windows-and-bitlocker) áður en þú breytir einhverju í UEFI stillingunum þínum.
- **Uppfært?** Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- **TPM 2.0 og IOMMU kveikt?** Í UEFI stillingunum þínum skaltu kveikja á **TPM 2.0**, öryggiskubbinum í tölvunni þinni (oft kallaður Intel PTT eða AMD fTPM), og **IOMMU**, sem girðir af hvað tæki geta náð í í minni (Intel VT-d eða AMD-Vi).
- **Geturðu hreinsað Secure Boot lyklana?** UEFI stillingarnar þínar verða að leyfa þér það. Sumar fartölvur, eins og margar Razer Blade, gera það ekki, og geta ekki notað Secure Boot enn.
- **Enn á Limine með MBR disk?** Áður en Omarchy getur skipt yfir í systemd-boot fyrir Secure Boot verður diskurinn sem heldur EFI kerfishlutanum þínum að nota GPT. Skiptingin stoppar áður en hún gerir breytingar ef hún finnur MBR (`dos`).
- **Hvaða boot loader?** Keyrðu `omarchy boot backend`. Ef það segir `limine` verður þú að nota valmyndina frekar en skrefin hér að neðan, því hún færir tölvuna þína fyrst yfir í systemd-boot, boot loaderinn sem Secure Boot þarf. Það tekur tvær endurræsingar og er ekki hægt að afturkalla. Færslan eyðir eldri skyndimyndunum þínum, og Windows kann að detta út af ræsivalmyndinni, svo vertu viss um að eigin ræsivalmynd tölvunnar þinnar geti ræst Windows áður en þú byrjar.

### Kveiktu á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef það prentar ekkert ertu tilbúinn. Ef það tilkynnir vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklunum þess, eða þú stjórnar lyklunum þínum með `sbctl`, skaltu sleppa í skref 3. Ef þú treystir á aðra sérsniðna Secure Boot lykla skaltu stoppa hér og athuga hjá þeim sem stjórnar þeim lyklum. Að hreinsa þá getur komið í veg fyrir að annað stýrikerfi ræsi. Annars skaltu endurræsa inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup`, hreinsa alla Secure Boot lykla eins og sýnt er í töflunni hér að neðan, síðan vista og hætta.

3. Aftur í Omarchy skaltu skrá Secure Boot lyklana:

   ```bash
   sudo omarchy boot secure enable
   ```

   Á Snapdragon X2 HP OmniBook Ultra 14 skaltu endurræsa beint inn í UEFI stillingar með `systemctl reboot --firmware-setup` og setja **Secure Boot** á **Enabled** áður en þú ræsir Omarchy. Við fyrstu ræsingu strax eftir **Clear All Secure Boot Keys** getur HP fastbúnaður þurrkað nýskráða lykla einu sinni (jafnvel þegar farið er beint inn í UEFI); ef UEFI sýnir enn **Platform Key: Not Enrolled** skaltu hætta án þess að vista, skrá einu sinni enn, síðan virkja **Secure Boot** í UEFI. Á öðrum gerðum skaltu endurræsa venjulega.

4. Flestar tölvur kveikja á Secure Boot sjálfar eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI stillingunum þínum. Á ASUS borðum skaltu líka setja **OS Type** á **Windows UEFI Mode**.

5. Athugaðu að það virki. Sérhver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú settir BitLocker í bið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Að hreinsa Secure Boot lykla

Veldu valkostinn sem hreinsar **alla** lykla. Ekki velja **Restore Factory Keys**, **Reset All Keys**, eða **Reset BIOS Defaults**. Nöfn valmynda eru mismunandi á milli gerða, svo athugaðu handbók tölvunnar þinnar ef þú finnur það ekki.

| Vörumerki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Láttu Custom Mode vera kveikt. Á gerðum með InsydeH2O _Security_ valmynd (eins og XPS 13 DX13260) skaltu setja **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, síðan undir _Expert Key Management_ virkja **Custom Mode** og setja **Delete all Keys** á **YES**; samþykktu hvaða staðfestingarkóða sem birtist við endurræsingu. Sjá [Úrræðaleit](#troubleshooting). Ef skjárinn helst svartur við ræsingu á eftir á borðtölvu með skjákorti skaltu tengja skjáinn í móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: settu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: settu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: settu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu nei ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: settu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eða _Boot Options_ á OmniBook): **Clear All Secure Boot Keys**, síðan staðfestu þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Láttu **Enforce Secure Boot** vera kveikt. |

### Windows and BitLocker

BitLocker er dulkóðun diska í Windows, og það getur krafist endurheimtarlykils síns þegar ræsiuppsetningin breytist. Svo ef þú notar líka Windows með BitLocker skaltu setja það í bið á meðan þú setur upp Secure Boot. (Að setja í bið er nóg hér. Að setja Omarchy upp við hliðina á Windows er öðruvísi: fyrir það verður að [slökkva alveg á BitLocker](04-dual-boot-install.md#bitlocker).)

Fyrst skaltu vista 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Síðan, áður en þú breytir neinum UEFI stillingum, skaltu opna skel sem stjórnandi í Windows og keyra:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúinn að kveikja aftur á BitLocker skaltu ræsa Windows frá eigin ræsivalmynd tölvunnar þinnar og keyra þetta í stjórnandaskel.

```powershell
manage-bde -protectors -enable C:
```

### Slökktu á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [setja það í bið](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI stillingarnar þínar með `systemctl reboot --firmware-setup` og settu **Secure Boot** á **Disabled**.
3. Aftur í Omarchy skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú settir BitLocker í bið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lagfæring |
|---|---|
| Athugunin nefnir DKMS einingar | DKMS einingar eru reklar sem tölvan þín byggði sjálf, og Secure Boot getur ekki hlaðið þeim. Fjarlægðu `-dkms` pakkann sem hún nefnir og möppuna hans sem eftir er í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar þurfa að `linux-omarchy` sé eini kjarninn þinn, og ekki haldið aftur af uppfærslum. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI stillingunum þínum. Ef PCR bankastilling er til skaltu velja **SHA-256**. |
| IOMMU er ekki tiltækt | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy boot rebuild` og endurræstu. |
| `immutable` lyklavilla við skráningu | Fastbúnaðurinn þinn kann að hafa hreinsað aðeins einn lykil. Ef þú ert að setja upp með nýjum lyklum skaltu nota valkostinn sem hreinsar **alla** Secure Boot lykla. |
| Uppsetningin heldur áfram að biðja þig um að hreinsa lyklana, eða UEFI býður aðeins upp á **Audit Mode** | Á Dell fastbúnaði sem verður fyrir áhrifum skaltu hreinsa alla Secure Boot lykla og velja **Audit Mode** í UEFI. Á XPS 13 DX13260 InsydeH2O fastbúnaði (_Security_ flipanum) skaltu setja **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, síðan undir _Expert Key Management_ setja **Custom Mode** á **Enabled** og **Delete all Keys** á **YES**, og samþykkja staðfestingarkóðann sem birtist við endurræsingu. Framkvæmd Secure Boot helst slökkt á meðan fastbúnaðurinn er í Audit Mode. Ræstu Omarchy og opnaðu _Setup > Security > Secure Boot_. Veldu **Re-enroll Secure Boot keys** ef það er boðið upp á það, síðan staðfestu **Enable Secure Boot now?** og fylgdu endurræsingarleiðbeiningum hjálparinnar. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI stillingunum þínum. Á ASUS borðum skaltu líka setja **OS Type** á **Windows UEFI Mode**. |
| `extra signature` villa | Annað tól, eins og `sbctl sign`, hefur endurundirritað ræsis skrár Omarchy. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir hvert slóð sem skráð er á `sbctl tracking` línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir loaderinn skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy boot rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Factory reset eða endurheimt skyndimyndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |
