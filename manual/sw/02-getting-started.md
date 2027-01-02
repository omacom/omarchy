# Kusakinisha Omarchy

Kwenye Mac yenye Apple Silicon, unasakinisha kutoka macOS badala yake, bila ISO wala fimbo ya USB. Tazama [Omarchy kwa Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Kwenye mashine nyingine zinazotumika, Omarchy husakinishwa kutoka kwenye fimbo ya USB kwa sekunde chache tu kwenye mashine za kisasa zenye kasi zaidi, na kwa si zaidi ya sekunde 30 hata kwenye kompyuta ya zamani. Usakinishaji huwa umesimbwa kwa njia fiche kikamilifu kila wakati, na usakinishaji wa diski nzima hufuta kiendeshi kilichochaguliwa, kwa hivyo hakikisha umeweka nakala rudufu kabla ya kutumia kilichopo!

1. [Pakua ISO ya Omarchy](https://omarchy.org/) kwa ajili ya mashine yako (tazama [ISO ipi](#which-iso) hapa chini).
2. Iweke kwenye fimbo ya USB. Tumia [Rufus](https://rufus.ie/) kwenye Windows, [balenaEtcher](https://etcher.balena.io/) kwenye Mac, au [caligula](https://github.com/ifd3f/caligula) kwenye Linux.
3. Zima **Secure Boot** katika mipangilio yako ya UEFI (skrini ya firmware ambayo PC za zamani huiita BIOS), lakini acha **TPM 2.0** ikiwa imewashwa. Omarchy inatumia Secure Boot, lakini fimbo yenyewe ya USB bado haiwezi kuwaka ikiwa imewashwa, kwa hivyo [unaiweka](49-security.md#secure-boot) mara tu Omarchy ikiwa imesakinishwa.
4. Washa kutoka kwenye fimbo hiyo.
5. Jibu maswali ya usanidi, na uyathibitishe kama hivi:

   ![Jedwali la kisakinishi la kukagua majibu yako, likiwa na Ndiyo na "Hapana, ibadilishe" hapa chini](images/install-config.webp)

6. Chagua kiendeshi kwa ajili ya usakinishaji wako, kisha keti na uangalie onyesho la usakinishaji likiendelea.

   ![Kisakinishi kikiripoti kuwa Omarchy ilisakinishwa kwa sekunde 2.51, kikiwa na kitufe cha Washa Upya Sasa](images/install-done.webp)

Sasa uko tayari kutumia Omarchy!

Bado huja kuwa tayari kusakinisha? Bonyeza `Space` kwenye skrini ya ukaribisho ya kisakinishi ili ujaribu eneo-kazi kamili la Omarchy bila kugusa diski zako. Vifaa na viendeshi vya mashine yako huandaliwa kwa ajili ya kikao hicho, kwa hivyo unaweza kujaribu Wi-Fi, sauti, mandhari, na programu kwa kweli.

### ISO ipi

Kuna ISO tatu, kwa hivyo chagua ile inayofaa mashine yako:

- **x86** kwa PC zenye kichakataji cha Intel au AMD.
- **ARM** kwa NVIDIA DGX Spark, kompyuta ndogo za RTX Spark kutoka ASUS na Dell, na Raspberry Pi 4.
- **Snapdragon** kwa kompyuta ndogo zenye kichakataji cha Qualcomm Snapdragon.

Katika China Bara, pakua ISO za toleo la China kutoka [omarchy.cn](https://omarchy.cn/) badala yake.

### Diski nzima au dual boot

Kisakinishi kinatoa aina mbili za usakinishaji:

- **Usakinishaji wa diski nzima** huchukua kiendeshi kizima na kukifuta.
- **Usakinishaji wa nafasi tupu** huweka Omarchy katika nafasi ambayo haijatengwa kwenye kiendeshi. Hiyo ndiyo njia ya kuwasha mifumo miwili pamoja na Windows au OS nyingine. Utahitaji kuzima BitLocker kwenye Windows kwanza. Tazama [usakinishaji wa dual boot](04-dual-boot-install.md).

### Tumia kibodi yenye waya au ya 2.4ghz!

Usimbaji fiche wa diski nzima hautakuruhusu kuingiza nenosiri kutoka kwenye kibodi ya Bluetooth wakati wa kuwasha, kama vile huwezi kutumia kibodi ya Bluetooth kuingia BIOS kwenye PC. Utahitaji kibodi inayotumia dongle ya 2.4ghz au kebo (ambayo ni nzuri zaidi kwa upande wa ucheleweshaji hata hivyo!). Mimi binafsi ninaiipenda sana [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Kusakinisha kwa ajili ya mmiliki mwingine

Ikiwa unaandaa mashine kwa ajili ya mtu mwingine (mwanafamilia, mfanyakazi mpya, mnunuzi), hupaswi kujibu maswali ya kibinafsi kwa niaba yao. Bonyeza `Ctrl + C` kwenye skrini ya kwanza kabisa ya kisakinishi (uchaguzi wa kibodi), na Omarchy itajitolea kuandaa mashine kwa ajili ya mmiliki mwingine badala yake.

Mfumo husakinishwa mara moja, lakini usanidi wote wa kibinafsi (mpangilio wa kibodi, jina la mtumiaji, nenosiri) huahirishwa hadi mashine iwake kwa mara ya kwanza. Kiendeshi bado kimesimbwa kwa njia fiche, na nenosiri ambalo mmiliki mpya huchagua kwenye kuwasha huko kwa kwanza huwa pia nenosiri la usimbaji fiche.

Mashine ambayo tayari umekuwa ukiitumia inaweza pia kukabidhiwa bila kusakinisha upya. Tazama [kuweka upya kompyuta](49-security.md).

### Usakinishaji usiohitaji uangalizi

ISO inaweza pia kusakinishwa yenyewe kabisa, bila kibodi na bila kisogezi, inapopewa usanidi wake kwenye kiendeshi cha pili. Hiyo ndiyo njia ya kuchukulia Omarchy kama taswira ya msingi kwa ajili ya VM na mashine za kundi kubwa. Tazama [usakinishaji usiohitaji uangalizi](06-unattended-installs.md).

### Usimbaji fiche

Hakuna chaguo la kusakinisha bila usimbaji fiche. Ni chaguo salama na la kuwajibika kwa kompyuta yoyote ambayo inaweza kupotea au kuibwa. Hutaki mtu yeyote anayeweza kufikia vifaa vyako aweze kupata data yako!

Kwa mashine ambayo inapaswa kuwaka bila mtu yeyote wa kuchapa nenosiri la diski, kama mashine ya mbali au ambayo umeikabidhi kwa agent, washa [Kuingia bila nenosiri](49-security.md#passwordless-login) badala yake.

### Msaada ukikwama

Ukikwama, kwa kawaida unaweza kumpata mtu aliye tayari kusaidia katika chaneli ya _#omarchy-help_ kwenye [Discord ya jamii](https://omarchy.org/discord).
