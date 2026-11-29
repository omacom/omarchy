# Kuanza

Omarchy husakinishwa kwa kutumia ISO. Unaweza kuchagua kati ya usakinishaji wa diski nzima, ambao huchukua kiendeshi kizima, au usakinishaji wa nafasi tupu, ambao huweka Omarchy katika nafasi ambayo haijatengewa kwenye kiendeshi — hivyo ndivyo unavyowasha pamoja na Windows au OS nyingine (tazama [usakinishaji wa kuwasha pamoja](50-dual-boot-install.md) — kumbuka kwamba utahitaji kuzima BitLocker katika Windows kwanza). Kwa vyovyote vile, usakinishaji huweka kwa chaguo-msingi usimbaji fiche kamili, na chaguo la diski nzima litafuta kiendeshi kilichochaguliwa, kwa hiyo hakikisha unahifadhi nakala rudufu kabla ya kutumia kilichopo!

Kwenye Apple Silicon Mac, unasakinisha kutoka macOS badala yake, bila ISO wala fimbo ya USB. Tazama [Omarchy kwa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Pakua ISO ya Omarchy](https://omarchy.org/) kwanza, iweke kwenye fimbo ya USB (tumia [Rufus](https://rufus.ie/) kwenye Windows, [balenaEtcher](https://etcher.balena.io/) kwenye Mac, au [caligula](https://github.com/ifd3f/caligula) kwenye Linux), kisha uwashe kutoka kwenye fimbo hiyo.

_Lazima uzime Secure Boot na/au TPM katika BIOS. Lazima uzime hivi ili uweze kusakinisha Omarchy. Ni mipango ya usalama ya Microsoft iliyokusudiwa kwa Windows na usambazaji wa Linux unaoshirikiana na Microsoft._

Kisha jibu maswali ya usanidi, na uyathibitishe kama hivi:

 ![install-config](images/install-config.webp)

Kisha chagua kiendeshi cha usakinishaji wako, na ukae utulie utazame onyesho la usakinishaji likiendelea. Inaweza kukamilika chini ya dakika moja kwenye mashine za kisasa zenye kasi zaidi, lakini haipaswi kuchukua zaidi ya dakika 5 hata kwenye kompyuta ya zamani.

 ![install-done](images/install-done.webp)

Sasa uko tayari ku-Omarchy!

### Tumia kibodi yenye waya au ya 2.4ghz!

Usimbaji fiche wa diski nzima hautakuruhusu kuingiza nenosiri kutoka kwenye kibodi ya Bluetooth wakati wa kuwasha. Kama vile huwezi kutumia kibodi ya Bluetooth kuingia BIOS kwenye PC. Utahitaji kibodi inayotumia ama dongle ya 2.4ghz au kebo (ambayo ni bora zaidi kwa kuchelewa kwa ishara kwa vyovyote vile!). Binafsi naipenda sana [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Kusakinisha kwa mmiliki mwingine

Ikiwa unaandaa mashine kwa ajili ya mtu mwingine — mwanafamilia, mfanyakazi mpya, mnunuzi — hupaswi kujibu maswali ya kibinafsi kwa niaba yao. Bonyeza `Ctrl + C` kwenye skrini ya kwanza kabisa ya kisakinishi (uchaguzi wa kibodi), na Omarchy itapendekeza kuandaa mashine kwa mmiliki mwingine badala yake. Mfumo husakinishwa mara moja, lakini usanidi wote wa kibinafsi — mpangilio wa kibodi, jina la mtumiaji, nenosiri — huahirishwa hadi mashine iwake kwa mara ya kwanza. Kiendeshi bado kimesimbwa kwa chaguo-msingi, na nenosiri ambalo mmiliki mpya huchagua kwenye uwasaji huo wa kwanza huwa nenosiri la usimbaji fiche pia. (Mashine ambayo tayari umekuwa ukiitumia inaweza kukabidhiwa bila kusakinisha upya pia — tazama [kuweka upya kompyuta](48-security.md).)

### Usakinishaji usiohitaji usimamizi

ISO pia inaweza kusakinisha yenyewe kabisa — bila kibodi, bila mchawi wa usanidi — inapopewa usanidi wake kwenye kiendeshi cha pili. Hiyo ndiyo njia ya kuchukulia Omarchy kama picha ya msingi kwa VM na mashine za makundi. Tazama [usakinishaji usiohitaji usimamizi](51-unattended-installs.md).

### Usimbaji fiche

Omarchy husakinishwa kila mara ikiwa na usimbaji fiche. Ni chaguo salama, lenye uwajibikaji kwa kompyuta yoyote ambayo inaweza kupotea au kuibiwa. Hutaki mtu yeyote mwenye ufikiaji wa maunzi yako aweze kupata data yako!

Kwa mashine ambayo lazima iwashwe bila mtu yeyote aliyepo kuandika nenosiri la diski, kama mashine ya mbali au ile uliyomkabidhi wakala, washa [Kuingia bila nenosiri](48-security.md#passwordless-login) badala yake.

### Lugha

Omarchy inazungumza lugha 50 — seti ile ile kama omarchy.org — na Kiingereza ndicho chaguo-msingi. Ili kubadilisha, fungua menyu ya Omarchy na uende _Usanidi > Eneo > Lugha_, au endesha `omarchy language <code>` katika terminali (`omarchy language list` huonyesha misimbo). Menyu, eneo-kazi, na arifa za Omarchy yenyewe hubadilisha lugha mara moja, na kila programu unayofungua baada ya hapo hufuata pia. Programu ambazo tayari zilikuwa zimefunguliwa hubadilika mara tu unapoziwasha upya.

Ili kuweka lugha lakini kuandika tarehe, nyakati, nambari, pesa, vipimo na saizi za karatasi jinsi eneo lingine linavyofanya (Kiingereza chenye tarehe za Ulaya na saa ya masaa 24, kwa mfano), chagua eneo chini ya _Usanidi > Eneo > Miundo_, ambapo kila chaguo huonyesha sampuli, au endesha `omarchy region formats <code>` (`omarchy region formats list` huonyesha misimbo). _Sawa na lugha_ hurudi kwenye miundo ya lugha yenyewe. Kama kubadilisha lugha, hufikia programu unazofungua baada ya hapo.

### Msaada ukikwama

Ukikwama, kwa kawaida unaweza kupata mtu aliye tayari kusaidia katika chaneli ya _#omarchy-help_ kwenye [Discord ya jamii](https://omarchy.org/discord).
