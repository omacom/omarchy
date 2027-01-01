# Kuwasha Mara Mbili pamoja na Windows

Unaweza kusakinisha Omarchy kando ya Windows (au OS nyingine) kwenye diski moja, na kuchagua kati yavyo kompyuta inapoanza. Omarchy inahitaji tu nafasi ambayo haijatengewa, ambayo unaipata kwa kupunguza Windows. Upande wa Omarchy umesimbwa kwa njia fiche sawa kabisa na usakinishaji wa diski nzima, kwa kutumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux.

Jambo lote ni hatua nne:

1. Zima [BitLocker](#bitlocker) katika Windows, ikiwa imewashwa.
2. [Tengeneza nafasi](#making-space-on-windows) kwa kupunguza kizigeu cha Windows.
3. [Sakinisha Omarchy](#installing-omarchy) kwenye nafasi iliyo wazi.
4. [Chagua OS yako](#choosing-your-os-at-boot) wakati wa kuwasha.

Hifadhi nakala ya chochote ambacho huwezi kumudu kukipoteza kabla ya kuanza. Kubadilisha ukubwa wa vizigeu ni kazi ya kawaida, lakini bado ni upasuaji kwenye diski yako.

## BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na kisakinishi cha Omarchy husimama ikiwa diski bado inautumia. Kwa hivyo izime kwanza:

1. Katika Windows, zima BitLocker kwa kila kiendeshi kwenye diski hiyo katika **Control Panel > BitLocker Drive Encryption**, au zima **Settings > Privacy & security > Device encryption**.
2. Subiri hadi imalize kusimbua kabla ya kupunguza ujazo.

Kusimamisha BitLocker kwa muda hakutoshi hapa. (Kusimamisha kwa muda ndiko unakofanya kabla ya [kusanidi Secure Boot](49-security.md#windows-and-bitlocker), ambayo ni kazi tofauti.)

![Windows Settings huku Device encryption ikiwa imezimwa](images/dual-boot-7.webp)

## Kutengeneza Nafasi kwenye Windows

1. Andika `disk management` kwenye menyu ya Start na uchague chaguo la **Create and format hard disk partitions**.

   ![Kutafuta "disk management" kwenye menyu ya mwanzo ya Windows](images/dual-boot-1.webp)

2. Bofya kulia kizigeu cha Windows na uchague **Shrink Volume**.

   ![Kubofya kulia kizigeu cha C: katika Disk Management na kuchagua Shrink Volume](images/dual-boot-2.webp)

3. Ingiza kiasi unachotaka kupunguza ujazo nacho. Hiki ndicho kitakuwa ukubwa wa usakinishaji wako wa Omarchy wa baadaye, ikiwemo kizigeu chake cha kuwasha.

   ![Kisanduku cha Shrink chenye 51200 MB iliyoingizwa kama kiasi cha kupunguza](images/dual-boot-3.webp)

Unapomaliza, unapaswa kuona kitu kama hiki, ambapo sehemu ya 50GB ndipo Omarchy itakaposakinishwa katika mfano huu.

![Disk Management ikionyesha 50 GB ya nafasi ambayo haijatengewa baada ya kizigeu cha C:](images/dual-boot-4.webp)

## Kusakinisha Omarchy

Washa kijiti cha USB cha Omarchy na upitie kisakinishi kama katika [Kusakinisha Omarchy](02-getting-started.md). Tofauti pekee huja baada ya kuchagua diski yako: unapewa chaguo la **Free space install**. Ichague ili kuzuia kisakinishi kisifute diski nzima.

![Kisakinishi huku "Free space install (alongside existing data)" ikiwa imechaguliwa](images/dual-boot-5.webp)

Thibitisha kuwa kila kitu kinaonekana vizuri na usubiri usakinishaji umalizike kama kawaida.

![Kisakinishi kikiomba uthibitisho wa kusakinisha Omarchy katika 50 GB ya nafasi iliyo wazi](images/dual-boot-6.webp)

## Kuchagua OS yako wakati wa kuwasha

Jinsi unavyochagua kati ya Omarchy na Windows inategemea bootloader yako, programu ndogo inayoanzisha mfumo wa uendeshaji. Endesha `omarchy boot backend` ili kuona uliyo nayo:

| Inachapisha | Jinsi ya kufikia Windows |
| --- | --- |
| `systemd-boot` | Windows huonekana kwenye menyu ya kuwasha yenyewe. Ikiwa menyu haionekani, shikilia `Space` kompyuta inapoanza. Ikiwa Windows haijaorodheshwa, chagua Windows Boot Manager kutoka kwenye menyu ya kuwasha ya kompyuta yako badala yake. |
| `limine` | Endesha `limine-scan` ili kuongeza Windows kwenye menyu. Bonyeza kitufe chochote Limine inapoanza tu ili kufungua menyu. |

## Kuwasha BitLocker tena

Ukiwasha BitLocker tena baadaye, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako badala ya ile ya Omarchy. Inapoanzishwa kutoka kwenye menyu ya Omarchy, Windows huomba ufunguo wake wa kurejesha wa BitLocker.

Na ukisanidi Secure Boot baadaye, [simamisha BitLocker kwa muda](49-security.md#windows-and-bitlocker) kabla ya kufanya hivyo.

## Kusakinisha Windows upya

Ikiwa kompyuta hii ilikuja na Windows, ufunguo wake wa bidhaa umehifadhiwa katika firmware. Endesha `omarchy windows key` ili kuuchapisha, ili uweze kuamilisha Windows tena ikiwa utaisakinisha upya kwenye mashine hii.
