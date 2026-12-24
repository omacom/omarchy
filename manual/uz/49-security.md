# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu siz _Haqiqiy dunyo_da _Haqiqiy ish_ni bajarish uchun ishlata oladigan operatsion tizim bo‘lishi mo‘ljallangan bo‘lib, unda noutbukni yo‘qotish xavfsizlik favqulodda holatiga olib kela olmaydi. O‘rnatilgan zahoti, siz tomondan hech narsa sozlanmasdan:

- **Joriy Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U Linuxning standart disk shifrlashi bo‘lgan LUKS dan foydalanadi. Kompyuteringiz yo‘qolsa yoki o‘g‘irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o‘rnatishlar shifrlashsiz sozlangan bo‘lishi mumkin.
- **Xavfsizlik devori yoqilgan.** Barcha kiruvchi trafik uy tarmog‘iga kerak bo‘lgan ozgina narsadan tashqari bloklangan. [xavfsizlik devori](#the-firewall) ga qarang.
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Arch, Omarchy asoslangan distributiv, rolling distributivdir, shuning uchun har qanday zaiflik uchun tuzatish paketlangan zahoti mavjud bo‘ladi. `omarchy update` ni ishga tushiring va u sizda bo‘ladi.
- **Dasturiy ta’minotingiz qisqa manbalar ro‘yxatidan keladi.** [dasturiy ta’minotingiz qayerdan kelishi](#where-your-software-comes-from) ga qarang.

Ushbu bobning qolgan qismi siz o‘zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so‘rashi, mashinani qanday topshirish va Secure Boot. Barmoq izi va FIDO2 orqali kirish uchun [apparat autentifikatsiyasi](38-hardware-authentication.md) ga qarang.

## Parollaringizni o‘zgartirish

Shifrlangan o‘rnatishda ikkita parol bo‘ladi: biri yuklanishda drayvni qulfdan chiqaradi, ikkinchisi kirish va `sudo` uchun. Sozlash ularni bir xil qiladi va Omarchy menyusidagi (`Super + Space`) _Update > Password_ ikkalasini birgalikda o‘zgartiradi, shuning uchun ular bir xil bo‘lib qoladi. U joriy drayv parolini, keyin yangi parolni so‘raydi, drayvnikini o‘zgartiradi, so‘ngra kirish parolingizni ham shunga moslab qo‘yadi.

- Drayv shifrlashi bo‘lmagan mashinada u faqat kirish parolingizni o‘zgartiradi.
- Agar o‘zgartirish to‘xtab qolsa, _Update > Password_ ni yana ishga tushiring. U hozir drayvni qulfdan chiqaradigan parolni so‘raydi, o‘zgartirishni tugatadi va kirish parolingizni ham shunga o‘rnatadi.
- Boshqa shifrlangan drayvning parolini o‘zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba’zan `sudo` so‘rashni to‘xtatishini xohlaysiz, ko‘pincha AI agent siz uchun uzoq davom etadigan tizim ishini bajarayotganda. _Setup > Security > Passwordless Sudo_ buni yoqadi va u qayta yuklanishlarda ham siz o‘chirguningizcha yoqilgan qoladi. Qizil ogohlantirish belgisi butun vaqt davomida yuqori paneldagi boshqa ko‘rsatkichlar yonida turadi. Parolsiz sudoni o‘chirish uchun unga bosing yoki buyruqni yana ishga tushiring. Terminaldan bu `omarchy security passwordless sudo` dir.

Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz sudo o‘chirilganini anglatmaydi.

Bunga ochiq ko‘z bilan qarang: u yoqilgan paytda, sizning foydalanuvchingiz sifatida ishlaydigan har qanday narsa so‘ralmasdan root sifatida har qanday ishni qila oladi. Maqsad ham shu, xavf ham shu.

## Disk qulfi

TPM 2.0 xavfsizlik chipiga ega kompyuterda _Setup > Security > Disk Lock_ shifrlangan diskingizni ushbu kompyuterga bog‘laydi. Siz ishga tushirishda hali ham xuddi shu disk parolini kiritasiz, lekin u faqat chip bilan birgalikda ishlaydi, shuning uchun kimdir diskni chiqarib olsa yoki undan nusxa ko‘chirsa, uni faqat parol bilan ocha olmaydi. Yangi o‘rnatish odatda kompyuter qo‘llab-quvvatlasa buni o‘zi yoqadi, lekin siz o‘zingiz tayyorlagan shifrlangan diskda uni o‘chiq qoldiradi.

Uni yoqish sizga tiklash kalitini beradi, diskda allaqachon bittasi bo‘lmasa. Uni parol menejeringizda saqlang: chip hech qachon tiklansa yoki almashtirilsa, u diskni ochadi. Uni o‘chirish uchun Disk Lock ni yana tanlang, diskni boshqa kompyuterga ko‘chirishdan yoki anakartni almashtirishdan oldin shunday qilishingiz kerak. Terminalda `omarchy security tpm` xuddi shuni qiladi.

## Parolsiz kirish

Ba’zi mashinalar disk parolini kiritadigan hech kim bo‘lmasdan ishga tushishi kerak: uzoqdagi mashina, uy serveri yoki siz agentga topshirgan mashina. _Setup > Security > Passwordless Login_ diskni qulfdan chiqaradigan kalitni yuklash tasviriga joylaydi, shuning uchun mashina to‘g‘ridan-to‘g‘ri ish stolingizga yuklanadi. Uyqudan uyg‘onish ham parolingizni so‘rashni to‘xtatadi. U yuqori paneldagi qizil ogohlantirish belgisi bilan, siz o‘sha belgiga bosguningizcha yoki uni o‘chirish uchun yana ishga tushirguningizcha yoqilgan qoladi, bu kalitni diskdan olib tashlaydi.

U yoqilgan paytda, shifrlash endi mashinani uni olib ketgan odamdan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat sizga kerak bo‘lgan vaqtgacha yoqing. (Bunday mashinalarni qo‘lsiz o‘rnatish uchun [qarovsiz o‘rnatishlar](06-unattended-installs.md) ga qarang.)

## SSH kalitlari

TPM ga, 2016-yildan beri ko‘pchilik noutbuklarga o‘rnatilgan xavfsizlik chipiga ega har bir kompyuter o‘sha chipga bog‘langan o‘z SSH kalitiga ega bo‘lishi mumkin. Hech qachon hech qanday sir kompyuterlaringiz orasida ko‘chirilmaydi va noutbukni yo‘qotish bitta kalitni olib tashlashni anglatadi. Ushbu kompyuterning ochiq kalitini ko‘rish uchun `omarchy security ssh key` ni ishga tushiring. Birinchi marta u bittasini yaratadi.

Kalit parol iborasisiz yoki so‘rovsiz ishlaydi va uning fayli boshqa har qanday mashinada foydasiz, shuning uchun uni ko‘chirib olib, boshqa joyda ishlatib bo‘lmaydi. Siz sifatida ushbu kompyuterda ishlaydigan dastur u ishlayotgan paytda hali ham undan foydalanishi mumkin. TPM kalitlari Ed25519 emas, ECDSA dir, GitHub ham, OpenSSH ham buni qabul qiladi.

Apple Silicon Mac kabi TPM siz kompyuter Omarchy dan kalit olmaydi. Parol iborasi bilan o‘zingiznikini olib keling.

Kalitni kompyuterlaringiz orasida ishlatish uchun SSH menyusida Publish va Revoke ni ko‘rsatish uchun `gh auth login` bilan kiring.

1. Har bir kompyuterda _Setup > Security > SSH > Publish SSH Key to GitHub_ ni tanlang yoki `omarchy security ssh publish` ni ishga tushiring. Agar hali bittasi bo‘lmasa, u kalitni yaratadi, undan nusxa ko‘chiradi va uni qo‘shish uchun GitHub sahifasini ochadi. Ularni bir-biridan ajrata olishingiz uchun unga kompyuter nomi bilan sarlavha bering. Bu sizga SSH orqali `git push` qilish imkonini ham beradi.
2. Siz kirmoqchi bo‘lgan kompyuterda _Setup > Security > SSH > Allow SSH Logins_ ni tanlang va kalitlaringizni GitHub dan olishni tanlang.
3. Kompyuter qo‘shganingizda yoki uni iste’foga chiqarganingizda, siz kiradigan kompyuterlarda _Setup > Security > SSH > Sync SSH Keys from GitHub_ ni tanlang (yoki `omarchy security ssh sync` ni ishga tushiring). U shundan beri e’lon qilingan kalitlarni qo‘shadi va siz GitHub dan o‘chirgan kalitlarni olib tashlaydi. Siz qo‘lda qo‘shgan kalitlar tegilmay qoladi. Har bir hisob uning GitHub hisob ID siga biriktirilgan, shuning uchun agar boshqa birov hech qachon foydalanuvchi nomingizni egallab olsa, sinxronlash ularning kalitlarini kiritishdan ko‘ra rad etadi. O‘z hisobingiz nomini o‘zgartirgandan keyin yangi nomni sinxronlang.

Kompyuterni iste’foga chiqarish yoki yo‘qotgan kompyuteringizni uzib qo‘yish uchun _Setup > Security > SSH > Revoke SSH Key on GitHub_ ni tanlang (yoki `omarchy security ssh revoke` ni ishga tushiring). U GitHub dagi kalitlaringiz sahifasini ochadi va ushbu kompyuterning barmoq izini ko‘rsatadi, shuning uchun siz to‘g‘risini o‘chirishingiz mumkin, keyin 3-qadamdagidek sinxronlang. Agar GitHub hisobingizdagi oxirgi kalitni o‘chirsangiz, sinxronlash sizni qulflab qo‘yishdan ko‘ra rad etadi, shuning uchun uning `github:` qatorini `~/.ssh/authorized_keys` dan qo‘lda olib tashlang.

Agar sinxronlangan hisobdagi har bir kalitda allaqachon mahalliy SSH cheklovlari bo‘lsa, sinxronlash uning GitHub hisob ID sini `~/.ssh/authorized_keys` dagi `# omarchy-ssh-sync` izohida yozib qo‘yadi. Cheklangan kalitlaringizni saqlab qolgan holda sinxronlashni to‘xtatish uchun o‘sha izohni olib tashlang.

GitHub u bilan bir yil davomida ishlatilmagan kalitlarni olib tashlaydi. Faqat boshqa kompyuterlaringizga kiradigan kompyuter shu tarzda tushib qoladi va keyingi sinxronlash uning kirishini olib tashlaydi.

## SSH agenti

TPM ga ega kompyuterda Omarchy o‘rnatilgan zahoti SSH agentini ishga tushiradi: ushbu kompyuterning kalitini saqlaydigan TPM agenti. Siz `ssh-add` bilan qo‘shadigan boshqa kalitlar uning orqasida OpenSSH ning o‘z agentiga o‘tadi, shuning uchun bitta agent ikkalasiga ham xizmat qiladi va siz kalitning parol iborasini har bir kirishda bir marta kiritasiz.

Agar siz oldin eski gcr agentini sozlagan bo‘lsangiz, Omarchy uni tegmasdan qoldirdi. O‘tish uchun _Setup > Security > SSH > Switch SSH to TPM_ ni tanlang, keyin chiqing va qayta kiring. U ushbu kompyuterning kalitini yaratadi va agar `~/.ssh/config` ssh ni gcr ga yuborsa, u o‘sha qatorni TPM agentiga yo‘naltiradi va eski faylni `~/.ssh/config.bak` sifatida saqlaydi. gcr kalitlar halqangizdan qulfdan chiqaradigan kalitni qulfdan chiqarish uchun har bir kirishdan keyin `ssh-add path/to/private-key` ni ishga tushiring.

Agar siz SSH uchun 1Password dan foydalansangiz, uning `~/.ssh/config` dagi `IdentityAgent` qatori ssh ni ushbu kompyuterning kalitidan o‘tkazib yuboradi va `omarchy security ssh key` shunday deydi. TPM kalitidan foydalanish uchun o‘sha qatorni olib tashlang yoki ikkalasini ham saqlang: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` TPM agentiga 1Password kalitlariga ham yetishiga qanday ruxsat berishni ko‘rsatadi.

## Xavfsizlik devori

Xavfsizlik devori sukut bo‘yicha yoqilgan va bir nechta istisnolardan tashqari barcha kiruvchi trafikni bloklaydi:

| Kirishga ruxsat berilgan | Sababi |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (port 5353) | Printerlar va tarmog‘ingizdagi boshqa qurilmalarga bir-birini topish imkonini beradi. U u yerda kompyuteringiz nomini ham e’lon qiladi. |
| Ping, DHCP va UPnP aniqlash | UFW ning standart ruxsatlari, jumladan routeringizdan manzil olish |
| Docker konteynerlaridan DNS so‘rovlari | Faqat Docker ko‘prigi manzili (172.17.0.1) da, kompyuterning o‘z resolverida, Docker konteynerlariga beradigan shaxsiy manzil diapazonlaridan qabul qilinadi |

Ochiq bo‘lishini kutishingiz mumkin bo‘lgan yana ikkita narsa qulflangan:

- **SSH o‘chirilgan**, siz uni _Setup > Security > SSH > Allow SSH Logins_ orqali yoqguningizcha, bu sizning SSH kalitingizga avtorizatsiya beradi, parol bilan kirishni o‘chiradi va shundan keyingina 22-portni ochadi (qo‘pol kuchga qarshi tezlik cheklangan). Xuddi shu menyudagi _Stop SSH Logins_ uni yana o‘chiradi.
- **Docker tasodifan portlarni dunyoga ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo‘lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta’minotingiz qayerdan keladi

Sukut bo‘yicha, Omarchy faqat Arch ning o‘z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM nikidagi) paketlarga va o‘zining Omarchy Package Repository siga tayanadi. Siz AUR dan dasturiy ta’minot o‘rnatishingiz mumkin, lekin asosiy o‘rnatish buni qilmaydi. Faqat bir nechta ixtiyoriy o‘rnatishlar, masalan uchinchi tomon brauzerlari, AUR dan oladi.

Omarchy ning tarqatish infratuzilmasi (ISO lar, Omarchy paketlari, Arch mirrori) Cloudflare ning CDN ida, uning DDoS himoyasi orqasida joylashtirilgan, bu uni mavjud holda saqlaydi. Hammasi imzolangan, [imzo kalitlari](#signing-keys) ga qarang.

## Siz allaqachon ishlatgan mashinani topshirish

Agar mashinangizni boshqa birovga topshirayotgan bo‘lsangiz, uni qayta o‘rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so‘ralsa drayv shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o‘chiradi, o‘rnatishdan beri qilgan barcha paketlaringiz va tizim o‘zgarishlaringizni tashlab yuboradi va mashinaning identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va hammasi. Qayta ishga tushadigan narsa birinchi yuklashdagi sozlash ustasi bo‘lib, uning yangi egasi o‘z nomi va parolini kiritishga tayyor, bu agar shifrlangan bo‘lsa drayvni ham qulfdan chiqaradi.

Avval bilish kerak bo‘lgan uchta narsa:

- U o‘rnatuvchi oladigan asosiy [snapshot](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO sidan o‘rnatilgan mashinalarda mavjud.
- Zavod holatiga qaytarish xavfsiz o‘chirish emas. Shifrlanmagan drayvda u fayllaringizni o‘chiradi va shifrlanganida u u yerda bo‘lgan narsani qayta shifrlamasdan parolni o‘zgartiradi. Agar ma’lumotlar nozik bo‘lgan bo‘lsa, qayta o‘rnatish va mashinani topshirishdan oldin drayv ishlab chiqaruvchisining xavfsiz o‘chirish tartibidan foydalaning.
- Agar siz Secure Boot ni yoqqan bo‘lsangiz, qaytarishdan oldin [uni o‘chiring](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga ko‘chirilgan mashina asl yuklagichiga qaytadi, shuning uchun uning keyingi egasi Secure Boot ni boshidan sozlaydi.

## Imzo kalitlari

Har bir Omarchy ISO si va paketi imzolangan, shuning uchun siz yuklab olgan narsangiz Omarchy e’lon qilgan narsa ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` dir ([openpgp.org da tekshirish](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o‘z ichiga oladi va kelajakdagi har qanday kalit o‘zgarishi mashinangizga shunday yetib boradi.

Siz har qanday ISO relizi uchun imzoni uning URL siga `.sig` qo‘shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Xitoy nashrining ISO lari uning o‘rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringizga yuklagich (Omarchy ni ishga tushiradigan kichik dastur) va yadro ishga tushirishdan oldin imzolanganini tekshirtiradi, shuning uchun buzilgan hech narsa yuklanishda yuklana olmaydi. Sizga u kundalik foydalanish uchun kerak emas, lekin ba’zi o‘yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U ko‘pchilik Intel va AMD PC larida va TPM 2.0, ARM SMMU va imzolangan ARM64 yadrosi (`linux-omarchy-efi-signed`, masalan qo‘llab-quvvatlanadigan Snapdragon noutbuklari) bo‘lgan UEFI ARM64 mashinalarida ishlaydi. U Mac larda, Raspberry Pi da, Steam Deck da, HP ZBook Ultra G3a 16 da yoki TPM 2.0 yoki UEFI Secure Boot kalit boshqaruvi bo‘lmagan ARM mashinalarida mavjud emas. ZBook ga Secure Boot bilan zid keladigan uyqu uchun yechim kerak.

Uni sozlashning eng oson yo‘li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ bo‘lib, u sizni sozlash bo‘ylab olib boradi va har bir qayta yuklashdan keyin qayta ochiladi. Agar o‘sha menyu elementi u yerda bo‘lmasa, Secure Boot ushbu o‘rnatishda mavjud emas. Quyidagi qadamlar qo‘lda qilingan xuddi shu narsadir. MSI platalarida [Secure Boot ni yoqish](#turn-on-secure-boot) ning 4-qadamidagi firmware oldindan sozlamasini ham tekshiring.

Bir nechta qadamlar sizning UEFI sozlamalaringizda, ilgari BIOS deb atalgan firmware sozlash ekranida sodir bo‘ladi. `systemctl reboot --firmware-setup` to‘g‘ridan-to‘g‘ri unga qayta yuklanadi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan paytda hibernatsiya ishlamaydi.
- Ba’zi eski snapshot larni tiklab bo‘lmaydi.

Keyin bularning har birini tekshiring:

- **Windows BitLocker bilanmi?** UEFI sozlamalaringizda biror narsani o‘zgartirishdan oldin [BitLocker ni to‘xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va u sizdan so‘rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi bo‘lgan **TPM 2.0** ni (ko‘pincha Intel PTT yoki AMD fTPM deb ataladi) va qurilmalar xotirada nimaga yeta olishini to‘sadigan **IOMMU** ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz sizga bunga ruxsat berishi kerak. Ko‘plab Razer Blade lar kabi ba’zi noutbuklar bermaydi va hali Secure Boot dan foydalana olmaydi.
- **Hali ham MBR diskli Limine damisiz?** Omarchy Secure Boot uchun systemd-boot ga o‘tishidan oldin, EFI tizim bo‘limingizni saqlaydigan disk GPT dan foydalanishi kerak. Agar u MBR (`dos`) ni topsa, o‘tish o‘zgarishlar qilishdan oldin to‘xtaydi.
- **Qaysi yuklagich?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, siz quyidagi qadamlar o‘rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Boot ga kerak bo‘lgan yuklagich systemd-boot ga ko‘chiradi. Bu ikkita qayta yuklashni oladi va uni bekor qilib bo‘lmaydi. Ko‘chirish eski snapshot laringizni o‘chiradi va Windows yuklash menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o‘z yuklash menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyormi yoki yo‘qligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating ([Nosozliklarni tuzatish](#troubleshooting) ga qarang) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Boot ni sozlagan va uning kalitlarini saqlab qolgan bo‘lsangiz yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o‘ting. Agar siz boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to‘xtang va o‘sha kalitlarni boshqaradigan odam bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to‘xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko‘rsatilganidek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchy ga qaytib, Secure Boot kalitlarini yozib oling:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da `systemctl reboot --firmware-setup` bilan to‘g‘ridan-to‘g‘ri UEFI sozlamalariga qayta yuklang va Omarchy ni yuklashdan oldin **Secure Boot** ni **Enabled** ga o‘rnating. **Clear All Secure Boot Keys** dan keyingi birinchi yuklashda HP firmware si yangi yozilgan kalitlarni bir marta o‘chirib yuborishi mumkin (hatto to‘g‘ridan-to‘g‘ri UEFI ga kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko‘rsatsa, saqlamasdan chiqing, yana bir marta yozib oling, keyin UEFI da **Secure Boot** ni yoqing. Boshqa modellarda odatdagidek qayta yuklang.

4. Ko‘pchilik kompyuterlar bundan keyin Secure Boot ni o‘zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga o‘rnating.

   MSI platalarida, agar UEFI sozlamalaringizda **Secure Boot Preset** varianti bo‘lsa, Secure Boot avtomatik yoqilgan bo‘lsa ham, uning **Maximum Security** ga o‘rnatilganiga ishonch hosil qiling. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, uni davom ettirishdan oldin shuni qiling. **Hardware/OS Compatibility** oldindan sozlamasi imzo tekshiruvlaridan o‘ta olmaydigan yuklash komponentlariga ruxsat berishi mumkin.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**all** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys** yoki **Reset BIOS Defaults** ni tanlamang. Menyular nomlari modellar orasida farq qiladi, shuning uchun uni topa olmasangiz kompyuteringiz qo‘llanmasini tekshiring.

| Brend | Uni qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. InsydeH2O _Security_ menyusiga ega modellarda (masalan XPS 13 DX13260), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga o‘rnating, keyin _Expert Key Management_ ostida **Custom Mode** ni yoqing va **Delete all Keys** ni **YES** ga o‘rnating; qayta yuklashda ko‘rsatilgan har qanday tasdiqlash kodini qabul qiling. [Nosozliklarni tuzatish](#troubleshooting) ga qarang. Agar bundan keyin ish stolida grafik karta bilan ishga tushirishda ekran qora bo‘lib qolsa, uning o‘rniga monitorni anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba’zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, **Provision Factory Default Keys** ni o‘chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo‘q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBook da _Boot Options_): **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoqilgan holda qoldiring. |

### Windows va BitLocker

BitLocker Windows ning disk shifrlashidir va yuklash sozlamasi o‘zgarganda u tiklash kalitini talab qilishi mumkin. Shuning uchun agar siz Windows ni BitLocker bilan ham ishlatsangiz, Secure Boot ni sozlayotganingizda uni to‘xtatib turing. (Bu yerda to‘xtatib turish yetarli. Omarchy ni Windows yoniga o‘rnatish boshqacha: buning uchun BitLocker [butunlay o‘chirilgan](04-dual-boot-install.md#bitlocker) bo‘lishi kerak.)

Avval, 48 xonali tiklash kalitingizni ushbu kompyuterdan boshqa joyda saqlang. Keyin, har qanday UEFI sozlamalarini o‘zgartirishdan oldin, Windows da administrator sifatida terminalni oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo‘lganingizda, Windows ni kompyuteringizning o‘z yuklash menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o‘chirish

1. Agar siz Windows ni BitLocker bilan ishlatsangiz, avval [uni to‘xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot** ni **Disabled** ga o‘rnating.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Nosozliklarni tuzatish

| Muammo | Tuzatish |
|---|---|
| Tekshiruv DKMS modullarini eslatadi | DKMS modullari kompyuteringiz o‘zi qurgan drayverlardir va Secure Boot ularni yuklay olmaydi. U nomlagan `-dkms` paketini va `/var/lib/dkms` dagi uning qolgan papkasini olib tashlang yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlarga `linux-omarchy` sizning yagona yadrongiz bo‘lishi va yangilanishlardan ushlab qolinmasligi kerak. |
| TPM 2.0 yo‘q | UEFI sozlamalaringizda **TPM 2.0** ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo‘lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Yozib olish paytida `immutable` kalit xatosi | Firmwareingiz faqat bitta kalitni tozalagan bo‘lishi mumkin. Agar siz yangi kalitlar bilan sozlayotgan bo‘lsangiz, **all** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| Sozlash sizdan kalitlarni tozalashni so‘rashda davom etadi yoki UEFI faqat **Audit Mode** ni taklif qiladi | Ta’sirlangan Dell firmware sida barcha Secure Boot kalitlarini tozalang va UEFI da **Audit Mode** ni tanlang. XPS 13 DX13260 InsydeH2O firmware sida (_Security_ tab), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga o‘rnating, keyin _Expert Key Management_ ostida **Custom Mode** ni **Enabled** ga va **Delete all Keys** ni **YES** ga o‘rnating va qayta yuklashda ko‘rsatilgan tasdiqlash kodini qabul qiling. Firmware Audit Mode da bo‘lgan paytda Secure Boot majburlashi o‘chiq qoladi. Omarchy ni yuklang va _Setup > Security > Secure Boot_ ni oching. Agar taklif qilinsa **Re-enroll Secure Boot keys** ni tanlang, keyin **Enable Secure Boot now?** ni tasdiqlang va ustaning qayta yuklash ko‘rsatmalariga amal qiling. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga o‘rnating. |
| `extra signature` xatosi | `sbctl sign` kabi boshqa vosita Omarchy ning yuklash fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o‘tilgan har bir yo‘l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato yadroni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o‘rnating. Agar u yuklagichni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Zavod holatiga qaytarish yoki snapshot ni tiklash ishga tushishni rad etadi | Avval [Secure Boot ni o‘chiring](#turn-off-secure-boot). |
