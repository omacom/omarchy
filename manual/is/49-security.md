# Öryggi

Omarchy tekur öryggi afar alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _raunveruleg verk_ í _raunverulega heiminum_, þar sem það að týna fartölvu getur ekki leitt til öryggisneyðar. Beint úr kassanum, án þess að þú þurfir að setja neitt upp:

- **Núverandi Omarchy ISO dulritar kerfið þitt og skrárnar þínar.** Það notar LUKS, staðlaða diskadulritun Linux. Lykilorðið fyrir diskinn verndar skrárnar þínar ef tölvan týnist eða henni er stolið. Eldri uppsetningar kunna að hafa verið settar upp án dulritunar.
- **Kveikt er á eldveggnum.** Öll umferð inn er lokuð nema það litla sem heimanet þarf. Sjá [eldvegginn](#the-firewall).
- **Öryggisleiðréttingar berast fljótt.** Arch, dreifingin sem Omarchy er byggt á, er rúllandi dreifing, svo leiðrétting við hvaða veikleika sem er er tiltæk um leið og hún hefur verið pökkuð. Keyrðu `omarchy update` og þá ertu með hana.
- **Hugbúnaðurinn þinn kemur frá stuttum lista yfir uppruna.** Sjá [hvaðan hugbúnaðurinn þinn kemur](#where-your-software-comes-from).

Restin af þessum kafla fjallar um það sem þú getur breytt: lykilorðin þín, hvenær vélin biður um þau, hvernig á að afhenda vél áfram og Secure Boot. Upplýsingar um innskráningu með fingrafari og FIDO2 er að finna í [vélbúnaðarauðkenningu](38-hardware-authentication.md).

## Að breyta lykilorðunum þínum

Dulrituð uppsetning hefur tvö lykilorð: annað aflæsir drifinu við ræsingu, hitt er fyrir innskráningu og `sudo`. Uppsetningin gerir þau eins, og _Update > Password_ í Omarchy-valmyndinni (`Super + Space`) breytir báðum saman, svo þau haldast eins. Það biður um núverandi lykilorð drifsins, síðan það nýja, breytir lykilorði drifsins og setur síðan innskráningarlykilorðið þitt þannig að það stemmi.

- Á vél án diskadulritunar breytir það aðeins innskráningarlykilorðinu þínu.
- Ef breyting rofnar skaltu keyra _Update > Password_ aftur. Það biður um lykilorðið sem aflæsir drifinu núna, lýkur breytingunni og setur innskráningarlykilorðið þitt á það.
- Til að breyta lykilorði annars dulritaðs drifs skaltu keyra `omarchy drive password` í skel.

## Lykilorðalaust sudo

Stundum viltu að `sudo` hætti að spyrja, oftast þegar gervigreindarumboðsmaður er að vinna langt verk í kerfinu fyrir þig. _Setup > Security > Passwordless Sudo_ kveikir á því og það helst kveikt, líka við endurræsingar, þar til þú slekkur á því. Rautt viðvörunartákn situr við hliðina á hinum vísunum í efstu stikunni allan tímann. Smelltu á það, eða keyrðu skipunina aftur, til að slökkva á lykilorðalausu sudo. Frá skel er það `omarchy security passwordless sudo`.

Ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir aftur: villa þýðir ekki að slökkt sé á lykilorðalausu sudo.

Vertu raunsær varðandi þetta: á meðan þetta er kveikt getur allt sem keyrir sem notandinn þinn gert hvað sem er sem root án þess að vera spurt. Það er allur tilgangurinn og það er líka öll áhættan.

## Lykilorðalaus innskráning

Sumar vélar verða að ræsa án þess að neinn sé til staðar til að slá inn lykilorð disksins: fjarvél, heimaþjónn eða vél sem þú hefur afhent umboðsmanni. _Setup > Security > Passwordless Login_ setur lykil sem aflæsir diskinum í ræsimyndina, svo vélin ræsir beint á skjáborðið. Það hættir líka að biðja um lykilorðið þitt þegar vélin vaknar úr svefni. Það helst kveikt, með rautt viðvörunartákn í efstu stikunni, þar til þú smellir á það tákn eða keyrir þetta aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er kveikt verndar dulritunin vélina ekki lengur gegn einhverjum sem tekur hana: lykillinn fylgir henni. Kveiktu aðeins á þessu eins lengi og þú þarft á því að halda. (Upplýsingar um uppsetningar slíkra véla án handa er að finna í [uppsetningum án eftirlits](06-unattended-installs.md).)

## SSH-lyklar

Sérhver tölva með TPM, öryggiskubbinn sem hefur verið innbyggður í flestar fartölvur síðan 2016, getur haft sinn eigin SSH-lykil sem er bundinn við þann kubb. Aldrei er neitt leynilegt afritað á milli tölvanna þinna og það að týna fartölvu þýðir að fjarlægja einn lykil. Keyrðu `omarchy security ssh key` til að sjá opinbera lykil þessarar tölvu. Í fyrsta skipti býr það til einn.

Lykillinn virkar án aðgangsorðs eða fyrirspurnar og skráin hans er gagnslaus á öllum öðrum vélum, svo ekki er hægt að afrita hann af vélinni og nota hann annars staðar. Forrit sem keyrir sem þú á þessari tölvu getur samt notað hann á meðan það keyrir. TPM-lyklar eru ECDSA, ekki Ed25519, sem bæði GitHub og OpenSSH samþykkja.

Tölva án TPM, eins og Apple Silicon Mac, fær engan lykil frá Omarchy. Komdu með þinn eigin, með aðgangsorði.

Til að nota lykilinn á milli tölvanna þinna skaltu skrá þig inn með `gh auth login` til að sýna Publish og Revoke í SSH-valmyndinni.

1. Veldu _Setup > Security > SSH > Publish SSH Key to GitHub_ á hverri tölvu, eða keyrðu `omarchy security ssh publish`. Það býr til lykilinn ef enginn er til enn, afritar hann og opnar síðu GitHub til að bæta honum við. Gefðu honum titil með nafni tölvunnar svo þú getir greint þá að. Það er líka það sem gerir þér kleift að nota `git push` yfir SSH.
2. Veldu _Setup > Security > SSH > Allow SSH Logins_ á tölvu sem þú vilt skrá þig inn á og veldu að sækja lykla þína frá GitHub.
3. Þegar þú bætir við eða hættir að nota tölvu skaltu velja _Setup > Security > SSH > Sync SSH Keys from GitHub_ (eða keyra `omarchy security ssh sync`) á þeim sem þú skráir þig inn á. Það bætir við lyklunum sem gefnir hafa verið út síðan þá og fjarlægir þá sem þú hefur eytt af GitHub. Lyklar sem þú bættir við handvirkt eru látnir í friði. Hver reikningur er festur við reikningsauðkenni sitt á GitHub, svo ef einhver annar tekur nokkurn tíma yfir notendanafnið þitt neitar samstillingin fremur en að hleypa lyklum viðkomandi inn. Eftir að þú hefur endurnefnt eigin reikning skaltu samstilla nýja nafnið.

Til að hætta að nota tölvu eða loka á tölvu sem þú hefur týnt skaltu velja _Setup > Security > SSH > Revoke SSH Key on GitHub_ (eða keyra `omarchy security ssh revoke`). Það opnar síðu GitHub með lyklunum þínum og sýnir fingrafar þessarar tölvu svo þú getir eytt rétta lyklinum og samstillt síðan eins og í skrefi 3. Ef þú eyðir síðasta lyklinum á GitHub-reikningnum þínum neitar samstillingin fremur en að læsa þig úti, svo fjarlægðu `github:` línuna hans úr `~/.ssh/authorized_keys` handvirkt.

Ef sérhver lykill á samstilltum reikningi hefur þegar staðbundnar SSH-takmarkanir skráir samstillingin reikningsauðkenni hans á GitHub í `# omarchy-ssh-sync` athugasemd í `~/.ssh/authorized_keys`. Fjarlægðu þá athugasemd til að hætta samstillingu en halda takmörkuðu lyklunum þínum.

GitHub fjarlægir lykla sem ekki hafa verið notaðir hjá því í ár. Tölva sem aðeins skráir sig nokkurn tíma inn á aðrar tölvur þínar fellur út á þennan hátt og næsta samstilling fjarlægir aðgang hennar.

## SSH-umboðsmaður

Á tölvu með TPM keyrir Omarchy SSH-umboðsmann beint úr kassanum: TPM-umboðsmanninn, sem geymir lykil þessarar tölvu. Aðrir lyklar sem þú bætir við með `ssh-add` fara áfram til eigin umboðsmanns OpenSSH á bak við hann, svo einn umboðsmaður þjónar báðum og þú slærð inn aðgangsorð lykils einu sinni á hverja innskráningu.

Ef þú settir upp eldri gcr-umboðsmanninn áður lét Omarchy hann í friði. Veldu _Setup > Security > SSH > Switch SSH to TPM_ til að færa þig yfir, skráðu þig síðan út og inn aftur. Það býr til lykil þessarar tölvu, og ef `~/.ssh/config` sendir ssh til gcr beinir það þeirri línu að TPM-umboðsmanninum og geymir gömlu skrána sem `~/.ssh/config.bak`. Keyrðu `ssh-add path/to/private-key` eftir hverja innskráningu til að aflæsa lykli sem gcr aflæsti áður úr lyklakippunni þinni.

Ef þú notar 1Password fyrir SSH sendir `IdentityAgent` línan þess í `~/.ssh/config` ssh fram hjá lykli þessarar tölvu og `omarchy security ssh key` segir þér það. Fjarlægðu þá línu til að nota TPM-lykilinn, eða haltu báðum: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` sýnir hvernig á að leyfa TPM-umboðsmanninum að ná líka í lykla 1Password.

## Eldveggurinn

Kveikt er á eldveggnum sjálfgefið og hann lokar á alla umferð inn, með nokkrum undantekningum:

| Leyft inn | Ástæða |
| --- | --- |
| Gátt 53317 | Skráadeiling með [LocalSend](https://localsend.org/) |
| Multicast DNS (gátt 5353) | Gerir prenturum og öðrum tækjum á netinu þínu kleift að finna hvert annað. Það tilkynnir líka nafn tölvunnar þinnar þar. |
| Ping, DHCP og UPnP-leit | Staðlaðar heimildir UFW, þar á meðal að fá vistfang frá beininum þínum |
| DNS-fyrirspurnir frá Docker-gámum | Samþykktar aðeins á vistfangi Docker-brúarinnar (172.17.0.1), eigin nafnamiðlara tölvunnar, frá einkavistfangabilunum sem Docker gefur gámum sínum |

Tvö atriði til viðbótar eru lokuð sem þú gætir búist við að væru opin:

- **Slökkt er á SSH** þar til þú kveikir á því með _Setup > Security > SSH > Allow SSH Logins_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði og opnar aðeins þá gátt 22 (með hraðatakmörkun gegn þvingunartilraunum). _Stop SSH Logins_ í sömu valmynd slekkur á því aftur.
- **Docker getur ekki opnað gáttir út í heiminn fyrir slysni.** Omarchy notar uppsetningu [ufw-docker](https://github.com/chaifeng/ufw-docker) til að koma í veg fyrir að gámar þínir verði afhjúpaðir.

## Hvaðan hugbúnaðurinn þinn kemur

Sjálfgefið treystir Omarchy aðeins á pakka frá eigin core/extra/multilib hugbúnaðarsöfnum Arch (söfnum Arch Linux ARM á ARM-vélum) og eigin Omarchy Package Repository. Þú getur sett upp hugbúnað frá AUR, en grunnuppsetningin gerir það ekki. Aðeins nokkrar valfrjálsar uppsetningar, eins og vafrar frá þriðju aðilum, sækja frá AUR.

Dreifingarinnviðir Omarchy (ISO-skrárnar, Omarchy-pakkarnir, Arch-spegillinn) eru vistaðir á CDN Cloudflare, á bak við DDoS-vörn þess, sem heldur þeim tiltækum. Allt er undirritað, sjá [undirritunarlykla](#signing-keys).

## Að afhenda vél sem þú hefur þegar notað

Ef þú ætlar að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy-valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn lykilorð diskadulritunarinnar ef beðið er um það og endurræstu.

Það þurrkar út sérhvern notandareikning og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu og hreinsar auðkenni vélarinnar: nettengingar, hýsillykla og allt. Það sem ræsir aftur er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýjan eiganda sinn að slá inn eigið nafn og lykilorð, sem aflæsir líka drifinu ef það er dulritað.

Þrennt sem þarf að vita fyrst:

- Það virkar með því að endurheimta grunn [skyndimynd](48-system-snapshots.md) sem uppsetningarforritið tekur, svo það er aðeins tiltækt á vélum sem settar voru upp af Omarchy ISO.
- Endurstilling í verksmiðjustillingar er ekki örugg þurrkun. Á ódulrituðu drifi eyðir hún skrám þínum og á dulrituðu drifi breytir hún lykilorðinu án þess að endurdulrita það sem þar var. Ef gögnin voru viðkvæm skaltu nota örugga þurrkunaraðferð framleiðanda drifsins áður en þú setur upp aftur og afhendir vélina.
- Ef þú kveiktir á Secure Boot skaltu [slökkva á því](#turn-off-secure-boot) fyrir endurstillinguna. Vél sem var færð yfir í systemd-boot fyrir Secure Boot fer aftur í upprunalega ræsiforritið sitt, svo næsti eigandi hennar setur Secure Boot upp frá byrjun.

## Undirritunarlyklar

Sérhver Omarchy ISO-skrá og pakki er undirritaður, svo þú getur athugað að það sem þú sóttir sé það sem Omarchy gaf út. Opinberi lykillinn fyrir allar undirritanir ISO-skráa og pakka í Omarchy-safninu er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann líka og hann er leiðin sem allar framtíðarbreytingar á lyklum berast til vélarinnar þinnar með.

Þú getur fundið undirritun fyrir hvaða ISO-útgáfu sem er með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, eða `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-skrár kínversku útgáfunnar byrja á `omarchy-cn` í staðinn, eins og `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot lætur tölvuna athuga að ræsiforritið (litla forritið sem ræsir Omarchy) og kjarninn séu undirrituð áður en hún ræsir þau, svo ekkert sem átt hefur verið við getur hlaðist við ræsingu. Þú þarft þess ekki til daglegrar notkunar, en sumir leikir gera það, eins og [Fortnite](23-gaming.md#fortnite).

Það virkar á flestum Intel- og AMD-einkatölvum og á UEFI ARM64-vélum með TPM 2.0, ARM SMMU og undirritaða ARM64-kjarnann (`linux-omarchy-efi-signed`, eins og studdar Snapdragon-fartölvur). Það er ekki tiltækt á Mac-tölvum, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 eða ARM-vélum án TPM 2.0 eða lyklastjórnunar fyrir UEFI Secure Boot. ZBook þarf lausn fyrir svefn sem stangast á við Secure Boot.

Auðveldasta leiðin til að setja þetta upp er _Setup > Security > Secure Boot_ í Omarchy-valmyndinni (`Super + Space`), sem leiðir þig í gegnum uppsetninguna og opnast aftur eftir hverja endurræsingu. Ef sá valmyndarliður er ekki þar er Secure Boot ekki tiltækt á þessari uppsetningu. Skrefin hér að neðan eru það sama gert handvirkt. Á MSI-borðum skaltu líka athuga forstillingu vélbúnaðarins í skrefi 4 í [Kveikja á Secure Boot](#turn-on-secure-boot).

Nokkur skref gerast í UEFI-stillingunum þínum, uppsetningarskjá vélbúnaðarins sem áður var kallaður BIOS. `systemctl reboot --firmware-setup` endurræsir beint inn í hann.

### Áður en þú byrjar

Vit að þú gefur eftir:

- Dvala virkar ekki á meðan kveikt er á Secure Boot.
- Ekki er hægt að endurheimta sumar eldri skyndimyndir.

Athugaðu síðan hvert af þessu:

- **Windows með BitLocker?** [Settu BitLocker í bið](#windows-and-bitlocker) áður en þú breytir einhverju í UEFI-stillingunum þínum.
- **Allt uppfært?** Keyrðu `omarchy update` og endurræstu ef það biður þig um það.
- **Kveikt á TPM 2.0 og IOMMU?** Kveiktu í UEFI-stillingunum á **TPM 2.0**, öryggiskubbnunum í tölvunni þinni (oft kallaður Intel PTT eða AMD fTPM), og **IOMMU**, sem girðir af það sem tæki geta náð til í minni (Intel VT-d eða AMD-Vi).
- **Geturðu hreinsað Secure Boot-lyklana?** UEFI-stillingarnar þínar verða að leyfa þér það. Sumar fartölvur, eins og margar Razer Blades, gera það ekki og geta ekki notað Secure Boot enn.
- **Enn á Limine með MBR-disk?** Áður en Omarchy getur skipt yfir í systemd-boot fyrir Secure Boot verður diskurinn sem geymir kerfissneið EFI að nota GPT. Skiptingin stöðvast áður en hún gerir breytingar ef hún finnur MBR (`dos`).
- **Hvaða ræsiforrit?** Keyrðu `omarchy boot backend`. Ef það segir `limine` verður þú að nota valmyndina fremur en skrefin hér að neðan, því hún færir tölvuna þína fyrst yfir í systemd-boot, ræsiforritið sem Secure Boot þarf. Það tekur tvær endurræsingar og er ekki hægt að afturkalla. Færslan eyðir eldri skyndimyndum þínum og Windows kann að detta út af rævivalmyndinni, svo gakktu úr skugga um að eigin rævivalmynd tölvunnar geti ræst Windows áður en þú byrjar.

### Kveikja á Secure Boot

1. Athugaðu hvort tölvan þín sé tilbúin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ef það prentar ekkert ertu tilbúinn. Ef það tilkynnir vandamál skaltu laga það (sjá [Úrræðaleit](#troubleshooting)) og keyra athugunina aftur.

2. Ef þú hefur þegar sett upp Omarchy Secure Boot og haldið lyklum þess, eða þú stjórnar lyklunum þínum með `sbctl`, skaltu sleppa í skref 3. Ef þú treystir á aðra sérsniðna Secure Boot-lykla skaltu stoppa hér og hafa samband við þann sem stjórnar þeim lyklum. Það að hreinsa þá getur komið í veg fyrir að annað stýrikerfi ræsist. Annars skaltu endurræsa inn í UEFI-stillingarnar með `systemctl reboot --firmware-setup`, hreinsa alla Secure Boot-lykla eins og sýnt er í töflunni hér að neðan og vista síðan og fara út.

3. Í Omarchy aftur skaltu skrá Secure Boot-lyklana:

   ```bash
   sudo omarchy boot secure enable
   ```

   Á Snapdragon X2 HP OmniBook Ultra 14 skaltu endurræsa beint inn í UEFI-stillingar með `systemctl reboot --firmware-setup` og stilla **Secure Boot** á **Enabled** áður en þú ræsir Omarchy. Við fyrstu ræsingu strax á eftir **Clear All Secure Boot Keys** getur HP-vélbúnaður þurrkað nýskráða lykla einu sinni (jafnvel þegar farið er beint inn í UEFI); ef UEFI sýnir enn **Platform Key: Not Enrolled** skaltu fara út án þess að vista, skrá þá einu sinni enn og virkja síðan **Secure Boot** í UEFI. Á öðrum gerðum skaltu endurræsa á venjulegan hátt.

4. Flestar tölvur kveikja sjálfar á Secure Boot eftir þetta. Ef þín gerir það ekki skaltu kveikja á því í UEFI-stillingunum. Á ASUS-borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**.

   Á MSI-borðum, ef UEFI-stillingarnar þínar hafa valkostinn **Secure Boot Preset**, skaltu ganga úr skugga um að hann sé stilltur á **Maximum Security**, jafnvel þótt Secure Boot hafi kveikt sjálfkrafa á sér. Gerðu þetta áður en þú heldur áfram með BitLocker ef þú settir það í bið. Forstillingin **Hardware/OS Compatibility** getur leyft ræsiíhluti sem standast ekki undirritunarathuganir.

5. Athugaðu að það virki. Sérhver lína ætti að segja `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ef þú settir BitLocker í bið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Að hreinsa Secure Boot-lykla

Veldu valkostinn sem hreinsar **alla** lykla. Ekki velja **Restore Factory Keys**, **Reset All Keys** eða **Reset BIOS Defaults**. Valmyndarheiti eru mismunandi eftir gerðum, svo leitaðu í handbók tölvunnar ef þú finnur það ekki.

| Vörumerki | Hvar á að finna það |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: virkjaðu **Custom Mode** og síðan **Delete All Keys**. Haltu Custom Mode á. Á gerðum með _Security_ valmynd InsydeH2O (eins og XPS 13 DX13260) skaltu stilla **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, virkja síðan undir _Expert Key Management_ **Custom Mode** og stilla **Delete all Keys** á **YES**; samþykktu hvaða staðfestingarkóða sem birtist við endurræsingu. Sjá [Úrræðaleit](#troubleshooting). Ef skjárinn helst svartur við ræsingu á eftir á borðtölvu með skjákort skaltu tengja skjáinn í móðurborðið í staðinn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Á sumum gerðum hreinsar **Reset to Setup Mode** þá ekki alla. |
| **ASUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom** og síðan _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom**, slökktu á **Provision Factory Default Keys** og síðan _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: stilltu **Secure Boot Mode** á **Custom** og síðan _Key Management > Reset to Setup Mode_. Svaraðu neitandi ef það býður upp á **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: stilltu **Secure Boot Mode** á **Custom** og síðan _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (eða _Boot Options_ á OmniBook): **Clear All Secure Boot Keys** og staðfestu síðan þegar þú endurræsir. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Haltu **Enforce Secure Boot** á. |

### Windows og BitLocker

BitLocker er diskadulritun Windows og það getur krafist endurheimtarlykils síns þegar ræsiuppsetningin breytist. Svo ef þú notar líka Windows með BitLocker skaltu setja það í bið á meðan þú setur upp Secure Boot. (Að setja í bið er nóg hér. Að setja Omarchy upp við hliðina á Windows er öðruvísi: til þess verður að [slökkva alveg á BitLocker](04-dual-boot-install.md#bitlocker).)

Fyrst skaltu vista 48 stafa endurheimtarlykilinn þinn einhvers staðar annars staðar en á þessari tölvu. Síðan, áður en þú breytir neinum UEFI-stillingum, skaltu opna skel sem stjórnandi í Windows og keyra:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Þegar þú ert tilbúinn að kveikja aftur á BitLocker skaltu ræsa Windows frá eigin rævivalmynd tölvunnar og keyra þetta í skel stjórnanda.

```powershell
manage-bde -protectors -enable C:
```

### Slökkva á Secure Boot

1. Ef þú notar Windows með BitLocker skaltu [setja það í bið](#windows-and-bitlocker) fyrst.
2. Endurræstu inn í UEFI-stillingarnar með `systemctl reboot --firmware-setup` og stilltu **Secure Boot** á **Disabled**.
3. Í Omarchy aftur skaltu keyra:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ef þú settir BitLocker í bið skaltu ræsa inn í Windows og [kveikja á því aftur](#windows-and-bitlocker).

### Úrræðaleit

| Vandamál | Lagfæring |
|---|---|
| Athugunin nefnir DKMS-einingar | DKMS-einingar eru reklar sem tölvan þín byggði sjálf og Secure Boot getur ekki hlaðið þeim. Fjarlægðu `-dkms` pakkann sem hún nefnir og möppuna hans sem eftir er í `/var/lib/dkms`, eða skiptu honum út fyrir undirritaða útgáfu Omarchy, eins og `linux-omarchy-nvidia-open` fyrir `nvidia-open-dkms`. Fyrir Xbox-stýringar skaltu keyra `omarchy install gaming xbox-controllers`. Undirritaðir reklar krefjast þess að `linux-omarchy` sé eini kjarninn þinn og að uppfærslum hans sé ekki haldið eftir. |
| TPM 2.0 vantar | Kveiktu á **TPM 2.0** (Intel PTT eða AMD fTPM) í UEFI-stillingunum þínum. Ef PCR-bankastilling er til staðar skaltu velja **SHA-256**. |
| IOMMU er ekki tiltækt | Kveiktu á **Intel VT-d** eða **AMD-Vi** í UEFI-stillingunum þínum. |
| `iommu.passthrough=0 missing or overridden` | Keyrðu `sudo omarchy boot rebuild` og endurræstu. |
| `immutable` lyklavilla við skráningu | Vélbúnaðurinn þinn kann að hafa hreinsað aðeins einn lykil. Ef þú ert að setja upp með nýjum lyklum skaltu nota valkostinn sem hreinsar **alla** Secure Boot-lykla. |
| Uppsetningin heldur áfram að biðja þig um að hreinsa lyklana, eða UEFI býður aðeins upp á **Audit Mode** | Á viðkomandi Dell-vélbúnaði skaltu hreinsa alla Secure Boot-lykla og velja **Audit Mode** í UEFI. Á XPS 13 DX13260 InsydeH2O-vélbúnaði (flipanum _Security_) skaltu stilla **Secure Boot** á **Enabled**, **Select Secure Mode** á **Audit Mode**, stilla síðan undir _Expert Key Management_ **Custom Mode** á **Enabled** og **Delete all Keys** á **YES** og samþykkja staðfestingarkóðann sem birtist við endurræsingu. Framfylgd Secure Boot helst slökkt á meðan vélbúnaðurinn er í Audit Mode. Ræstu Omarchy og opnaðu _Setup > Security > Secure Boot_. Veldu **Re-enroll Secure Boot keys** ef það er í boði, staðfestu síðan **Enable Secure Boot now?** og fylgdu leiðbeiningum hjálparinnar um endurræsingu. |
| `SecureBoot=0` eftir endurræsingu | Kveiktu á **Secure Boot** í UEFI-stillingunum þínum. Á ASUS-borðum skaltu líka stilla **OS Type** á **Windows UEFI Mode**. |
| `extra signature` villa | Annað tól, eins og `sbctl sign`, undirritaði ræsiskrár Omarchy aftur. Keyrðu `sudo omarchy boot secure status` og notaðu `sudo sbctl remove-file <path>` fyrir hverja slóð sem tilgreind er á línunni `sbctl tracking`. Ef villan nefnir kjarnann skaltu setja hann upp aftur með `sudo pacman -S linux-omarchy`. Ef hún nefnir hleðslutólið skaltu keyra `sudo pacman -S systemd-boot-omarchy-signed`. Keyrðu síðan `sudo omarchy boot rebuild`. Ekki nota `sbctl sign` á skrár Omarchy. |
| Endurstilling í verksmiðjustillingar eða endurheimt skyndimyndar neitar að keyra | [Slökktu á Secure Boot](#turn-off-secure-boot) fyrst. |
