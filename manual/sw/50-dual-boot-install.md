# Usakinishaji wa Dual Boot

Unaweza kusakinisha Omarchy kwenye kizigeu kimoja pamoja na Windows au usakinishaji mwingine.

Njia hii ya usakinishaji bado husimba kizigeu kwa LUKS, kwa hivyo kwa vitendo haina tofauti na usakinishaji wa diski nzima na inahitaji tu nafasi tupu ipatikane kwenye diski.

## Kutengeneza Nafasi kwenye Windows

Ili kusakinisha pamoja na Windows, andika `disk management` kwenye menyu ya mwanzo na uchague chaguo la **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Ikiwa Windows inatumia BitLocker, [izime](#bitlocker) kwanza. Kisha bofya kulia kizigeu na uchague **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Weka kiasi unachotaka kupunguza ujazo. Kumbuka kwamba hii itakuwa saizi ya usakinishaji wako wa Omarchy wa baadaye ikijumuisha kizigeu cha kuwasha.

 ![dual-boot-3](images/dual-boot-3.webp)

Ukimaliza, unapaswa kuona kitu kama hiki ambapo sehemu ya 50GB ndipo tutasakinisha Omarchy katika mfano huu.

 ![dual-boot-4](images/dual-boot-4.webp)

## Kusakinisha Omarchy

Mchakato wa kusakinisha Omarchy kwa vitendo ni sawa na wa kawaida. Baada ya kuchagua diski yako, utapewa chaguo la **Free space install**. Chagua chaguo hilo ili kuzuia kufuta diski nzima.

 ![dual-boot-5](images/dual-boot-5.webp)

Thibitisha kwamba kila kitu kinaonekana sawa na usubiri usakinishaji umalizike kama kawaida.
 ![dual-boot-6](images/dual-boot-6.webp)

## Kuchagua OS yako wakati wa kuwasha

Endesha `omarchy-boot-backend` ili kuona menyu gani ya kuwasha unayo:

- **`systemd-boot`:** Windows huonekana kwenye menyu yenyewe. Ikiwa menyu haionekani, shikilia `Space` wakati kompyuta inawasha. Ikiwa Windows haijaorodheshwa, chagua Windows Boot Manager kutoka kwenye menyu ya kuwasha ya kompyuta yako badala yake.
- **`limine`:** Endesha `limine-scan` ili kuongeza Windows kwenye menyu. Bonyeza kitufe chochote mara tu Limine inapoanza ili kufungua menyu.

## BitLocker

Kisakinishaji husimama ikiwa diski bado inatumia BitLocker. Katika Windows, zima BitLocker kwa kila kiendeshi kwenye diski hiyo katika **Control Panel > BitLocker Drive Encryption**, au zima **Settings > Privacy & security > Device encryption**. Subiri hadi imalize kusimbua kabla ya kupunguza ujazo. Kusitisha BitLocker hakutoshi.

 ![dual-boot-7](images/dual-boot-7.webp)

Ukiwasha BitLocker tena baadaye, washa Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako badala ya ya Omarchy. Ikiwashwa kutoka kwenye menyu ya Omarchy, Windows huomba ufunguo wake wa kurejesha wa BitLocker. Na [sitisha BitLocker](48-security.md#windows-and-bitlocker) kabla ya kusanidi Secure Boot.

## Kusakinisha Upya Windows

Ikiwa kompyuta hii ilikuja na Windows, ufunguo wake wa bidhaa umehifadhiwa kwenye firmware. Endesha `omarchy windows key` ili kuuchapisha, ili uweze kuamilisha Windows tena ukiisakinisha upya kwenye mashine hii.
