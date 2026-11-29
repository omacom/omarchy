# Öryggi

Omarchy tekur öryggi gífurlega alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _Alvöru vinnu_ í _Alvöru heiminum_. Þar sem það að týna fartölvu getur ekki leitt til neyðarástands í öryggismálum. Svo hér er það sem við gerum:

1. *Dulkóðun alls disksins er sjálfgefið virk*: Þetta er mikilvægasta skrefið til að tryggja líkamlega vernd gagna þinna. Ef tölvan týnist eða henni er stolið eru gögnin að fullu dulkóðuð með staðlaðri LUKS (Linux Unified Key Setup). Uppsetningarforritið leyfir þér að afþakka þetta fyrir einnota vélar (sjá [Byrjað](02-getting-started.md)); uppsetning án dulkóðunar hefur enga af þessari vernd og hver sá sem heldur á drifinu getur lesið það.
2. *Eldveggur er sjálfgefið virkur*: Öll umferð inn er sjálfgefið lokuð, með nokkrum undantekningum: gátt 53317 fyrir [LocalSend](https://localsend.org/); DNS-fyrirspurnir til eigin nafnamiðlara tölvunnar á Docker-brúarvistfanginu (172.17.0.1), sem eru samþykktar frá einkavistfangsbilunum sem Docker gefur gámum sínum; og multicast DNS (gátt 5353), sem leyfir prenturum og öðrum tækjum á netinu þínu að finna hvert annað og tilkynnir einnig nafn tölvunnar þinnar þar. Til viðbótar við þetta heldur eldveggurinn stöðluðum heimildum UFW fyrir ping, að fá vistfang frá router tölvunnar þinnar (DHCP) og UPnP-leit. Jafnvel ssh er slökkt þar til þú kveikir á því í gegnum _Setup > Security > SSHD_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði og opnar aðeins þá gátt 22 (með hraðatakmörkun gegn brute force). Við læsum meira að segja aðgangi að Docker með [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetningunni til að koma í veg fyrir að gámarnir þínir verði óvart útsettir fyrir heiminum.
3. *Arch hefur alltaf nýjustu uppfærslurnar*: Arch, undirliggjandi dreifingin sem Omarchy er byggð á, er rolling dreifing. Þetta þýðir að allir öryggisveikleikar sem uppgötvast og eru lagfærðir í einhverjum pakka verða fljótt tiltækir til uppsetningar með `omarchy-update`. Þannig keyrir þú alltaf nýjustu og öruggustu útgáfur af öllu.
4. *Omarchy viðheldur sínum eigin pökkum og spegli*: Omarchy treystir sjálfgefið aðeins á pakka frá eigin core/extra/multilib hugbúnaðarsöfnum Arch (Arch Linux ARM á ARM vélum, auk Asahi ALARM á Apple Silicon) og sínu eigin Omarchy Package Repository. Þú getur sett upp hugbúnað beint frá AUR, en grunnuppsetningin gerir það ekki — aðeins nokkrar valfrjálsar uppsetningar, eins og vafrarnir frá þriðja aðila, sækja frá AUR.
5. *Cloudflare verndar okkur gegn DDoS*: Dreifingarinnviðir Omarchy — ISO-skrárnar, Omarchy-pakkarnir, Arch-spegillinn — eru varðir á bak við formidabla DDoS-skjöld Cloudflare og hýstir á CDN þeirra. Þetta veitir framúrskarandi tiltækileika.

## Að breyta lykilorðunum þínum

Þú hefur tvö lykilorð á dulkóðaðri uppsetningu: það sem opnar drifið við ræsingu og það sem þú skráir þig inn og notar `sudo` með. Uppsetningin gerir þau að sama lykilorðinu. _Update > Password_ í Omarchy-valmyndinni breytir báðum í einu, svo þau haldast þau sömu: það biður um núverandi lykilorð drifsins, síðan það nýja, breytir því á drifinu og stillir síðan innskráningarlykilorðið þitt svo það passi. Án drifdulkóðunar breytir það aðeins innskráningarlykilorðinu þínu. Ef breyting rofnar skaltu keyra _Update > Password_ aftur: það biður um lykilorðið sem opnar drifið núna, klárar breytinguna og stillir innskráningarlykilorðið þitt á það. Til að breyta lykilorði annars dulkóðaðs drifs skaltu keyra `omarchy-drive-password` í útstöð.

## Að láta vél sem þú hefur þegar notað ganga áfram

Ef þú ert að afhenda vélina þína einhverjum öðrum þarftu ekki að setja hana upp aftur. Keyrðu _Remove > Factory Reset_ í Omarchy-valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn lykilorð drifdulkóðunarinnar ef beðið er um það og endurræstu. Það þurrkar út alla notandareikninga og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir frá uppsetningu og hreinsar auðkenni vélarinnar — nettengingar, host keys og allt. Það sem kemur aftur upp er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýjan eiganda sinn að slá inn sitt eigið nafn, lykilorð og dulkóðunarlykilorð.

Það virkar með því að endurheimta grunnmyndina sem uppsetningarforritið tekur, svo það er aðeins í boði á vélum sem settar eru upp frá Omarchy ISO. Og á drifi án dulkóðunar er endurstilling eyðing frekar en örugg þurrkun, svo ef gögnin voru viðkvæm skaltu frekar gera ferska uppsetningu.

## Sudo án lykilorðs

Stundum vilt þú að `sudo` hætti að spyrja, oftast þegar gervigreindarumboðsmaður er að vinna langt teygi af kerfisvinnu fyrir þig. _Setup > Security > Passwordless Sudo_ spyr hversu lengi eigi að leyfa aðgang: **15 mínútur**, **1 klukkustund**, **1 dagur** eða **Til frambúðar**. Rautt viðvörunartákn birtist við hliðina á hinum vísunum á valmyndastikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðganginum. Þú getur líka gefið þitt eigið mínútnatal (frá 1 til 1440) með `omarchy-sudo-passwordless 30`, eða notað `omarchy-sudo-passwordless permanent`.

Aðgangur með tímatakmörkun rennur sjálfkrafa út, þar á meðal strax eftir að haldið er áfram úr svefni sem fór yfir frestinn. Endurræsing tölvunnar endar hann fyrr. Varanlegur aðgangur lifir endurræsingar af og helst virkur þar til þú slekkur á honum.

Uppfærsla eða fjarlæging á stillingapakka Omarchy endar allar tímabundnar veitingar áður en stuðningur við fyrningu þeirra breytist. Ef skipunin tilkynnir heimildar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir að virkja aðra veitingu; villa þýðir ekki að aðgangur án lykilorðs sé óvirkur.

Vertu raunsær varðandi þetta: á meðan þetta er virkt getur allt sem keyrir sem notandinn þinn gert hvað sem er sem root án þess að vera spurt. Það er allur tilgangurinn og það er líka öll áhættan.

## Undirritunarlyklar

Opinberi lykillinn fyrir allar ISO-undirritanir og Omarchy repo pakkann er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur þennan líka og verður notaður til að rúlla út hugsanlegum uppfærslum óaðfinnanlega.

Þú getur fundið undirritunina fyrir hvaða ISO-útgáfu sem er með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
