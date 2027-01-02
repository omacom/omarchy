# Stuðningur við Mac

Omarchy keyrir á báðum gerðum Mac, en uppsetningarnar tvær eiga lítið sameiginlegt:

- **[Apple Silicon Mac-tölvur](#omarchy-for-apple-silicon)** (M1, M2, M3 og MacBook Neo) eru settar upp úr macOS og Omarchy býr við hlið macOS.
- **[Intel Mac-tölvur](#intel-macs)** eru settar upp af USB-lykli eins og PC-tölva og Omarchy kemur í stað macOS.

Fékkstu tilkynningu um Omarchy Mac? Farðu á [Kemur þú frá Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy fyrir Apple Silicon

Omarchy fyrir Apple Silicon er opinber lausn frá Omacom. Það er sett upp við hlið macOS og þú velur á milli þeirra tveggja þegar Mac-tölvan ræsir.

Það keyrir á þessum Mac-tölvum:

| Mac | Kubbar |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 og nýrri Mac-tölvur eru ekki studdar ennþá. Stuðningur við M4 er í prófun á edge-rásinni og kemur næst. Uppsetningarforritið athugar Mac-tölvuna þína áður en það breytir nokkru.

Á hvaða Apple Silicon Mac-tölvu sem er, þar með talið M4 og nýrri, geturðu keyrt Omarchy í sýndarvél með [Try Omarchy](https://github.com/omacom/try-omarchy).

### Það sem þú þarft

- macOS 15 Sequoia eða nýrra og stjórnandareikning
- Laust pláss á diski fyrir Omarchy. Uppsetningarforritið stingur upp á stærð og leyfir þér að breyta henni.
- Öryggisafrit af Mac-tölvunni, rafmagn og nettenging. Uppsetningin sækir nokkur gígabæt.

### Uppsetning

Þú setur upp úr macOS. macOS verður áfram á diskinum og enginn USB-lykill þarf.

1. Náðu í Omarchy Installer. Annaðhvort settu það upp með [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Eða sæktu það af [omarchy.org](https://omarchy.org/#install) og opnaðu það.

2. Keyrðu uppsetningarforritið. Það athugar Mac-tölvuna, sýnir þér áætlunina og býr til pláss fyrir Omarchy með því að minnka macOS-sneiðina.
3. Þegar fyrsta stiginu er lokið skaltu klára uppsetninguna í macOS Recovery, eins og uppsetningarforritið leiðir þig í gegnum: slökktu á tölvunni, haltu aflrofanum inni þar til "Loading startup options" birtist, veldu Omarchy og fylgdu skrefunum.
4. Í fyrstu ræsingu skaltu velja lykilorðið sem dulkóðar disk Omarchy. Enginn endurheimtarlykill er til: ef þú gleymir lykilorðinu er ekki hægt að endurheimta Omarchy-skrárnar þínar.

### Að skipta á milli Omarchy og macOS

Slökktu á tölvunni, haltu síðan aflrofanum inni þar til ræsingarvalkostirnir birtast og veldu annan hvorn.

### Gott að vita

- Á M1 og M2 MacBook-tölvum vekurðu tölvuna úr svefni með því að opna lokið eða ýta á aflrofann.
- Nýjar uppsetningar byrja á edge-[rásinni](47-updates.md#four-channels). Til er stöðug rás eins og á hverri annarri Omarchy-vél: skiptu undir _Update > Channel_ í Omarchy-valmyndinni.
- Dvali og Secure Boot eru ekki í boði á Apple Silicon Mac-tölvum.
- Spurningar eða vandamál: spurðu á [Discord](https://discord.gg/tXFUdasqhY).

[README uppsetningarforritsins](https://github.com/omacom/omarchy-mac-installer#readme) fjallar um útgáfurásir, uppfærslu uppsetningarforritsins og að fjarlægja Omarchy.

## Intel Mac-tölvur

Í einfaldri prófun jukust afköst 2019 MacBook Pro um 36% eingöngu við að setja upp Omarchy.

![Sama prófunarsvítan lauk á 396 sekúndum á macOS og 253 sekúndum á Omarchy](images/macbook-omarchy.webp)

Á Intel Mac verður Omarchy að vera **eina** stýrikerfið sem er uppsett. Við uppsetninguna er drifið þurrkað út og macOS verður ekki lengur ræsanlegt. Þú getur samt endurheimt macOS síðar í gegnum Internet Recovery ef þú vilt.

### Uppsetning á Intel Mac

Lestu [Uppsetning Omarchy](02-getting-started.md) fyrst og hafðu USB-lykilinn með x86 ISO tilbúinn. Síðan eru tveir Mac-sértækir hlutar: að leyfa Mac-tölvunni að ræsa af USB og að ræsa af lyklinum.

#### 1. Slökktu á Secure Boot

Secure Boot frá Apple verður að vera slökkt til að ræsa bæði USB-lykilinn og Omarchy sjálft:

1. Slökktu á Mac-tölvunni.
2. Kveiktu á henni og ýttu _strax_ á og haltu inni `Cmd + R` þar til þú sérð hleðsluskjáinn birtast.
3. Veldu notandann þinn og sláðu inn lykilorðið ef beðið er um það.
4. Á endurheimtarskjánum skaltu velja _Utilities > Startup Security Utility_ úr valmyndastikunni.
5. Sláðu inn lykilorðið þegar beðið er um að auðkenna þig.
6. Veldu **No Security** úr valkostunum fyrir Secure Boot.
7. Veldu **Allow booting from external or removable media** úr valkostunum fyrir External Boot.

#### 2. Byrjaðu uppsetninguna

1. Settu USB-lykilinn í.
2. Endurræstu Mac-tölvuna og ýttu _strax_ á og haltu inni `Option` þar til þú sérð skjá með ræsingartækjum.
3. Veldu appelsínugula EFI Boot tækið.
4. Haltu áfram með [uppsetninguna eins og venjulega](02-getting-started.md).

Uppsetningarforritið greinir Mac-vélbúnað og beitir nauðsynlegum lagfæringum sjálfkrafa:

- Reklar og fastbúnaður fyrir Broadcom Wi-Fi.
- Rekill fyrir FaceTime HD myndavélina á vélum með Broadcom 1570. Fastbúnaður hennar er sóttur frá Apple þegar Mac-tölvan er komin á netið, þar sem uppsetningarforritið virkar án nettengingar.
- SPI lyklaborðsrekillinn á þeim MacBook gerðum sem þurfa hann og NVMe svefnlagfæring fyrir sömu gerðir.

### Hvaða Intel Mac-tölvur virka og hversu vel

Hvað virkar fer að mestu eftir því hvaða öryggiskubb Apple Mac-tölvan hefur.

| Mac | Gerð | Kubbur | Hvað má búast við |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | None | Sjálfvirk uppsetning |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar og hljóð virka ekki |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar og hljóð virka ekki |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar og hljóð virka ekki |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | None | Sjá [hér fyrir neðan](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Sjálfvirk uppsetning |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Sjálfvirk uppsetning |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Sjálfvirk uppsetning |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Sjálfvirk uppsetning |
| Mac mini (2018) | A1998 | T2 | Sjálfvirk uppsetning |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Sjálfvirk uppsetning |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Sjálfvirk uppsetning |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Sjálfvirk uppsetning |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Sjálfvirk uppsetning |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Sjálfvirk uppsetning |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Sjálfvirk uppsetning |

T1 kubburinn var aðeins notaður í fyrstu kynslóð MacBook Pro gerðanna með Touch Bar, frá síðla árs 2016. T2 kubburinn fylgdi á eftir árið 2017 og var notaður þar til skipt var yfir í Apple Silicon árið 2020.

Á T2 gerðum setur uppsetningarforritið sjálfkrafa upp lagfærða `linux-t2` kjarnann, T2 hljóðstillingu, Broadcom Wi-Fi/Bluetooth fastbúnað frá Apple og viftustýringu í gegnum `t2fanrd`. Touch Bar keyrir á innbyggðum Boot Camp-stíl stuðningi kjarnans.

Samfélagið vinnur stöðugt að því að laga það sem eftir stendur, svo ef eitthvað þeirra er vandamál fyrir þig skaltu koma á #omarchy-on-other á [Discord](https://discord.gg/tXFUdasqhY) og sjá hvort til sé uppfærð lagfæring.

#### iMac Retina 5K (2017)

27 tommu iMac frá 2017 hefur engan T2 kubb, svo uppsetningarforritið setur hann upp eins og hinar Intel Mac-tölvurnar. Hann hefur þessi þekktu vandamál:

- Skjárinn keyrir ekki á innbyggðu upplausninni 5120×2880: skjárinn er tvær flísar og staðalrekillinn kveikir aðeins á annarri.
- Hljóð virkar ekki.
- Birtustýringin hefur engin áhrif.
- Svefn hengir vélina og aðeins það að slökkva og kveikja aftur bjargar henni.

Lagfæringarforrit frá samfélaginu fyrir þessa gerð lagar skjá, hljóð og birtu: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD myndavélin

Tvennt þarf að vita um innbyggðu myndavélina á Intel Mac-tölvum:

**Hún virkar aðeins þegar Mac-tölvan hefur verið á netinu.** Fastbúnaður myndavélarinnar er sóttur frá Apple. Niðurhalið byrjar við ræsingu og er endurtekið á 15 mínútna fresti á meðan netið er vandamálið; ef skrá Apple hefur breyst hættir það og bíður eftir Omarchy uppfærslu. Ef myndavélin birtist ekki:

| Skipun | Hvað hún gerir |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Segir hvers vegna niðurhalið mistókst |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Reynir niðurhalið aftur |

Ef niðurhalinu er lokið en myndavélin er samt ekki þar skaltu endurræsa til að hlaða reklinum.

**Lokaðu myndavélaforritum áður en þú ferð í dvala.** Myndavélarekillinn hengir vélina ef hann er hlaðinn þegar Mac-tölvan fer í dvala, svo Omarchy afhleður hann fyrst og ekki er hægt að afhlaða hann á meðan forrit hefur myndavélina opna. Í því tilviki er dvalanum aflýst með tilkynningu sem nefnir forritið: lokaðu því og farðu aftur í dvala. Það á líka við um að fara sjálfkrafa í dvala þegar hleðsla rafhlöðunnar er hættulega lítil og um svefn-og-síðan-dvala, sem er hafnað áður en vélin fer í svefn. Venjulegum svefni er hafnað af reklinum sjálfum á meðan myndavélin er opin, án tilkynningar.

## Kemur þú frá Omarchy Mac

Omarchy Mac, fyrra Omarchy fyrir Apple Silicon Mac-tölvur, er nú hluti af Omarchy fyrir Apple Silicon og sérhver Mac-tölva sem keyrði það er studd. Núverandi uppsetning þín keyrir áfram og kerfispakkarnir hennar uppfærast áfram, en hún fær engar fleiri Omarchy uppfærslur.

Enginn frestur er og engin uppfærsla á staðnum: þú tekur öryggisafrit, fjarlægir gömlu uppsetninguna, setur upp upp á nýtt og endurheimtir. Skref 2 til 5 gerast í macOS, svo opnaðu þessa síðu í símanum þínum áður en þú endurræsir.

1. **Taktu öryggisafrit úr Omarchy, af Mac-tölvunni.** Að fjarlægja gömlu uppsetninguna þurrkar hana út og macOS getur ekki lesið Omarchy diskinn. Afritaðu heimamöppuna á ytra drif eða aðra tölvu, þar með talið SSH og GPG lykla, vafrasnið og vinnu sem ekki hefur verið ýtt út. Vistaðu pakkalistann með `pacman -Qqe > ~/packages.txt`. Taktu líka öryggisafrit af macOS, þar sem bæði að fjarlægja og setja upp breyta stærð disksins þess.
2. **Ræstu Mac-tölvuna í macOS.** Slökktu á henni, haltu aflrofanum inni þar til ræsingarvalkostirnir birtast og veldu macOS.
3. **Settu upp Omarchy Installer** eins og sýnt er í [Uppsetning](#installing).
4. **Fjarlægðu gömlu uppsetninguna.** Opnaðu Omarchy Installer og veldu _Installation > Remove Omarchy_. Það sýnir hvað það mun eyða og skilar plássinu til macOS. Ef það þekkir ekki uppsetninguna þína hættir það án þess að breyta diskinum. Biddu um hjálp á [Discord](https://discord.gg/tXFUdasqhY) frekar en að eyða disksneiðum handvirkt, sem getur þurrkað út macOS.
5. **Settu upp Omarchy fyrir Apple Silicon** með uppsetningarforritinu.
6. **Endurheimtu skrárnar þínar.** Færðu stillingarnar þínar til baka í einum bita í einu frekar en að afrita alla `~/.config` yfir nýju sjálfgefnar stillingarnar, þar sem gamlar stillingar geta yfirskrifað þær.
