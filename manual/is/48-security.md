# Öryggi

Omarchy tekur öryggi mjög alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _Raunverulega vinnu_ í _Raunverulega heiminum_. Þar sem það að týna fartölvu getur ekki leitt til öryggisneyðartilviks. Svo hér er það sem við gerum:

1. *Dulkóðun alls disksins er alltaf virk*: Þetta er mikilvægasta skrefið til að tryggja líkamlega vernd gagnanna þinna. Ef tölvan þín týnist eða henni er stolið eru gögnin að fullu dulkóðuð með stöðluðu LUKS (Linux Unified Key Setup).
2. *Eldveggur er virkur sjálfgefið*: Öll umferð inn er blokkuð sjálfgefið, með nokkrum undantekningum: port 53317 fyrir [LocalSend](https://localsend.org/); DNS-fyrirspurnir til eigin leysis tölvunnar á Docker-brúarvistfanginu (172.17.0.1), sem eru samþykktar frá einkavistfangabilunum sem Docker gefur gámum sínum; og multicast DNS (port 5353), sem gerir prenturum og öðrum tækjum á netinu þínu kleift að finna hvert annað og tilkynnir einnig nafn tölvunnar þinnar þar. Til viðbótar við það heldur eldveggurinn stöðluðum heimildum UFW fyrir ping, að fá vistfang frá beininum þínum (DHCP) og UPnP-uppgötvun. Jafnvel ssh er slökkt þar til þú kveikir á því í gegnum _Setup > Security > SSHD_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði og opnar aðeins þá port 22 (með hraðatakmörkun gegn brute force). Við læsum jafnvel Docker-aðgangi með [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetningunni til að koma í veg fyrir að gámarnir þínir verði óvart opnir heiminum.
3. *Arch er alltaf með nýjustu uppfærslurnar*: Arch, undirliggjandi dreifingin sem Omarchy er byggt á, er rúllandi dreifing. Það þýðir að allir öryggisveikleikar sem uppgötvast og eru lagfærðir í einhverjum pakka verða fljótt aðgengilegir til uppsetningar með `omarchy-update`. Þannig keyrir þú alltaf nýjustu og öruggustu útgáfur af öllu.
4. *Omarchy viðheldur eigin pökkum og spegli*: Omarchy reiðir sig sjálfgefið aðeins á pakka frá eigin core/extra/multilib-hugbúnaðarsöfnum Arch (Arch Linux ARM á ARM-vélum) og eigin Omarchy Package Repository. Þú getur sett upp hugbúnað beint frá AUR, en grunnuppsetningin gerir það ekki — aðeins nokkrar valfrjálsar uppsetningar, eins og vafrarnir frá þriðja aðila, sækja frá AUR.
5. *Cloudflare verndar okkur gegn DDoS*: Dreifingarinnviðir Omarchy — ISO-in, Omarchy-pakkarnir, Arch-spegillinn — eru varðir á bak við öflugan DDoS-skjöld Cloudflare og hýstir á CDN þeirra. Þetta veitir framúrskarandi tiltækileika.

## Að breyta lykilorðunum þínum

Þú ert með tvö lykilorð á dulkóðaðri uppsetningu: annað sem opnar drifið við ræsingu og hitt sem þú skráir þig inn og notar `sudo` með. Uppsetningin gerir þau eins. _Update > Password_ í Omarchy-valmyndinni breytir báðum í einu, svo þau haldist eins: það biður um núverandi lykilorð drifsins, síðan það nýja, breytir því á drifinu og stillir síðan innskráningarlykilorðið þitt til að passa. Án dulkóðunar drifs breytir það aðeins innskráningarlykilorðinu þínu. Ef breyting rofnar skaltu keyra _Update > Password_ aftur: það biður um lykilorðið sem opnar drifið núna, lýkur breytingunni og stillir innskráningarlykilorðið þitt á það. Til að breyta lykilorði annars dulkóðaðs drifs skaltu keyra `omarchy-drive-password` í útstöð.

## Að afhenda vél sem þú hefur þegar notað

Ef þú ert að afhenda einhverjum öðrum vélina þína þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy-valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn dulkóðunarlykilorð drifsins ef beðið er um það og endurræstu. Það þurrkar út alla notandareikninga og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu og hreinsar auðkenni vélarinnar — nettengingar, hýsillykla og allt. Það sem ræsist upp aftur er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann að slá inn sitt eigið nafn, lykilorð og dulkóðunarlykilorð.

Það virkar með því að endurheimta grunnmyndina sem uppsetningarforritið tekur, svo það er aðeins í boði á vélum sem settar voru upp frá Omarchy ISO. Og á drifi sem sett var upp án dulkóðunar, eins og eldri uppsetningarforrit leyfðu, er endurstilling eyðing frekar en örugg þurrkun, svo ef gögnin voru viðkvæm skaltu í staðinn gera ferska uppsetningu.

## sudo án lykilorðs

Stundum viltu að `sudo` hætti að spyrja, oftast þegar gervigreindarumboðsaðili er að vinna langa lotu af kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ spyr hversu lengi eigi að leyfa aðgang: **15 mínútur**, **1 klukkustund**, **1 dag**, eða **Varanlega**. Rautt viðvörunartákn birtist við hliðina á öðrum vísum á valmyndastikunni á meðan aðgangurinn er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðganginum. Þú getur líka sent þinn eigin fjölda mínútna (frá 1 til 1440) með `omarchy-sudo-passwordless 30`, eða notað `omarchy-sudo-passwordless permanent`.

Tímasettur aðgangur rennur út sjálfkrafa, þar á meðal strax eftir að vakið er úr biðstöðu sem fór fram yfir frestinn. Að endurræsa tölvuna endar hann fyrr. Varanlegur aðgangur helst í gegnum endurræsingar og helst virkur þar til þú slekkur á honum.

Að uppfæra eða fjarlægja stillingapakka Omarchy endar allan tímabundinn aðgang áður en stuðningur hans við að renna út breytist. Ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir að virkja annan aðgang; villa þýðir ekki að aðgangur án lykilorðs sé óvirkur.

Vertu raunsær varðandi þetta: á meðan þetta er virkt getur allt sem keyrir sem notandinn þinn gert hvað sem er sem root án þess að vera spurt. Það er allur tilgangurinn, og það er líka öll áhættan.

## Innskráning án lykilorðs

Sumar vélar þurfa að ræsast án þess að nokkur sé til staðar til að slá inn lykilorð disksins: fjarvél, heimþjónn eða vél sem þú hefur afhent umboðsaðila. _Setup > Security > Passwordless Login_ setur lykil sem opnar diskinn inn í ræsimyndina, svo vélin ræsist beint inn á skjáborðið þitt, fyrir **Næstu ræsingu**, **Næstu 3 ræsingar**, eða **Alltaf**. Að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu það aftur til að slökkva á því, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er virkt verndar dulkóðunin ekki lengur vélina gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu á því aðeins eins lengi og þú þarft á því að halda.

## Undirritunarlyklar

Opinberi lykillinn fyrir allar ISO-undirritanir og Omarchy repo-pakka er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur hann einnig og verður notaður til að koma hugsanlegum uppfærslum út á óaðfinnanlegan hátt.

Þú getur fundið undirritunina fyrir hvaða ISO-útgáfu sem er með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
