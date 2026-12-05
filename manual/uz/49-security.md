# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu — _Haqiqiy Dunyoda_ _Haqiqiy Ish_ qilish uchun ishlata oladigan operatsion tizim bo‘lishi uchun mo‘ljallangan, bunda noutbukni yo‘qotish xavfsizlik bo‘yicha favqulodda holatga olib kelmasligi kerak. Qutidan chiqqan holda, siz hech narsa sozlashingiz shart bo‘lmasdan:

- **Hozirgi Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U Linux disk shifrlashining standarti bo‘lgan LUKS dan foydalanadi. Agar kompyuteringiz yo‘qolsa yoki o‘g‘irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o‘rnatishlar shifrlashsiz sozlangan bo‘lishi mumkin.
- **Xavfsizlik devori yoqilgan.** Uy tarmog‘iga kerak bo‘ladigan ozgina narsadan tashqari, kiruvchi trafikning hammasi bloklangan. [Xavfsizlik devori](#the-firewall) ga qarang.
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Omarchy asoslangan distributiv Arch — rolling distributiv, shuning uchun har qanday zaiflik uchun tuzatish paketlangan zahoti mavjud bo‘ladi. `omarchy update` ni ishga tushiring va u sizda bo‘ladi.
- **Dasturiy ta’minotingiz qisqa manbalar ro‘yxatidan keladi.** [Dasturiy ta’minotingiz qayerdan keladi](#where-your-software-comes-from) ga qarang.

Ushbu bobning qolgan qismi siz o‘zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so‘rashi, mashinani boshqa odamga topshirish va Secure Boot. Barmoq izi va FIDO2 orqali kirish haqida [apparat autentifikatsiyasi](38-hardware-authentication.md) ga qarang.

## Parollaringizni o‘zgartirish

Shifrlangan o‘rnatishda ikkita parol bo‘ladi: biri ishga tushishda diskni ochadi, ikkinchisi kirish va `sudo` uchun. Sozlash paytida ular bir xil qilinadi, Omarchy menyusidagi (`Super + Space`) _Update > Password_ esa ikkalasini birga o‘zgartiradi, shu sababli ular bir xilligicha qoladi. U avval hozirgi disk parolini, keyin yangi parolni so‘raydi, disk parolini o‘zgartiradi, so‘ngra kirish parolingizni ham shunga moslab qo‘yadi.

- Disk shifrlanmagan mashinada u faqat kirish parolingizni o‘zgartiradi.
- Agar o‘zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring. U hozir diskni ochadigan parolni so‘raydi, o‘zgartirishni yakunlaydi va kirish parolingizni ham shunga o‘rnatadi.
- Boshqa shifrlangan diskning parolini o‘zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba’zan `sudo` so‘rashdan to‘xtashini xohlaysiz, ko‘pincha AI agent siz uchun tizim ishining uzoq qismini bajarayotganda. _Setup > Security > Passwordless Sudo_ ruxsatni qancha muddatga berishni so‘raydi: **15 daqiqa**, **1 Soat**, **1 Kun** yoki **Doimiy**. Ruxsat faol bo‘lgan paytda yuqori paneldagi boshqa indikatorlar yonida qizil ogohlantirish belgisi paydo bo‘ladi. Ruxsatni o‘chirish uchun uni bosing yoki buyruqni yana ishga tushiring. `omarchy sudo passwordless 30` bilan o‘zingizning daqiqalar soningizni (1 dan 1440 gacha) ham berishingiz yoki `omarchy sudo passwordless permanent` dan foydalanishingiz mumkin.

Vaqtli ruxsat avtomatik tugaydi, jumladan muddat o‘tib ketgan uyqudan uyg‘ongandan keyin darhol ham. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy ruxsat qayta ishga tushishlardan keyin ham saqlanib qoladi va siz o‘chirguningizcha yoqilgan holda qoladi.

Omarchy yangilanishi vaqtli ruxsatni erta tugatishi mumkin. Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, yana urinishdan oldin uni hal qiling: xato parolsiz ruxsat o‘chirilganini anglatmaydi.

Bunga ochiq ko‘z bilan qarang: u yoqilgan paytda, sizning foydalanuvchingiz sifatida ishlayotgan har qanday narsa so‘ralmasdan root sifatida har qanday ishni qila oladi. Maqsad ham shunda, xavf ham shunda.

## Parolsiz kirish

Ba’zi mashinalar disk parolini teradigan hech kim bo‘lmagan holda ishga tushishi kerak: masofaviy mashina, uy serveri yoki agentga topshirgan mashinangiz. _Setup > Security > Passwordless Login_ diskni ochadigan kalitni ishga tushish tasviriga joylashtiradi, shu sababli mashina to‘g‘ridan-to‘g‘ri ish stolingizga ishga tushadi, **Keyingi ishga tushish**, **Keyingi 3 ta ishga tushish** yoki **Har doim** uchun. Uyqudan uyg‘onish ham parolingizni so‘rashdan to‘xtaydi. Uni o‘chirish uchun yana ishga tushiring, shunda kalit diskdan olib tashlanadi.

U yoqilgan paytda, shifrlash mashinani uni olib ketgan odamdan endi himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo‘lgan muddatga yoqing. (Bunday mashinalarni nazoratsiz o‘rnatish haqida [nazoratsiz o‘rnatishlar](06-unattended-installs.md) ga qarang.)

## SSH agent

Agar SSH kalitingizda parol iborasi bo‘lsa, har safar `ssh` yoki `git push` qilganingizda sizdan u so‘raladi. SSH agent ochilgan kalitni siz uchun ushlab turadi, shu sababli parol iborasini bir marta kiritasiz. Omarchy qutidan chiqqan holda uni ishga tushirmaydi, lekin uni yoqish bir qadamdan iborat:

1. Omarchy menyusida _Setup > Security > SSH Agent_ ni tanlang.
2. Chiqib, qayta kiring, shu sababli har bir ilova u haqida biladi.

Parol iborasi bo‘lgan kalitdan birinchi marta foydalanganingizda, dialog uni so‘raydi, uni keyring da eslab qolish imkoniyati bilan, shu sababli sizdan yana so‘ralmaydi.

Uni o‘chirish uchun _Remove > Services > SSH Agent_ ni tanlang va chiqib, qayta kiring.

Agar SSH kalitlaringiz uchun 1Password dan foydalansangiz, sizga bu kerak emas. 1Password ning o‘z agenti bor.

## Xavfsizlik devori

Xavfsizlik devori sukut bo‘yicha yoqilgan va bir nechta istisnolar bilan kiruvchi trafikning hammasini bloklaydi:

| Kirishga ruxsat berilgan | Sababi |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (port 5353) | Printerlar va tarmog‘ingizdagi boshqa qurilmalarga bir-birini topish imkonini beradi. U yerda kompyuteringiz nomini ham e’lon qiladi. |
| Ping, DHCP va UPnP discovery | UFW ning standart ruxsatlari, jumladan routeringizdan manzil olish |
| Docker konteynerlaridan DNS so‘rovlari | Faqat Docker bridge manzilida (172.17.0.1), kompyuterning o‘z resolver ida, Docker konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi |

Ochiq bo‘lishini kutishingiz mumkin bo‘lgan yana ikkita narsa qulflangan:

- **SSH o‘chirilgan**, siz uni _Setup > Security > SSHD_ orqali yoqmaguningizcha, u sizning SSH kalitingizni avtorizatsiya qiladi, parol bilan kirishlarni o‘chiradi va shundan keyingina port 22 ni ochadi (brute force ga qarshi tezlik cheklangan).
- **Docker portlarni tasodifan dunyoga ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo‘lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta’minotingiz qayerdan keladi

Sukut bo‘yicha, Omarchy faqat Arch ning o‘z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM dagi) paketlarga va o‘zining Omarchy Package Repository siga tayanadi. Dasturiy ta’minotni AUR dan o‘rnatishingiz mumkin, lekin asosiy o‘rnatish buni qilmaydi. Uchinchi tomon brauzerlari kabi faqat bir nechta ixtiyoriy o‘rnatishlar AUR dan oladi.

Omarchy ning tarqatish infratuzilmasi (ISO lar, Omarchy paketlari, Arch mirror i) Cloudflare ning CDN ida, uning DDoS himoyasi ortida joylashtirilgan, bu uni mavjud holda ushlab turadi. Hammasi imzolangan, [imzolash kalitlari](#signing-keys) ga qarang.

## Ishlatgan mashinangizni boshqa odamga topshirish

Agar mashinangizni boshqa odamga topshirayotgan bo‘lsangiz, uni qayta o‘rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so‘ralsa disk shifrlash parolingizni kiriting va qayta ishga tushiring.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o‘chirib tashlaydi, o‘rnatishdan beri qilgan barcha paketlaringiz va tizim o‘zgarishlaringizni tashlab yuboradi va mashinaning identifikatorini tozalaydi: tarmoq ulanishlari, host keys va hammasi. Qayta ishga tushganda birinchi ishga tushishdagi sozlash ustasi chiqadi, yangi egasi o‘z ismini va parolini kiritishga tayyor, bu parol agar disk shifrlangan bo‘lsa uni ham ochadi.

Avval bilish kerak bo‘lgan uchta narsa:

- U o‘rnatuvchi oladigan asosiy [snapshot](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO dan o‘rnatilgan mashinalarda mavjud.
- Factory reset xavfsiz o‘chirish emas. Shifrlanmagan diskda u fayllaringizni o‘chiradi, shifrlangan diskda esa u yerda bo‘lgan narsani qayta shifrlamasdan parolni o‘zgartiradi. Agar ma’lumotlar maxfiy bo‘lgan bo‘lsa, mashinani qayta o‘rnatish va topshirishdan oldin disk ishlab chiqaruvchisining xavfsiz o‘chirish tartibidan foydalaning.
- Agar Secure Boot ni yoqqan bo‘lsangiz, reset dan oldin [uni o‘chiring](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga ko‘chirilgan mashina asl bootloader iga qaytadi, shuning uchun keyingi egasi Secure Boot ni boshidan sozlaydi.

## Imzolash kalitlari

Har bir Omarchy ISO va paketi imzolangan, shu sababli yuklab olganingiz Omarchy e’lon qilgan narsa ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshirish](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o‘z ichiga oladi va kelajakdagi har qanday kalit o‘zgarishi mashinangizga shu orqali yetib keladi.

Har qanday ISO relizi uchun imzoni uning URL siga `.sig` qo‘shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Xitoy nashrining ISO lari buning o‘rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringizga bootloader (Omarchy ni ishga tushiradigan kichik dastur) va kernel ishga tushirilishidan oldin imzolanganini tekshirishni buyuradi, shu sababli buzilgan hech narsa ishga tushishda yuklana olmaydi. Sizga u kundalik foydalanish uchun kerak emas, lekin ba’zi o‘yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U ko‘pchilik Intel va AMD PC larda ishlaydi. U ARM mashinalarida (RTX Spark noutbuklari, DGX Spark, Snapdragon noutbuklari, Raspberry Pi), Mac larda, Steam Deck da yoki HP ZBook Ultra G3a 16 da mavjud emas. ZBook ga Secure Boot bilan ziddiyatga kirishadigan uyqu uchun vaqtinchalik yechim kerak.

Uni sozlashning eng oson yo‘li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ bo‘lib, u sizni quyidagi hamma narsa orqali olib o‘tadi va har bir qayta ishga tushishdan keyin qayta ochiladi. Agar bu menyu bandi u yerda bo‘lmasa, Secure Boot ushbu o‘rnatishda mavjud emas. Quyidagi qadamlar xuddi shu ishni qo‘lda bajarishdir.

Bir nechta qadam UEFI sozlamalaringizda, ilgari BIOS deb atalgan firmware sozlash ekranida sodir bo‘ladi. `systemctl reboot --firmware-setup` to‘g‘ridan-to‘g‘ri unga qayta ishga tushiradi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan paytda Hibernation ishlamaydi.
- Ba’zi eski snapshot larni tiklab bo‘lmaydi.

Keyin bularning har birini tekshiring:

- **BitLocker li Windows?** UEFI sozlamalaringizda biror narsani o‘zgartirishdan oldin [BitLocker ni to‘xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va so‘rasa qayta ishga tushiring.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi bo‘lgan **TPM 2.0** ni (ko‘pincha Intel PTT yoki AMD fTPM deb ataladi) va qurilmalar xotirada nimalarga kira olishini to‘sib qo‘yadigan **IOMMU** ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz sizga bunga ruxsat berishi kerak. Ba’zi noutbuklar, masalan ko‘plab Razer Blade lar, bunga ruxsat bermaydi va hali Secure Boot dan foydalana olmaydi.
- **Qaysi bootloader?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlar o‘rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Boot ga kerak bo‘lgan bootloader — systemd-boot ga ko‘chiradi. Bu ikkita qayta ishga tushirishni talab qiladi va uni qaytarib bo‘lmaydi. Ko‘chirish eski snapshot laringizni o‘chiradi va Windows ishga tushish menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o‘z ishga tushish menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyorligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating ([Muammolarni bartaraf etish](#troubleshooting) ga qarang) va tekshiruvni yana ishga tushiring.

2. Agar Omarchy Secure Boot ni allaqachon sozlagan va uning kalitlarini saqlab qolgan bo‘lsangiz yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o‘ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to‘xtang va o‘sha kalitlarni boshqaradigan odam bilan tekshiring. Ularni tozalash boshqa operatsion tizimning ishga tushishini to‘xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta ishga tushiring, quyidagi jadvalda ko‘rsatilganidek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchy ga qaytib, Secure Boot ni yoqing va qayta ishga tushiring:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Ko‘pchilik kompyuterlar bundan keyin Secure Boot ni o‘zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga o‘rnating.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, Windows ga ishga tushiring va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**Barcha** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys** yoki **Reset BIOS Defaults** ni tanlamang. Menyu nomlari modellar orasida farq qiladi, shuning uchun uni topa olmasangiz kompyuteringiz qo‘llanmasini tekshiring.

| Brend | Uni qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. Agar bundan keyin grafik kartali desktop da ishga tushishda ekran qora bo‘lib qolsa, monitorni buning o‘rniga motherboard ga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba’zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, **Provision Factory Default Keys** ni o‘chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo‘q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, keyin qayta ishga tushganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoqilgan holda qoldiring. |

### Windows va BitLocker

BitLocker Windows ning disk shifrlashi bo‘lib, ishga tushish sozlamasi o‘zgarganda tiklash kalitini talab qilishi mumkin. Shuning uchun agar Windows dan BitLocker bilan ham foydalansangiz, Secure Boot ni sozlayotganingizda uni to‘xtatib turing. (Bu yerda to‘xtatib turish yetarli. Omarchy ni Windows yoniga o‘rnatish boshqacha: buning uchun BitLocker [to‘liq o‘chirilgan](04-dual-boot-install.md#bitlocker) bo‘lishi kerak.)

Avval, 48 xonali tiklash kalitingizni ushbu kompyuterdan boshqa joyga saqlang. Keyin, har qanday UEFI sozlamalarini o‘zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo‘lganingizda, Windows ni kompyuteringizning o‘z ishga tushish menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o‘chirish

1. Agar Windows dan BitLocker bilan foydalansangiz, avval [uni to‘xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta ishga tushiring va **Secure Boot** ni **Disabled** ga o‘rnating.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, Windows ga ishga tushiring va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Yechim |
|---|---|
| Tekshiruv DKMS modullarini tilga oladi | DKMS modullari kompyuteringiz o‘zi qurgan drayverlar bo‘lib, Secure Boot ularni yuklay olmaydi. U nomlagan `-dkms` paketini va `/var/lib/dkms` dagi uning qolgan papkasini olib tashlang yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlarga `linux-omarchy` sizning yagona kernel ingiz bo‘lishi va yangilanishlardan ushlab qolinmasligi kerak. |
| TPM 2.0 yo‘q | UEFI sozlamalaringizda **TPM 2.0** ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo‘lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta ishga tushiring. |
| Ro‘yxatga olish paytida `immutable` kalit xatosi | Firmware ingiz faqat bitta kalitni tozalagan bo‘lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo‘lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| Qayta ishga tushgandan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga o‘rnating. |
| `extra signature` xatosi | `sbctl sign` kabi boshqa vosita Omarchy ning ishga tushish fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o‘tilgan har bir yo‘l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernel ni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o‘rnating. Agar u loader ni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Factory reset yoki snapshot ni tiklash ishga tushishdan bosh tortadi | Avval [Secure Boot ni o‘chiring](#turn-off-secure-boot). |
