# Stuðningur við Mac

## Omarchy fyrir Apple Silicon

Omarchy fyrir Apple Silicon er opinber lausn frá Omacom, fyrst gefin út með Omarchy 4.5. Hún setur upp við hliðina á macOS og þú velur á milli þeirra tveggja þegar Mac-tölvan þín ræsist.

Fékkstu tilkynningu um Omarchy Mac? Farðu á [Að koma frá Omarchy Mac](#coming-from-omarchy-mac).

Hún keyrir á þessum Mac-tölvum:

| Mac | Flögur |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 og nýrri Mac-tölvur eru ekki studdar ennþá. Stuðningur við M4 er í prófunum á edge-rásinni og kemur næst. Uppsetningarforritið athugar Mac-tölvuna þína áður en það breytir nokkru.

Á hvaða Apple Silicon Mac-tölvu sem er, þar á meðal M4 og nýrri, geturðu keyrt Omarchy í sýndarvél með [Try Omarchy](https://github.com/omacom/try-omarchy).

### Það sem þú þarft

- macOS 15 Sequoia eða nýrra og stjórnandareikningur
- Laust diskapláss fyrir Omarchy. Uppsetningarforritið leggur til stærð og leyfir þér að breyta henni.
- Öryggisafrit af Mac-tölvunni þinni, rafmagn og nettenging. Uppsetningin sækir nokkur gígabæti.

### Uppsetning

Þú setur upp frá macOS. Settu upp Omarchy Installer með [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Eða sæktu Omarchy Installer frá [omarchy.org](https://omarchy.org/#install) og opnaðu það.

Uppsetningarforritið athugar Mac-tölvuna þína, sýnir þér áætlunina og býr til pláss fyrir Omarchy með því að minnka macOS-skiptinguna. macOS verður áfram á disknum og enginn USB-lykill er nauðsynlegur. Þegar fyrsta stiginu er lokið leiðir það þig í gegnum að klára uppsetninguna í macOS Recovery: slökktu á tölvunni, haltu aflrofanum inni þar til "Loading startup options" birtist, veldu Omarchy og fylgdu skrefunum.

Við fyrstu ræsingu biður Omarchy um lykilorð sem dulritar diskinn hennar. Enginn endurheimtarlykill er til: ef þú gleymir lykilorðinu er ekki hægt að endurheimta Omarchy-skrárnar þínar.

Til að skipta á milli Omarchy og macOS síðar skaltu slökkva á tölvunni, halda síðan aflrofanum inni þar til ræsimöguleikarnir birtast og velja annan hvorn.

### Að koma frá Omarchy Mac

Omarchy Mac er nú hluti af Omarchy fyrir Apple Silicon og sérhver Mac-tölva sem keyrði hana er studd. Núverandi uppsetning þín heldur áfram að keyra og kerfispakkarnir hennar uppfærast áfram, en hún fær engar frekari Omarchy-uppfærslur. Enginn tímafrestur er til staðar og engin uppfærsla á staðnum: þú tekur öryggisafrit, fjarlægir gömlu uppsetninguna, setur upp upp á nýtt og endurheimtir. Skref 2 til 5 gerast í macOS, svo opnaðu þessa síðu í símanum þínum áður en þú endurræsir.

1. **Taktu öryggisafrit frá Omarchy, af Mac-tölvunni.** Að fjarlægja gömlu uppsetninguna eyðir henni og macOS getur ekki lesið Omarchy-diskinn. Afritaðu heimamöppuna þína á ytra drif eða aðra tölvu, þar á meðal SSH- og GPG-lykla, vafraprófíla og vinnu sem ekki hefur verið ýtt upp. Vistaðu pakkalistann þinn með `pacman -Qqe > ~/packages.txt`. Taktu líka öryggisafrit af macOS, þar sem bæði fjarlæging og uppsetning breyta stærð disksins þess.
2. **Ræstu Mac-tölvuna þína í macOS.** Slökktu á henni, haltu aflrofanum inni þar til ræsimöguleikarnir birtast og veldu macOS.
3. **Settu upp Omarchy Installer** eins og sýnt er í [Uppsetning](#installing).
4. **Fjarlægðu gömlu uppsetninguna.** Opnaðu Omarchy Installer og veldu Installation > Remove Omarchy. Það sýnir hvað það mun eyða og skilar plássinu til macOS. Ef það þekkir ekki uppsetninguna þína stoppar það án þess að breyta disknum. Biddu um hjálp á [Discord](https://discord.gg/tXFUdasqhY) frekar en að eyða skiptingum handvirkt, sem getur eytt macOS.
5. **Settu upp Omarchy fyrir Apple Silicon** með uppsetningarforritinu.
6. **Endurheimtu skrárnar þínar.** Færðu stillingarnar þínar til baka smátt og smátt frekar en að afrita allt `~/.config` yfir nýju sjálfgefin gildin, þar sem gamlar stillingar geta skrifað yfir þau.

### Gott að vita

- Á M1 og M2 MacBook-tölvum skaltu vekja úr svefni með því að opna lokið eða ýta á aflrofann.
- Omarchy fyrir Apple Silicon er með stöðuga rás eins og sérhver önnur Omarchy-vél. Skiptu undir _Update > Channel_ í Omarchy-valmyndinni.
- Spurningar eða vandamál: spurðu á [Discord](https://discord.gg/tXFUdasqhY) okkar.

[README uppsetningarforritsins](https://github.com/omacom/omarchy-mac-installer#readme) fjallar um útgáfurásir, uppfærslu uppsetningarforritsins og að fjarlægja Omarchy.

## Intel Mac-tölvur

Í einfaldri prófun náðum við 36% afkastabót á 2019 MacBook Pro bara með því að setja upp Omarchy.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Að setja upp Omarchy á Mac

Omarchy styður aðeins að vera **eina** stýrikerfið uppsett í augnablikinu. Við uppsetninguna verður drifið þurrkað út og macOS verður ekki lengur ræsanlegt.

Þú getur samt endurheimt það síðar í gegnum Internet Recovery ef þú vilt.

Til einföldunar fyrir þennan hluta gerum við ráð fyrir að þú hafir þegar skoðað [Að byrja](02-getting-started.md) og hafir USB-lykilinn þinn tilbúinn. Ef þú hefur ekki gert það skaltu gera það núna.

#### Slökkva á Secure Boot

Nauðsynlegt er að slökkva á Secure Boot frá Apple til að ræsa ræsanlega USB-lykilinn, sem og stýrikerfið. Til að slökkva á því skaltu gera eftirfarandi:

1. Slökktu á Mac-tölvunni þinni
2. Kveiktu á henni og ýttu _strax_ á Command-R og haltu inni þar til þú sérð hleðsluskjáinn birtast
3. Veldu notandann þinn og sláðu inn lykilorðið þitt ef beðið er um það
4. Þegar þú ert á endurheimtarskjánum skaltu velja **Utilities > Startup Security Utility** úr valmyndastikunni
5. Sláðu inn lykilorðið þitt þegar beðið er um auðkenningu
6. Veldu "No Security" úr Secure Boot-valkostunum
7. Veldu "Allow booting from external or removable media" úr External Boot-valkostunum

#### Hefja uppsetninguna

1. Settu USB-lykilinn í
2. Endurræstu Mac-tölvuna þína og ýttu _strax_ á Option og haltu inni þar til þú sérð skjá með ræsitækjum
3. Veldu appelsínugula EFI Boot-tækið
4. Haltu áfram með [uppsetningu eins og venjulega](02-getting-started.md)

Uppsetningarforritið greinir Mac-vélbúnað og beitir nauðsynlegum lagfæringum sjálfkrafa: Broadcom Wi-Fi reklum og fastbúnaði, FaceTime HD myndavélareklinum á vélum með Broadcom 1570 (fastbúnaður hans er sóttur frá Apple þegar Mac-tölvan er komin á netið, þar sem uppsetningarforritið virkar án nettengingar), SPI lyklaborðsreklinum á þeim MacBook-gerðum sem þurfa hann og NVMe svefnlagfæringu fyrir sömu gerðir.

### Þekktar takmarkanir

Meðlimir samfélagsins vinna stöðugt að lausnum á þessum áskorunum, svo ef þetta veldur þér vandamálum skaltu ganga í #omarchy-on-other á [Discord](https://discord.gg/tXFUdasqhY) okkar og sjá hvort til séu einhverjar nýjustu aðferðir til að leysa þau.

#### FaceTime HD myndavél

Myndavélarekillinn fær vélina til að hanga ef hann er virkur þegar Mac-tölvan fer í dvala, svo hann er tekinn úr notkun fyrst. Ekki er hægt að taka hann úr notkun á meðan forrit hefur myndavélina opna, svo dvalanum er hætt við með tilkynningu sem nefnir forritið: lokaðu því og farðu í dvala aftur. Það felur í sér að fara sjálfkrafa í dvala þegar rafhlaðan er orðin hættulega lág og suspend-then-hibernate, sem er hafnað áður en vélin fer í svefn. Venjulegum svefni hafnar rekillinn sjálfur á meðan myndavélin er opin, án tilkynningar.

Fastbúnaður myndavélarinnar er sóttur frá Apple, svo myndavélin virkar aðeins þegar Mac-tölvan hefur verið á netinu. Niðurhalið hefst við ræsingu og er reynt aftur á 15 mínútna fresti á meðan vandamálið er netið; ef skrá Apple hefur breyst hættir það og bíður eftir Omarchy-uppfærslu. Ef myndavélin birtist ekki segir `journalctl -u facetimehd-firmware-fetcher` hvers vegna, `sudo systemctl restart facetimehd-firmware-fetcher` reynir aftur og endurræsing hleður reklinum inn ef niðurhalinu lauk en myndavélin er samt ekki til staðar.

#### Tæki með T1-flögu

Apple T1-fl agan var kynnt seint á árinu 2016 og notuð eingöngu í fyrstu kynslóð MacBook Pro-gerða með Touch Bar.
- MacBook Pro 13 tommu (2016, tvö Thunderbolt 3 tengi) – Gerð: A1706
- MacBook Pro 13 tommu (2016, fjögur Thunderbolt 3 tengi) – Gerð: A1708
- MacBook Pro 15 tommu (2016) – Gerð: A1707

#### Þekkt vandamál

- Touch Bar virkar ekki
- Hljóð virkar ekki

#### Tæki með T2-flögu

Apple T2 Security Chip var kynnt árið 2017. T2-flagan var hætt þegar skipt var yfir í Apple silicon (M-flögur) frá og með 2020.

- iMac Pro (2017) – Gerð: A1862
- MacBook Pro 13 tommu (2018, fjögur Thunderbolt 3 tengi) – Gerð: A1989
- MacBook Pro 15 tommu (2018) – Gerð: A1990
- MacBook Air (Retina, 13 tommu, 2018) – Gerð: A1932
- Mac mini (2018) – Gerð: A1998
- MacBook Pro 13 tommu (2019, tvö Thunderbolt 3 tengi) – Gerð: A2159
- MacBook Pro 13 tommu (2019, fjögur Thunderbolt 3 tengi) – Gerð: A2178
- MacBook Pro 15 tommu (2019) – Gerð: A1990
- iMac (Retina 5K, 27 tommu, 2020) – Gerð: A2115 (iMac20,1 og iMac20,2)
- MacBook Pro 13 tommu (2020, tvö Thunderbolt 3 tengi) – Gerð: A2265
- MacBook Pro 15 tommu (2020) – Gerð: A1990

Á þessum gerðum setur uppsetningarforritið sjálfkrafa upp lagfærða `linux-t2` kjarnann, T2 hljóðstillingu, Broadcom Wi-Fi/Bluetooth fastbúnað frá Apple og viftustýringu í gegnum `t2fanrd`. Touch Bar keyrir á innbyggðum Boot Camp-stíl stuðningi kjarnans.

#### iMac Retina 5K (2017)

27 tommu iMac frá 2017 er ekki með T2-flögu, svo uppsetningarforritið setur hann upp eins og aðrar Intel Mac-tölvur.

- iMac (Retina 5K, 27 tommu, 2017) – Gerð: A1419

#### Þekkt vandamál

- Skjárinn keyrir ekki á innbyggðri 5120×2880 upplausn sinni: skjáeiningin er tveir reitir og staðlaði rekillinn kveikir aðeins á öðrum þeirra
- Hljóð virkar ekki
- Birtustýringin hefur engin áhrif
- Svefn hengir vélina; aðeins að slökkva og kveikja aftur bjargar henni

Lagfæringarforrit frá samfélaginu fyrir þessa gerð lagar skjáinn, hljóðið og birtuna: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
