# Öryggi

Omarchy tekur öryggi afar alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _Raunverulega vinnu_ í _Raunverulega heiminum_. Þar sem það að missa fartölvu getur ekki leitt til öryggisneyðarástands. Svo hér er það sem við gerum:

1. *Dulritun á öllum disknum er alltaf virk*: Þetta er mikilvægasta skrefið til að tryggja líkamlega vernd gagna þinna. Ef tölvan þín týnist eða henni er stolið eru gögnin að fullu dulrituð með stöðluðu LUKS (Linux Unified Key Setup).
2. *Eldveggur er virkur sjálfgefið*: Öll umferð inn er stöðvuð sjálfgefið, með nokkrum undantekningum: port 53317 fyrir [LocalSend](https://localsend.org/); DNS fyrirspurnir til eigin nafnþjóns tölvunnar á Docker brúarvistfanginu (172.17.0.1), samþykktar frá einkavistfangsbilunum sem Docker gefur gámum sínum; og multicast DNS (port 5353), sem lætur prentara og önnur tæki á netinu þínu finna hvort annað og tilkynnir einnig nafn tölvunnar þinnar þar. Ofan á það heldur eldveggurinn stöðluðum heimildum UFW fyrir ping, að fá vistfang frá beininum þínum (DHCP), og UPnP uppgötvun. Jafnvel ssh er slökkt þangað til þú kveikir á því í gegnum _Setup > Security > SSHD_, sem heimilar SSH lykilinn þinn, slekkur á innskráningum með lykilorði, og opnar aðeins þá port 22 (með hraðatakmörkun gegn brute force). Við læsum meira að segja Docker aðgangi með [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetningunni til að koma í veg fyrir að gámarnir þínir verði óvart opnir fyrir heiminum.
3. *Arch hefur alltaf nýjustu uppfærslurnar*: Arch, dreifingin sem Omarchy er byggt á, er rúllandi dreifing. Það þýðir að allar öryggisveiklur sem uppgötvast og eru lagaðar í einhverjum pakka eru fljótt tiltækar til uppsetningar með `omarchy-update`. Þannig ertu alltaf að keyra nýjustu og öruggustu útgáfur af öllu.
4. *Omarchy viðheldur sínum eigin pökkum og spegli*: Omarchy treystir sjálfgefið aðeins á pakka úr eigin pakkageymslum Arch, core/extra/multilib (þeim frá Arch Linux ARM á ARM vélum), og eigin Omarchy Package Repository. Þú getur sett upp hugbúnað beint frá AUR, en grunnuppsetningin gerir það ekki — aðeins nokkrar valfrjálsar uppsetningar, eins og vafrarnir frá þriðja aðila, sækja frá AUR.
5. *Cloudflare verndar okkur gegn DDoS*: Innviðir fyrir dreifingu Omarchy — ISO-skrárnar, Omarchy-pakkarnir, Arch-spegillinn — eru varðir á bak við öflugan DDoS-skjöld Cloudflare og hýstir á CDN þeirra. Þetta veitir frábæran tiltækileika.

## Að breyta lykilorðunum þínum

Þú ert með tvö lykilorð á dulritaðri uppsetningu: annað sem opnar drifið við ræsingu og hitt sem þú skráir þig inn og notar `sudo` með. Uppsetningin gerir þau eins. _Update > Password_ í Omarchy-valmyndinni breytir báðum í einu, svo þau haldist eins: það biður um núverandi lykilorð drifsins, síðan það nýja, breytir lykilorðinu á drifinu og stillir síðan innskráningarlykilorðið þitt til að passa. Án dulritunar drifs breytir það aðeins innskráningarlykilorðinu þínu. Ef breyting rofnar skaltu keyra _Update > Password_ aftur: það biður um lykilorðið sem opnar drifið núna, klárar breytinguna og stillir innskráningarlykilorðið þitt á það. Til að breyta lykilorði annars dulritaðs drifs skaltu keyra `omarchy-drive-password` í útstöð.

## Að afhenda vél sem þú hefur þegar notað

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy-valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn dulritunarlykilorð drifsins ef beðið er um það, og endurræstu. Það þurrkar út alla notandareikninga og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir eftir uppsetningu, og hreinsar auðkenni vélarinnar — nettengingar, host-lykla og allt. Það sem kemur upp aftur er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann að slá inn sitt eigið nafn og lykilorð, sem opnar líka drifið ef það er dulritað.

Þetta virkar með því að endurheimta grunnmyndina sem uppsetningarforritið tekur, svo þetta er aðeins tiltækt á vélum sem settar voru upp af Omarchy ISO. Og á drifi sem sett var upp án dulritunar, eins og eldri uppsetningarforrit leyfðu, er endurstilling eyðing frekar en örugg þurrkun, svo ef gögnin voru viðkvæm skaltu gera ferska uppsetningu í staðinn.

## Sudo án lykilorðs

Stundum vilt þú að `sudo` hætti að biðja, oftast þegar gervigreindaragent er að vinna langa lotu af kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ spyr hversu lengi eigi að leyfa aðgang: **15 mínútur**, **1 klukkustund**, **1 dag**, eða **Varanlega**. Rautt viðvörunartákn birtist við hliðina á öðrum vísunum á valmyndastikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðganginum. Þú getur líka gefið þitt eigið fjölda mínútna (frá 1 til 1440) með `omarchy-sudo-passwordless 30`, eða notað `omarchy-sudo-passwordless permanent`.

Tímabundinn aðgangur rennur út sjálfkrafa, þar á meðal strax eftir að haldið er áfram úr svefnstöðu sem fór yfir tímamörkin. Að endurræsa tölvuna endar hann fyrr. Varanlegur aðgangur lifir af endurræsingar og helst virkur þangað til þú slekkur á honum.

Að uppfæra eða fjarlægja stillingapakka Omarchy endar allar tímabundnar heimildir áður en stuðningur við útfall þeirra breytist. Ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir að virkja aðra heimild; villa þýðir ekki að aðgangur án lykilorðs sé óvirkur.

Hafðu augun opin fyrir þessu: á meðan þetta er virkt getur allt sem keyrir sem notandinn þinn gert hvað sem er sem root án þess að vera beðið um það. Það er allur tilgangurinn, og það er líka öll áhættan.

## Innskráning án lykilorðs

Sumar vélar þurfa að ræsa þegar enginn er til staðar til að slá inn lykilorð disksins: fjartengd vél, heimaþjónn, eða vél sem þú hefur afhent agenti. _Setup > Security > Passwordless Login_ setur lykil sem opnar diskinn inn í ræsimyndina, svo vélin ræsir beint á skjáborðið þitt, fyrir **Næstu ræsingu**, **Næstu 3 ræsingar**, eða **Alltaf**. Að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er virkt verndar dulritunin ekki lengur vélina gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu aðeins á þessu eins lengi og þú þarft á því að halda.

## Undirritunarlyklar

Opinberi lykillinn fyrir allar ISO-undirritanir og Omarchy pakkageymslupakka er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur þennan líka og verður notaður til að rúlla út hugsanlegum uppfærslum óaðfinnanlega.

Þú getur fundið undirritunina fyrir hvaða ISO-útgáfu sem er með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
