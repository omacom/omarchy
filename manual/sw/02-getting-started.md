# Kuanza

Omarchy husakinishwa kwa kutumia ISO. Unaweza kuchagua kati ya usakinishaji wa diski nzima, ambao huchukua kiendeshi chote, au usakinishaji kwenye nafasi tupu, ambao huweka Omarchy katika nafasi ambayo haijatengewa kwenye kiendeshi — hivyo ndivyo unavyowasha pamoja na Windows au OS nyingine (angalia [usakinishaji wa kuwasha mbili](50-dual-boot-install.md) — kumbuka kwamba itabidi uzime BitLocker katika Windows kwanza). Kwa vyovyote vile, usakinishaji huweka kwa chaguo-msingi usimbaji fiche kamili, na chaguo la diski nzima litafuta kiendeshi kilichochaguliwa, kwa hivyo hakikisha umehifadhi nakala rudufu kabla ya kutumia kiendeshi kilichopo!

Kwenye Mac yenye Apple Silicon, unasakinisha kutoka macOS badala yake, bila ISO wala kijiti cha USB. Angalia [Omarchy kwa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Pakua ISO ya Omarchy](https://omarchy.org/) kwanza, iweke kwenye kijiti cha USB (tumia [Rufus](https://rufus.ie/) kwenye Windows, [balenaEtcher](https://etcher.balena.io/) kwenye Mac, au [caligula](https://github.com/ifd3f/caligula) kwenye Linux), na uwashe kutoka kwenye kijiti hicho.

_Lazima uzime Secure Boot na/au TPM katika BIOS. Lazima uzime hizi ili uweze kusakinisha Omarchy. Ni mipango ya usalama ya Microsoft iliyokusudiwa kwa Windows na usambazaji wa Linux unaoshirikiana na Microsoft._

Kisha jibu maswali ya usanidi, na uyathibitishe kama hivi:

 ![install-config](images/install-config.webp)

Kisha chagua kiendeshi kwa ajili ya usakinishaji wako, na ukae utazame onyesho la usakinishaji likiendelea. Inaweza kukamilika kwa chini ya dakika moja kwenye mashine za kisasa zenye kasi zaidi, lakini haipaswi kuchukua zaidi ya dakika 5 hata kwenye kompyuta ya zamani.

 ![install-done](images/install-done.webp)

Sasa uko tayari kwa Omarchy!

### Tumia kibodi yenye waya au ya 2.4ghz!

Usimbaji fiche wa diski nzima hautakuruhusu kuingiza nenosiri kutoka kwenye kibodi ya Bluetooth wakati wa kuanzisha. Kama vile huwezi kutumia kibodi ya Bluetooth kuingia BIOS kwenye PC. Utahitaji kibodi ambayo ama hutumia dongle ya 2.4ghz au kebo (ambayo ni nzuri zaidi kwa ucheleweshaji wa majibu hata hivyo!). Mimi binafsi ninaipenda sana [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Kusakinisha kwa ajili ya mmiliki mwingine

Ikiwa unaandaa mashine kwa ajili ya mtu mwingine — mwanafamilia, mfanyakazi mpya, mnunuzi — hupaswi kujibu maswali ya kibinafsi kwa niaba yao. Bonyeza `Ctrl + C` kwenye skrini ya kwanza kabisa ya kisakinishaji (uchaguzi wa kibodi), na Omarchy itajitolea kuandaa mashine kwa ajili ya mmiliki mwingine badala yake. Mfumo husakinishwa mara moja, lakini usanidi wote wa kibinafsi — mpangilio wa kibodi, jina la mtumiaji, nenosiri — huahirishwa hadi mashine itakapowashwa kwa mara ya kwanza. Kiendeshi bado kimesimbwa kwa fiche kwa chaguo-msingi, na nenosiri ambalo mmiliki mpya atalichagua kwenye uanzishaji huo wa kwanza huwa nenosiri la usimbaji fiche pia. (Mashine ambayo tayari umekuwa ukiitumia inaweza kukabidhiwa bila kusakinisha upya pia — angalia [kuweka upya kompyuta](48-security.md).)

### Usakinishaji usiohitaji usimamizi

ISO inaweza pia kusakinisha yenyewe kabisa — bila kibodi, bila mchawi wa usanidi — inapopewa usanidi wake kwenye kiendeshi cha pili. Hiyo ndiyo njia ya kuchukulia Omarchy kama taswira msingi kwa VM na mashine za kundi la vifaa. Angalia [usakinishaji usiohitaji usimamizi](51-unattended-installs.md).

### Usimbaji Fiche

Omarchy husakinishwa kila mara ikiwa na usimbaji fiche. Ni chaguo salama na la kuwajibika kwa kompyuta yoyote ambayo inaweza kupotea au kuibiwa. Hutaki mtu yeyote mwenye ufikiaji wa vifaa vyako aweze kupata data yako!

Kwa mashine ambayo inapaswa kuwashwa bila mtu yeyote wa kuchapa nenosiri la diski, kama mashine ya mbali au ambayo umeikabidhi kwa agent, washa [Kuingia bila nenosiri](48-security.md#passwordless-login) badala yake.

### Lugha

Omarchy huzungumza lugha 50 — seti ile ile kama omarchy.org — na Kiingereza ndicho chaguo-msingi. Ili kubadilisha, fungua menyu ya Omarchy na uende _Setup > Region > Language_, au endesha `omarchy language <code>` katika terminali (`omarchy language list` huonyesha misimbo). Menyu, eneo-kazi, na arifa za Omarchy yenyewe hubadilisha lugha mara moja, na kila programu unayofungua baada ya hapo hufuata pia. Programu ambazo tayari zilikuwa wazi hubadilika mara tu unapoziwasha upya.

Ili kubaki na lugha hiyo lakini kuandika tarehe, saa, namba, pesa, vipimo na ukubwa wa karatasi jinsi eneo jingine linavyofanya (Kiingereza chenye tarehe za Ulaya na saa ya saa 24, kwa mfano), chagua eneo chini ya _Setup > Region > Formats_, ambapo kila chaguo huonyesha sampuli, au endesha `omarchy region formats <code>` (`omarchy region formats list` huonyesha misimbo). _Same as language_ hurudi kwenye miundo ya lugha yenyewe. Kama ubadilishaji wa lugha, hufikia programu unazofungua baada ya hapo.

Omarchy huja katika matoleo mawili. Toleo la China lina vioo vya China vya Omarchy, na programu zinazofanya kazi katika China bara badala ya zile zilizozuiwa, pamoja na vitufe vyao vya mkato; toleo la kimataifa ni kila kitu kingine. Kisakinishaji huchagua toleo la China kutokana na saa za eneo la China bara. Ili kubadilisha, chagua _China_ au _Global_ chini ya _Setup > Region > Edition_, au endesha `omarchy region set cn` au `omarchy region set global`. Huongeza programu na vitufe vya mkato vya toleo hilo na kusasisha mfumo kutoka kwenye vioo vyake mara moja; zana za watengenezaji kama vile npm, pip na Go hufuata baada ya kuwasha upya kwako kunakofuata.

### Msaada ukikwama

Ukiwa umekwama, kwa kawaida unaweza kupata mtu aliye tayari kusaidia katika chaneli ya _#omarchy-help_ kwenye [Discord ya jamii](https://omarchy.org/discord).
