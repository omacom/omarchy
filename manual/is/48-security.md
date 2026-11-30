# Öryggi

Omarchy tekur öryggi gífurlega alvarlega. Þetta á að vera stýrikerfi sem þú getur notað til að vinna _alvöruvinnu_ í _alvöruheiminum_. Þar sem það að týna fartölvu getur ekki leitt til öryggisneyðar. Svona gerum við þetta:

1. *Dulritun á öllum diski er alltaf virk*: Þetta er mikilvægasta skrefið til að tryggja líkamlega vernd gagna þinna. Ef tölvunni þinni er týnt eða stolið eru gögnin fulldulkóðuð með stöðluðu LUKS (Linux Unified Key Setup).
2. *Eldveggur er virkur sjálfgefið*: Öll umferð inn er stöðvuð sjálfgefið, með nokkrum undantekningum: gátt 53317 fyrir [LocalSend](https://localsend.org/); DNS-fyrirspurnir til eigin nafnamiðlara tölvunnar á brúarvistfangi Docker (172.17.0.1), sem eru samþykktar frá einkavistfangasviðunum sem Docker gefur gáma sínum; og multicast DNS (gátt 5353), sem gerir prenturum og öðrum tækjum á netinu þínu kleift að finna hvert annað og tilkynnir einnig nafn tölvunnar þinnar þar. Þar ofan á heldur eldveggurinn stöðluðum leyfum UFW fyrir ping, að fá vistfang frá beininum þínum (DHCP) og UPnP-leit. Jafnvel ssh er slökkt þar til þú kveikir á því í _Uppsetning > Öryggi > SSHD_, sem heimilar SSH-lykilinn þinn, slekkur á innskráningum með lykilorði og opnar fyrst þá gátt 22 (með takmörkun á tíðni gegn þvingunartilraunum). Við læsum meira að segja Docker-aðgangi með [ufw-docker](https://github.com/chaifeng/ufw-docker) uppsetningunni til að koma í veg fyrir að gámar þínir verði óvart opnir heiminum.
3. *Arch hefur alltaf nýjustu uppfærslurnar*: Arch, undirliggjandi dreifingin sem Omarchy er byggt á, er rúllandi dreifing. Þetta þýðir að öll öryggisveila sem uppgötvast og er lagfærð í einhverjum pakka er fljótt fáanleg til uppsetningar með `omarchy-update`. Þannig keyrir þú alltaf nýjustu og öruggustu útgáfur af öllu.
4. *Omarchy viðheldur sínum eigin pökkum og spegli*: Omarchy reiðir sig sjálfgefið aðeins á pakka úr eigin core/extra/multilib-hugbúnaðarsöfnum Arch (Arch Linux ARM á ARM-vélum, auk Asahi ALARM á Apple Silicon) og eigin Omarchy Package Repository. Þú getur sett upp hugbúnað beint úr AUR, en grunnuppsetningin gerir það ekki — aðeins nokkrar valfrjálsar uppsetningar, eins og vafrar frá þriðju aðilum, sækja úr AUR.
5. *Cloudflare verndar okkur gegn DDoS*: Innviðir Omarchy-dreifingar — ISO-skrárnar, Omarchy-pakkarnir, Arch-spegillinn — eru varðir á bak við formíðilegan DDoS-skjöld Cloudflare og hýstir á CDN þeirra. Þetta veitir framúrskarandi aðgengi.

## Að breyta lykilorðunum þínum

Þú ert með tvö lykilorð á dulritaðri uppsetningu: eitt sem aflæsir drifinu við ræsingu og eitt sem þú skráir þig inn og notar `sudo` með. Uppsetningin gerir þau eins. _Uppfærsla > Lykilorð_ í Omarchy-valmyndinni breytir báðum í einu, svo þau haldist eins: hún biður um núverandi lykilorð drifsins, síðan það nýja, breytir því á drifinu og stillir síðan innskráningarlykilorðið þitt svo það passi. Án dulritunar drifs breytir hún aðeins innskráningarlykilorðinu þínu. Ef breyting er rofin skaltu keyra _Uppfærsla > Lykilorð_ aftur: hún biður um lykilorðið sem aflæsir drifinu núna, lýkur breytingunni og stillir innskráningarlykilorðið þitt á það. Til að breyta lykilorði annars dulritaðs drifs skaltu keyra `omarchy-drive-password` í skipanalínu.

## Að láta vél sem þú hefur þegar notað ganga áfram

Ef þú ætlar að afhenda vélina þína einhverjum öðrum þarftu ekki að setja hana upp aftur. Keyrðu _Fjarlægja > Núllstilling_ í Omarchy-valmyndinni, sláðu inn `reset` til að staðfesta, sláðu inn dulritunarlykilorð drifsins ef beðið er um það og endurræstu. Það þurrkar út alla notendareikninga og allt í `/home`, hendir öllum pökkum og kerfisbreytingum sem þú gerðir eftir uppsetningu og hreinsar auðkenni vélarinnar — nettengingar, hýsillykla og allt. Það sem kemur aftur upp er uppsetningarhjálpin frá fyrstu ræsingu, tilbúin fyrir nýja eigandann til að slá inn sitt eigið nafn, lykilorð og dulritunarlykilorð.

Þetta virkar með því að endurheimta grunnmyndina sem uppsetningarforritið tekur, svo þetta er aðeins í boði á vélum sem settar eru upp af Omarchy ISO. Og á drifi sem sett var upp án dulritunar, eins og eldri uppsetningarforrit leyfðu, er núllstilling eyðing frekar en örugg þurrkun, svo ef gögnin voru viðkvæm skaltu í staðinn gera nýja uppsetningu.

## Lykilorðalaust sudo

Stundum viltu að `sudo` hætti að spyrja, oftast þegar gervigreindarumboðsmaður er að vinna langa lotu af kerfisvinnu fyrir þig. _Uppsetning > Öryggi > Lykilorðalaust sudo_ spyr hversu lengi eigi að leyfa aðgang: **15 mínútur**, **1 klukkustund**, **1 dagur**, eða **Til frambúðar**. Rautt viðvörunartákn birtist við hliðina á hinum vísunum á valmyndastikunni á meðan aðgangur er virkur. Smelltu á það eða keyrðu skipunina aftur til að slökkva á aðgangi. Þú getur líka gefið þitt eigið mínútnatal (frá 1 til 1440) með `omarchy-sudo-passwordless 30`, eða notað `omarchy-sudo-passwordless permanent`.

Tímabundinn aðgangur rennur út sjálfkrafa, þar á meðal strax eftir að haldið er áfram úr svefni sem fór yfir frestinn. Endurræsing tölvunnar lýkur honum fyrr. Varanlegur aðgangur lifir endurræsingar og helst virkur þar til þú slekkur á honum.

Að uppfæra eða fjarlægja stillingapakka Omarchy lýkur öllum tímabundnum veitingum áður en stuðningur við útfall þeirra breytist. Ef skipunin tilkynnir heimilunar- eða hreinsunarvillu skaltu leysa hana áður en þú reynir að virkja aðra veitingu; villa þýðir ekki að lykilorðalaus aðgangur sé óvirkur.

Vertu ekki með neinar tálsýnir um þetta: á meðan þetta er virkt getur allt sem keyrir sem notandinn þinn gert allt sem root án þess að vera spurt. Það er allur tilgangurinn, og það er líka öll áhættan.

## Lykilorðalaus innskráning

Sumar vélar verða að ræsa án þess að nokkur sé til staðar til að slá inn lykilorð disksins: fjarlæg vél, heimaþjónn eða vél sem þú hefur afhent umboðsmanni. _Uppsetning > Öryggi > Lykilorðalaus innskráning_ setur lykil sem aflæsir diskinum í ræsimyndina, svo vélin ræsir beint inn í skjáborðið þitt, fyrir **Næstu ræsingu**, **Næstu 3 ræsingar**, eða **Alltaf**. Að vakna úr svefni hættir líka að biðja um lykilorðið þitt. Keyrðu hana aftur til að slökkva á henni, sem fjarlægir lykilinn af diskinum.

Á meðan þetta er virkt verndar dulritunin vélina ekki lengur gegn einhverjum sem tekur hana: lykillinn ferðast með henni. Kveiktu á þessu aðeins eins lengi og þú þarft á því að halda.

## Undirritunarlyklar

Opinberi lykillinn fyrir allar undirritanir ISO og pakka Omarchy-hugbúnaðarsafnsins er `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([staðfestu á openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakkinn `omarchy/omarchy-keyring` inniheldur þetta líka og verður notaður til að dreifa hugsanlegum uppfærslum óaðfinnanlega.

Þú finnur undirritun fyrir hvaða ISO-útgáfu sem er með því að bæta `.sig` við vefslóð hennar, eins og `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` eða `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
