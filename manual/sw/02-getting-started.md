# Kuanza

Omarchy husakinishwa kwa kutumia ISO. Unaweza kuchagua kati ya usakinishaji wa diski nzima, unaochukua diski yote, au usakinishaji kwenye nafasi huru, unaoweka Omarchy kwenye nafasi ambayo haijatengwa kwenye diski — hivyo ndivyo unavyowasha pamoja na Windows au OS nyingine (angalia [usakinishaji wa kuwasha mbili](50-dual-boot-install.md) — kumbuka kuwa utahitaji kuzima kwanza BitLocker kwenye Windows). Kwa vyovyote vile, usakinishaji huweka kwa chaguomsingi usimbaji fiche kamili, na chaguo la diski nzima litafuta diski iliyochaguliwa, kwa hiyo hakikisha umehifadhi nakala kabla ya kutumia diski iliyopo!

Kwenye Mac yenye Apple Silicon, unasakinisha kutoka macOS badala yake, bila ISO wala kifimbo cha USB. Angalia [Omarchy kwa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Pakua ISO ya Omarchy](https://omarchy.org/) kwanza, iweke kwenye kifimbo cha USB (tumia [Rufus](https://rufus.ie/) kwenye Windows, [balenaEtcher](https://etcher.balena.io/) kwenye Mac, au [caligula](https://github.com/ifd3f/caligula) kwenye Linux), kisha washa kupitia kifimbo hicho.

_Lazima uzime Secure Boot na/au TPM kwenye BIOS. Lazima uzime hivi ili uweze kusakinisha Omarchy. Hizo ni mbinu za usalama za Microsoft zilizokusudiwa kwa ajili ya Windows na usambazaji wa Linux unaoshirikiana na Microsoft._

Kisha jibu maswali ya usanidi, na uyathibitishe kama hivi:

 ![install-config](images/install-config.webp)

Kisha chagua diski kwa ajili ya usakinishaji wako, na ukae utazame onyesho la usakinishaji likiendelea. Inaweza kukamilika chini ya dakika moja kwenye mashine za kisasa zenye kasi zaidi, lakini haipaswi kuchukua zaidi ya dakika 5 hata kwenye kompyuta ya zamani.

 ![install-done](images/install-done.webp)

Sasa uko tayari kwa Omarchy!

### Tumia kibodi yenye waya au ya 2.4ghz!

Usimbaji fiche wa diski nzima hautakuruhusu kuingiza nenosiri kutoka kwenye kibodi ya Bluetooth wakati wa kuwasha. Kama vile huwezi kutumia kibodi ya Bluetooth kuingia kwenye BIOS kwenye PC. Utahitaji kibodi inayotumia dongle ya 2.4ghz au kebo (ambayo ni bora zaidi kwa upande wa muda wa kusubiri hata hivyo!). Mimi binafsi ninaipenda sana [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Kusakinisha kwa ajili ya mmiliki mwingine

Ukiwa unaandaa mashine kwa ajili ya mtu mwingine — mwanafamilia, mfanyakazi mpya, mnunuzi — hupaswi kujibu maswali ya kibinafsi kwa niaba yao. Bonyeza `Ctrl + C` kwenye skrini ya kwanza kabisa ya kisakinishi (uchaguzi wa kibodi), na Omarchy itapendekeza kuandaa mashine kwa ajili ya mmiliki mwingine badala yake. Mfumo husakinishwa mara moja, lakini usanidi wote wa kibinafsi — mpangilio wa kibodi, jina la mtumiaji, nenosiri — huahirishwa hadi mashine iwake kwa mara ya kwanza. Diski bado imesimbwa kwa fiche kwa chaguomsingi, na nenosiri ambalo mmiliki mpya atalichagua kwenye kuwasha huko kwa kwanza huwa nenosiri la usimbaji fiche pia. (Mashine ambayo tayari umekuwa ukiitumia inaweza kukabidhiwa bila kusakinisha upya pia — angalia [kuweka upya kompyuta](48-security.md).)

### Usakinishaji bila msimamizi

ISO pia inaweza kusakinisha kabisa yenyewe — bila kibodi, bila mchawi wa usakinishaji — inapopewa usanidi wake kwenye diski ya pili. Hiyo ndiyo njia ya kuchukulia Omarchy kama taswira ya msingi kwa ajili ya VM na mashine za kundi. Angalia [usakinishaji bila msimamizi](51-unattended-installs.md).

### Usimbaji fiche

Omarchy husakinishwa daima ikiwa na usimbaji fiche. Ni chaguo salama na la kuwajibika kwa kompyuta yoyote inayoweza kupotea au kuibiwa. Hutaki mtu yeyote anayeweza kufikia vifaa vyako aweze kupata data yako!

Kwa mashine inayopaswa kuwaka bila mtu yeyote wa kuchapa nenosiri la diski, kama mashine ya mbali au ile uliyomkabidhi agent, washa [Kuingia bila nenosiri](48-security.md#passwordless-login) badala yake.

### Lugha

Omarchy huzungumza lugha 50 — seti ile ile kama ya omarchy.org — na Kiingereza ndicho chaguomsingi. Ili kubadilisha, fungua menyu ya Omarchy na uende _Mipangilio > Eneo > Lugha_, au endesha `omarchy language <code>` kwenye terminal (`omarchy language list` huonyesha misimbo). Menyu, dawati, na arifa za Omarchy yenyewe hubadilisha lugha mara moja, na kila programu unayofungua baada ya hapo hufuata pia. Programu ambazo tayari zilikuwa zimefunguliwa hubadilika mara tu unapoziwasha upya.

Ili kuweka lugha lakini kuandika tarehe, nyakati, nambari, pesa, vipimo na ukubwa wa karatasi jinsi eneo lingine linavyofanya (Kiingereza chenye tarehe za Ulaya na saa ya saa 24, kwa mfano), chagua eneo chini ya _Mipangilio > Eneo > Miundo_, ambapo kila chaguo huonyesha sampuli, au endesha `omarchy region formats <code>` (`omarchy region formats list` huonyesha misimbo). _Sawa na lugha_ hurudi kwenye miundo ya lugha yenyewe. Kama kubadilisha lugha, hufikia programu unazofungua baada ya hapo.

Omarchy huja katika matoleo mawili. Toleo la China lina vioo vya China vya Omarchy, na programu zinazofanya kazi China bara badala ya zile zilizozuiwa, pamoja na hotkeys zao; toleo la kimataifa ni kila kitu kingine. Kisakinishi huchagua toleo la China kutokana na eneo la saa la China bara. Ili kubadilisha, chagua _China_ au _Global_ chini ya _Mipangilio > Eneo > Toleo_, au endesha `omarchy region set cn` au `omarchy region set global`. Huongeza programu na hotkeys za toleo hilo na kusasisha mfumo kutoka kwenye vioo vyake mara moja; zana za wasanidi programu kama vile npm, pip na Go hufuata baada ya kuwasha upya kwako kunakofuata. Kwenye mashine za ARM, vifurushi vya mfumo huendelea kuja kutoka kwenye vioo vya kimataifa, kwani vya China hubeba vifurushi vya x86 pekee hadi sasa.

### Msaada ukikwama

Ukiwa umekwama, kwa kawaida unaweza kupata mtu aliye tayari kusaidia kwenye kituo cha _#omarchy-help_ kwenye [Discord ya jumuiya](https://omarchy.org/discord).
