# Öryggi

Omarchy tekur öryggi gríðarlega alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _Real Work_ í _Real World_, þar sem það að týna fartölvu getur ekki leitt til öryggisneyðar. Beint úr kassanum, án þess að þú þurfir að setja neitt upp:

- **Núverandi Omarchy ISO dulkóðar kerfið þitt og skrárnar.** Það notar LUKS, staðlaða dulkóðun diska í Linux. Lykilorðið fyrir diskinn verndar skrárnar þínar ef tölvan týnist eða henni er stolið. Eldri uppsetningar gætu hafa verið settar upp án dulkóðunar.
- **Kveikt er á eldveggnum.** Öll umferð inn er stöðvuð nema það litla sem heimanet þarf. Sjá [eldvegginn](#the-firewall).
- **Öryggisleiðréttingar berast fljótt.** Arch, dreifingin sem Omarchy byggir á, er rúllandi dreifing, svo leiðrétting á hvaða veikleika sem er er tiltæk um leið og hún hefur verið pökkuð. Keyrðu `omarchy update` og þú ert með hana.
- **Hugbúnaðurinn þinn kemur af stuttum lista yfir uppruna.** Sjá [hvaðan hugbúnaðurinn þinn kemur](#where-your-software-comes-from).

Restin af þessum kafla fjallar um það sem þú getur breytt: lykilorðin þín, hvenær vélin biður um þau, hvernig á að afhenda vél áfram og Secure Boot. Um innskráningu með fingrafari og FIDO2, sjá [auðkenningu með vélbúnaði](38-hardware-authentication.md).

## Að breyta lykilorðunum þínum

Dulkóðuð uppsetning hefur tvö lykilorð: annað opnar drifið við ræsingu, hitt er fyrir innskráningu og `sudo`. Uppsetningin gerir þau eins og _Update > Password_ í Omarchy-valmyndinni (`Super + Space`) breytir báðum saman, svo þau haldast eins. Það biður um núverandi lykilorð drifsins, síðan það nýja, breytir því á drifinu og setur síðan innskráningarlykilorðið þitt eins.

- Á vél án dulkóðunar drifs breytir það aðeins innskráningarlykilorðinu þínu.
- Ef breyting rofnar skaltu keyra _Update > Password_ aftur. Það biður um lykilorðið sem opnar drifið núna, lýkur breytingunni og setur innskráningarlykilorðið þitt eins og það.
- Til að breyta lykilorði annars dulkóðaðs drifs skaltu keyra `omarchy drive password` í útstöð.

## Sudo án lykilorðs

Stundum viltu að `sudo` hætti að spyrja, oftast þegar gervigreindarumboðsmaður vinnur langa lotu kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ kveikir á því og það helst kveikt, líka við endurræsingar, þar til þú slekkur á því. Viðvörunartákn, rautt í flestum þemum, situr við hlið hinna vísanna í efstu stikunni allan tímann. Smelltu á það, eða keyrðu skipunina aftur, til að slökkva á sudo án lykilorðs. Úr útstöð er það `omarchy security passwordless sudo`.

Ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir aftur: villa þýðir ekki að slökkt sé á sudo án lykilorðs.

Vertu með augun opin fyrir þessu: á meðan kveikt er á því getur allt sem keyrir sem notandinn þinn gert allt sem rótarnotandi án þess að vera spurt. Það er allur tilgangurinn og það er líka öll áhættan.

## Lás á disk

Á tölvu með TPM 2.0 öryggiskubb tengir _Setup > Security > Disk Lock_ dulkóðaða diskinn þinn við þessa tölvu. Þú slærð samt inn sama lykilorð fyrir diskinn við ræsingu, en það virkar aðeins ásamt kubbnum, svo einhver sem tekur diskinn út, eða afritar hann, getur ekki opnað hann með lykilorðinu einu. Ný uppsetning kveikir venjulega á þessu sjálf þegar tölvan styður það, en lætur það vera slökkt á dulkóðuðum diski sem þú bjóst til handvirkt.

Þegar þú kveikir á því færðu endurheimtarlykil, nema diskurinn hafi þegar einn. Geymdu hann í lykilorðastjóranum þínum: hann opnar diskinn ef kubburinn er einhvern tímann endurstilltur eða honum er skipt út. Veldu Disk Lock aftur til að slökkva á því, sem þú ættir að gera áður en þú færir diskinn í aðra tölvu eða skiptir um móðurborð. Í útstöð gerir `omarchy security tpm` það sama.

## Innskráning án lykilorðs

Sumar vélar þurfa að ræsa án þess að nokkur sé þar til að slá inn lykilorð disksins: fjartengd vél, heimaþjónn eða vél sem þú hefur afhent umboðsmanni. _Setup > Security > Passwordless Login_ setur lykil sem opnar diskinn inn í ræsimyndina, svo vélin ræsir beint inn á skjáborðið þitt. Þegar vakið er úr svefni eða af aðgerðalausum skjá hættir hún líka að biðja um lykilorðið þitt, svo þú ert aðeins spurður þegar þú læstir skjánum sjálfur. Það helst kveikt, með viðvörunartákni í efstu stikunni, þar til þú smellir á það tákn eða keyrir það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan kveikt er á því verndar dulkóðunin vélina ekki lengur gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu aðeins á því eins lengi og þú þarft á því að halda. (Um uppsetningar á slíkum vélum án handa, sjá [uppsetningar án eftirlits](06-unattended-installs.md).)

## SSH-lyklar

Sérhver tölva með TPM, öryggiskubbinn sem hefur verið innbyggður í flestar fartölvur síðan 2016, getur haft sinn eigin SSH-lykil, bundinn þeim kubb. Ekkert leynilegt er nokkurn tímann afritað á milli tölvanna þinna og það að týna fartölvu þýðir að fjarlægja einn lykil. Keyrðu `omarchy security ssh key` til að sjá opinbera lykil þessarar tölvu. Í fyrsta skipti býr það einn til.

Lykillinn virkar án lykilsetningar eða fyrirspurnar og skráin hans er gagnslaus á hverri annarri vél, svo ekki er hægt að afrita hann af og nota annars staðar. Forrit sem keyrir sem þú á þessari tölvu getur samt notað hann á meðan það keyrir. TPM-lyklar eru ECDSA, ekki Ed25519, sem bæði GitHub og OpenSSH samþykkja.

Tölva án TPM, eins og Apple Silicon Mac, fær engan lykil frá Omarchy. Komdu með þinn eigin, með lykilsetningu.

Til að nota lykilinn á milli tölvanna þinna skaltu skrá þig inn með `gh auth login` til að sýna Publish og Revoke í SSH-valmyndinni.

1. Veldu _Setup > Security > SSH > Publish Key to GitHub_ á hverri tölvu, eða keyrðu `omarchy security ssh publish`. Það býr til lykilinn ef enginn er til enn, afritar hann og opnar síðu GitHub til að bæta honum við. Gefðu honum titil með nafni tölvunnar, svo þú getir greint þær í sundur. Það er líka það sem gerir þér kleift að `git push` yfir SSH.
2. Á tölvu sem þú vilt skrá þig inn á skaltu velja _Setup > Security > SSH > Allow Logins_ og velja að sækja lykla þína frá GitHub.
3. Þegar þú bætir við eða hættir að nota tölvu skaltu velja _Setup > Security > SSH > Sync Keys from GitHub_ (eða keyra `omarchy security ssh sync`) á þeim sem þú skráir þig inn á. Það bætir við lyklum sem birtir hafa verið síðan og fjarlægir þá sem þú hefur eytt af GitHub. Lyklum sem þú bættir við handvirkt er látið vera í friði. Sérhver reikningur er festur við GitHub-reikningsauðkenni sitt, svo ef einhver annar tekur nokkurn tímann yfir notendanafnið þitt neitar samstilling frekar en að hleypa lyklum þeirra inn. Eftir að þú hefur endurnefnt eigin reikning skaltu samstilla nýja nafnið.

Til að hætta að nota tölvu, eða loka á eina sem þú hefur týnt, veldu _Setup > Security > SSH > Revoke Key on GitHub_ (eða keyrðu `omarchy security ssh revoke`). Það opnar síðu GitHub með lyklunum þínum og sýnir fingrafar þessarar tölvu, svo þú getir eytt rétta, samstilltu síðan eins og í skrefi 3. Ef þú eyðir síðasta lyklinum á GitHub-reikningnum þínum neitar samstilling frekar en að loka þig úti, svo fjarlægðu `github:` línuna hans úr `~/.ssh/authorized_keys` handvirkt.

Ef sérhver lykill á samstilltum reikningi hefur þegar staðbundnar SSH-takmarkanir skráir samstilling GitHub-reikningsauðkenni hans í `# omarchy-ssh-sync` athugasemd í `~/.ssh/authorized_keys`. Fjarlægðu þá athugasemd til að hætta samstillingu en halda takmörkuðu lyklunum þínum.

GitHub fjarlægir lykla sem ekki hafa verið notaðir með því í eitt ár. Tölva sem aðeins skráir sig inn á aðrar tölvur þínar mun detta út á þann hátt og næsta samstilling fjarlægir aðgang hennar.

## SSH-umboðsmaður

Á tölvu með TPM keyrir Omarchy SSH-umboðsmann beint úr kassanum: TPM-umboðsmanninn, sem geymir lykil þessarar tölvu. Aðrir lyklar sem þú bætir við með `ssh-add` fara áfram til eigin umboðsmanns OpenSSH á bak við hann, svo einn umboðsmaður þjónar báðum og þú slærð lykilsetningu lykils inn einu sinni á hverja innskráningu.

Ef þú settir upp eldri gcr-umboðsmanninn áður lét Omarchy hann í friði. Veldu _Setup > Security > SSH > Switch to TPM_ til að færa þig yfir, skráðu þig síðan út og aftur inn. Það býr til lykil þessarar tölvu og ef `~/.ssh/config` sendir ssh til gcr bendir það þeirri línu á TPM-umboðsmanninn og geymir gömlu skrána sem `~/.ssh/config.bak`. Keyrðu `ssh-add path/to/private-key` eftir hverja innskráningu til að opna lykil sem gcr opnaði áður úr lyklakippunni þinni.

Ef þú notar 1Password fyrir SSH sendir `IdentityAgent` línan þess í `~/.ssh/config` ssh framhjá lykli þessarar tölvu og `omarchy security ssh key` segir það. Fjarlægðu þá línu til að nota TPM-lykilinn, eða haltu báðum: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` sýnir hvernig á að leyfa TPM-umboðsmanninum að ná líka í lykla 1Password.

## Eldveggurinn

Kveikt er á eldveggnum sjálfgefið og hann stöðvar alla umferð inn, með fáum undantekningum:

| Leyft inn | Ástæða |
| --- | --- |
| Gátt 53317 | [LocalSend](https://localsend.org/) deiling skráa |
| Multicast DNS (gátt 5353) | Leyfir prenturum og öðrum tækjum á netinu þínu að finna hvert annað. Það tilkynnir líka nafn tölvunnar þinnar þar. |
| Ping, DHCP og UPnP uppgötvun | Venjulegar heimildir UFW, þar á meðal að fá vistfang frá beininum þínum |
| DNS-fyrirspurnir frá Docker-gámum | Samþykktar aðeins á Docker-brúarvistfanginu (172.17.0.1), eigin nafnamiðlara tölvunnar, frá einkavistfangasviðunum sem Docker gefur gámum sínum |

Tvö atriði í viðbót eru læst sem þú gætir búist við að væru opin:

- **Slökkt er á SSH** þar til þú kveikir á því með _Setup > Security > SSH > Allow Logins_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði og opnar aðeins þá gátt 22 (með takmörkuðum hraða gegn tilraunum með hráu afli). _Stop Logins_ í sömu valmynd slekkur á því aftur.
- **Docker getur ekki opnað gáttir út í heiminn fyrir slysni.** Omarchy notar [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetninguna til að koma í veg fyrir að gámarnir þínir verði útsettir.

## Hvaðan hugbúnaðurinn þinn kemur

Sjálfgefið treystir Omarchy aðeins á pakka úr eigin core/extra/multilib hugbúnaðarsöfnum Arch (Arch Linux ARM á ARM-vélum) og eigin Omarchy Package Repository. Innbyggðu uppsetningarforritin fyrir vafra og ritil nota líka þessi söfn. Þú getur samt sett upp hugbúnað úr AUR með _Install > AUR_.

Dreifingarinnviðir Omarchy (ISO-in, Omarchy-pakkarnir, Arch-spegillinn) eru hýstir á CDN Cloudflare, á bak við DDoS-vörn þess, sem heldur þeim tiltækum. Allt er undirritað, sjá [undirritunarlykla](#signing-keys).

## Að afhenda vél sem þú hefur þegar notað

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy-valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn lykilorð dulkóðunar drifsins ef beðið er um það og endurræstu.

Það þurrkar út sérhvern notandareikning og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu og hreinsar auðkenni vélarinnar: nettengingar, lykla hýsils og allt. Það sem kemur aftur upp er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann að slá inn eigið nafn og lykilorð, sem opnar líka drifið ef það er dulkóðað.

Þrjú atriði sem vert er að vita fyrst:

- Það virkar með því að endurheimta grunn [skyndimyndina](48-system-snapshots.md) sem uppsetningarforritið tekur, svo það er aðeins tiltækt á vélum sem settar voru upp af Omarchy ISO.
- Endurstilling í verksmiðjustillingar er ekki örugg eyðing. Á ódulkóðuðum drifi eyðir hún skrám þínum og á dulkóðuðum breytir hún lykilorðinu án þess að endurdulkóða það sem þar var. Ef gögnin voru viðkvæm skaltu nota örugga eyðingaraðferð framleiðanda drifsins áður en þú setur upp aftur og afhendir vélina.
- Ef þú kveiktir á Secure Boot skaltu [slökkva á því](#turn-off-secure-boot) fyrir endurstillinguna. Vél sem var færð yfir í systemd-boot fyrir Secure Boot fer aftur í upprunalega ræsiforritið sitt, svo næsti eigandi hennar setur Secure Boot upp frá byrjun.

## Undirritunarlyklar

Sérhvert Omarchy ISO og sérhver pakki er undirritaður, svo þú getur athugað að það sem þú sóttir sé það sem Omarchy birti. Opinberi lykillinn fyrir allar ISO-undirritanir og pakka Omarchy-safnsins er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann líka og er leiðin sem sérhver framtíðarbreyting á lykli nær til vélarinnar þinnar.

Þú getur fundið undirritun fyrir sérhverja ISO-útgáfu með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO kínversku útgáfunnar byrja á `omarchy-cn` í staðinn, eins og `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lætur tölvuna þína athuga að ræsiforritið (litla forritið sem ræsir Omarchy) og kjarninn séu undirrituð áður en hún ræsir þau, svo ekkert sem hefur verið átt við getur hlaðist við ræsingu. Þú þarft þess ekki til daglegrar notkunar, en sumir leikir gera það, eins og [Fortnite](23-gaming.md#fortnite).

Það virkar á flestum Intel- og AMD-tölvum og á UEFI ARM64-vélum með TPM 2.0, ARM SMMU og undirritaða ARM64-kjarnanum (`linux-omarchy-efi-signed`, eins og studdar Snapdragon-fartölvur). Það er ekki tiltækt á Mac, Raspberry Pi, Steam Deck eða ARM-vélum án TPM 2.0 eða stjórnunar lykla UEFI Secure Boot.

Auðveldasta leiðin til að setja það upp er _Setup > Security > Secure Boot_ í Omarchy-valmyndinni (`Super + Space`), sem leiðir þig í gegnum uppsetninguna og opnast aftur eftir hverja endurræsingu. Ef sá valmyndarliður er ekki þar er Secure Boot ekki tiltækt á þessari uppsetningu. Skrefin hér að neðan eru það sama gert handvirkt. Á MSI-borðum skaltu líka athuga forstillingu fastbúnaðarins í skrefi 4 í [Að kveikja á Secure Boot](#turn-on-secure-boot).

Nokkur skref gerast í UEFI-stillingunum þínum, uppsetningarskjá fastbúnaðarins sem áður var kallaður BIOS. `systemctl reboot --firmware-setup` endurræsir beint inn í hann.

### Áður en þú byrjar

Vita hvað þú gefur eftir:

- Dvala virkar ekki á meðan kveikt er á Secure Boot.
- Ekki er hægt að endurheimta sumar eldri skyndimyndir.

Athugaðu síðan hvert af þessum:

- **Windows með BitLocker?** [Stöðvaðu BitLocker tímabundið](#windows-and-bitlocker) áður en þú breytir neinu í UEFI-stillingunum þínum.
- **Uppfært?** Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- **Kveikt á TPM 2.0 og IOMMU?** Í UEFI-stillingunum þínum skaltu kveikja á **TPM 2.0**, öryggiskubbnum í tölvunni þinni (oft kallað Intel PTT eða AMD fTPM), og **IOMMU**, sem girðir af það sem tæki geta náð í minni (Intel VT-d eða AMD-Vi).
- **Getur þú hreinsað Secure Boot-lyklana?** UEFI-stillingarnar þínar verða að leyfa þér það. Sumar fartölvur, eins og margar Razer Blades, gera það ekki og geta ekki notað Secure Boot enn.
- **Enn á Limine með MBR-disk?** Áður en Omarchy getur skipt yfir í systemd-boot fyrir Secure Boot verður diskurinn sem geymir EFI-kerfissneiðina þína að nota GPT. Skiptingin stöðvast áður en hún gerir breytingar ef hún finnur MBR (`dos`).
- **Hvaða ræsiforrit?** Keyrðu `omarchy boot backend`. Ef það segir `limine` verður þú að nota valmyndina frekar en skrefin hér að neðan, því hún færir fyrst tölvuna þína yfir í systemd-boot, ræsiforritið sem Secure Boot þarf. Það tekur tvær endurræsingar og er ekki hægt að afturkalla. Flutningurinn eyðir eldri skyndimyndum þínum og Windows gæti dottið af ræsivalmyndinni, svo vertu viss um að eigin ræsivalmynd tölvunnar geti ræst Windows áður en þú byrjar.

### Að kveikja á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef það prentar ekkert ertu tilbúinn. Ef það tilkynnir vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og geymt lykla þess, eða þú stjórnar lyklunum þínum með `sbctl`, slepptu í skref 3. Ef þú treystir á aðra sérsniðna Secure Boot-lykla skaltu stoppa hér og athuga hjá þeim sem stjórnar þeim lyklum. Að breyta þeim getur stöðvað annað stýrikerfi frá því að ræsa. Annars skaltu endurræsa inn í UEFI-stillingarnar þínar með `systemctl reboot --firmware-setup` og fylgja skrefunum fyrir fastbúnaðinn þinn hér að neðan til að fara í Setup Mode. Vistaðu lokabreytingarnar þínar og ræstu Omarchy.

3. Aftur í Omarchy, skráðu Secure Boot-lyklana:

   ```bash
   sudo omarchy boot secure enable
   ```

   Á Snapdragon X2 HP OmniBook Ultra 14 skaltu endurræsa beint inn í UEFI-stillingar með `systemctl reboot --firmware-setup` og setja **Secure Boot** á **Enabled** áður en þú ræsir Omarchy. Við fyrstu ræsingu strax eftir **Clear All Secure Boot Keys** getur HP-fastbúnaður þurrkað út nýskráða lykla einu sinni (jafnvel þegar farið er beint inn í UEFI); ef UEFI sýnir enn **Platform Key: Not Enrolled** skaltu hætta án þess að vista, skrá einu sinni enn og kveikja síðan á **Secure Boot** í UEFI. Á öðrum gerðum skaltu endurræsa venjulega.

4. Flestar tölvur kveikja á Secure Boot sjálfar eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI-stillingunum þínum. Á ASUS-borðum skaltu líka setja **OS Type** á **Windows UEFI Mode**.

   Á MSI-borðum, ef UEFI-stillingarnar þínar eru með valkostinn **Secure Boot Preset**, vertu viss um að hann sé stilltur á **Maximum Security**, jafnvel þótt kveikt hafi verið á Secure Boot sjálfkrafa. Gerðu þetta áður en þú heldur áfram með BitLocker ef þú stöðvaðir það tímabundið. Forstillingin **Hardware/OS Compatibility** getur leyft ræsihluti sem standast ekki undirritunarathuganir.

5. Athugaðu að það virki. Sérhver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Að hreinsa Secure Boot-lykla

Notaðu skrefin fyrir fastbúnaðinn þinn til að fara í Setup Mode. Á öðrum vörumerkjum skaltu velja valkostinn sem hreinsar **alla** Secure Boot-lykla. Veldu **Restore Factory Keys** aðeins þegar þessi skref kalla eftir því. Forðastu **Reset All Keys** og **Reset BIOS Defaults**. Nöfn valmynda eru mismunandi eftir gerðum, svo athugaðu handbók tölvunnar þinnar ef þú finnur ekki valkostinn.

| Vörumerki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode**, síðan **Delete All Keys**. Láttu Custom Mode vera kveikt. Á gerðum með InsydeH2O _Security_ valmynd (eins og XPS 13 DX13260) skaltu setja **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, síðan undir _Expert Key Management_ virkja **Custom Mode** og setja **Delete all Keys** á **YES**; samþykktu hvaða staðfestingarkóða sem birtist við endurræsingu. Sjá [Úrræðaleit](#troubleshooting). Ef skjárinn helst svartur við ræsingu á eftir á borðtölvu með skjákorti skaltu tengja skjáinn í móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: settu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: settu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys**, síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: settu **Secure Boot Mode** á **Custom**, síðan _Key Management > Reset to Setup Mode_. Svaraðu neitandi ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: settu **Secure Boot Mode** á **Custom**, síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eða _Boot Options_ á OmniBook): **Clear All Secure Boot Keys**, staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > PK Options_: eyddu aðeins **Platform Key (PK)**. Láttu **Enforce Secure Boot** vera eins og það er á meðan þú eyðir PK. Forðastu **Erase all Secure Boot Settings**, sem getur falið Secure Boot-stöðuna fyrir Linux á fastbúnaði sem verður fyrir áhrifum. Ef þú eyddir lyklunum þegar skaltu slökkva á **Enforce Secure Boot**, velja **Restore Secure Boot to Factory Settings**, vista síðan og ræsa Omarchy einu sinni. Farðu aftur í fastbúnað til að eyða PK og láttu **Enforce Secure Boot** vera slökkt þar til Omarchy skráir lykla sína. Eftir skráningu og endurræsingu skaltu kveikja aftur á **Enforce Secure Boot** í UEFI ef Secure Boot helst slökkt. |

### Windows og BitLocker

BitLocker er dulkóðun diska í Windows og það getur krafist endurheimtarlykils síns þegar ræsiuppsetningin breytist. Svo ef þú notar líka Windows með BitLocker skaltu stöðva það tímabundið á meðan þú setur upp Secure Boot. (Það er nóg hér að stöðva tímabundið. Að setja Omarchy upp við hlið Windows er öðruvísi: fyrir það verður að [slökkva alveg á BitLocker](04-dual-boot-install.md#bitlocker).)

Fyrst skaltu vista 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Síðan, áður en þú breytir neinum UEFI-stillingum, opnaðu útstöð sem stjórnandi í Windows og keyrðu:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúinn að kveikja aftur á BitLocker skaltu ræsa Windows úr eigin ræsivalmynd tölvunnar þinnar og keyra þetta í stjórnandaútstöð.

```powershell
manage-bde -protectors -enable C:
```

### Að slökkva á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [stöðva það tímabundið](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI-stillingarnar þínar með `systemctl reboot --firmware-setup` og settu **Secure Boot** á **Disabled**.
3. Aftur í Omarchy, keyrðu:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú stöðvaðir BitLocker tímabundið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lagfæring |
|---|---|
| Athugunin nefnir DKMS-einingar | DKMS-einingar eru reklar sem tölvan þín bjó til sjálf og Secure Boot getur ekki hlaðið þeim. Fjarlægðu `-dkms` pakkann sem hún nefnir og möppuna sem eftir er í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox-stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar krefjast þess að `linux-omarchy` sé eini kjarninn þinn og að honum sé ekki haldið eftir frá uppfærslum. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI-stillingunum þínum. Ef PCR-bankastilling er til skaltu velja **SHA-256**. |
| IOMMU er ekki tiltækt | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI-stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy boot rebuild` og endurræstu. |
| `immutable` lyklavilla við skráningu | Fyrirliggjandi fastbúnaðarlykill gæti verið að hindra skráningu. Ef þú ert að setja upp með nýjum lyklum skaltu fylgja [leiðbeiningunum fyrir fastbúnaðinn þinn](#clearing-secure-boot-keys) til að fara í Setup Mode. |
| Uppsetning heldur áfram að biðja þig um að hreinsa lyklana, eða UEFI býður aðeins upp á **Audit Mode** | Á fastbúnaði Dell sem verður fyrir áhrifum skaltu hreinsa alla Secure Boot-lykla og velja **Audit Mode** í UEFI. Á XPS 13 DX13260 InsydeH2O-fastbúnaði (_Security_ flipanum) skaltu setja **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, síðan undir _Expert Key Management_ setja **Custom Mode** á **Enabled** og **Delete all Keys** á **YES** og samþykkja staðfestingarkóðann sem birtist við endurræsingu. Framfylging Secure Boot helst slökkt á meðan fastbúnaðurinn er í Audit Mode. Ræstu Omarchy og opnaðu _Setup > Security > Secure Boot_. Veldu **Re-enroll Secure Boot keys** ef það er í boði, staðfestu síðan **Enable Secure Boot now?** og fylgdu leiðbeiningum hjálparinnar um endurræsingu. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI-stillingunum þínum. Á ASUS-borðum skaltu líka setja **OS Type** á **Windows UEFI Mode**. |
| `extra signature` villa | Annað tól, eins og `sbctl sign`, hefur endurundirritað ræsisrár Omarchy. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir hverja slóð sem talin er upp á `sbctl tracking` línunni. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir hleðsluforritið skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy boot rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Endurstilling í verksmiðjustillingar eða endurheimt skyndimyndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |
