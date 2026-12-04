# Usakinishaji wa Dual Boot

Unaweza kusakinisha Omarchy kwenye kizigeu kimoja pamoja na Windows au usakinishaji mwingine.

Mbinu hii ya usakinishaji bado huja na usimbaji fiche wa LUKS kwa kizigeu kwa chaguo-msingi, kwa hivyo kwa vitendo haina tofauti na diski nzima na inahitaji tu nafasi tupu ipatikane kwenye diski.

## Kutengeneza Nafasi kwenye Windows

Ili kusakinisha pamoja na Windows, andika `disk management` kwenye menyu ya kuanza na uchague chaguo la **Unda na uumbize vizigeu vya diski kuu**.

 ![dual-boot-1](images/dual-boot-1.webp)

Ikiwa Windows inatumia BitLocker, [izime](#bitlocker) kwanza. Kisha bofya kulia kwenye kizigeu na uchague **Punguza Ukubwa**.

![dual-boot-2](images/dual-boot-2.webp)

 Ingiza kiasi ambacho ungependa kupunguza ukubwa huo. Kumbuka kuwa hii ndiyo itakuwa saizi ya usakinishaji wako wa baadaye wa Omarchy ikijumuisha kizigeu cha kuwasha.

 ![dual-boot-3](images/dual-boot-3.webp)

Ukimaliza, unapaswa kuona kitu kama hiki ambapo sehemu ya 50GB ndipo tutakaposakinisha Omarchy katika mfano huu.

 ![dual-boot-4](images/dual-boot-4.webp)

## Kusakinisha Omarchy

Mchakato wa kusakinisha Omarchy kwa vitendo ni sawa na wa kawaida. Baada ya kuchagua diski yako, utapewa chaguo la **Usakinishaji kwenye nafasi tupu**. Chagua chaguo hilo ili kuzuia kufutwa kwa diski nzima.

 ![dual-boot-5](images/dual-boot-5.webp)

Thibitisha kuwa kila kitu kinaonekana sawa na subiri usakinishaji umalizike kama kawaida.
 ![dual-boot-6](images/dual-boot-6.webp)

## Kuchagua OS yako wakati wa kuwasha

Endesha `omarchy-boot-backend` ili kuona ni menyu gani ya kuwasha uliyo nayo:

- **`systemd-boot`:** Windows hujitokeza kwenye menyu yenyewe. Ikiwa menyu haionekani, shikilia `Space` wakati kompyuta inaanza. Ikiwa Windows haijaorodheshwa, chagua Windows Boot Manager kutoka kwenye menyu ya kuwasha ya kompyuta yako badala yake.
- **`limine`:** Endesha `limine-scan` ili kuongeza Windows kwenye menyu. Bonyeza kitufe chochote mara tu Limine inapoanza ili kufungua menyu.

## BitLocker

Kisakinishi husimama ikiwa diski bado inatumia BitLocker. Kwenye Windows, zima BitLocker kwa kila hifadhi iliyo kwenye diski hiyo katika **Paneli ya Kudhibiti > Usimbaji Fiche wa Hifadhi wa BitLocker**, au zima **Mipangilio > Faragha na usalama > Usimbaji fiche wa kifaa**. Subiri hadi imalize kubatilisha usimbaji fiche kabla ya kupunguza ukubwa huo. Kusitisha BitLocker kwa muda hakutoshi.

 ![dual-boot-7](images/dual-boot-7.webp)

Ukiwasha BitLocker tena baadaye, [isitisha kwa muda](48-security.md#windows-and-bitlocker) kabla ya kusanidi Secure Boot.

## Kusakinisha Windows Upya

Ikiwa kompyuta hii ilikuja na Windows, ufunguo wake wa bidhaa umehifadhiwa kwenye firmware. Endesha `omarchy windows key` ili kuuchapisha, ili uweze kuamilisha Windows tena ikiwa utawahi kuisakinisha upya kwenye mashine hii.
