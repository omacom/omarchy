# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu siz _Haqiqiy Dunyo_da _Haqiqiy Ish_ni bajarish uchun ishlata oladigan operatsion tizim bo'lishi uchun mo'ljallangan. Bu yerda noutbukni yo'qotish xavfsizlik bo'yicha favqulodda holatga olib kelmaydi. Shuning uchun biz quyidagilarni qilamiz:

1. *Butun diskni shifrlash doim yoqiq*: Bu ma'lumotlaringizning jismoniy himoyasini ta'minlashdagi eng muhim qadam. Agar kompyuteringiz yo'qolsa yoki o'g'irlansa, ma'lumotlar standart LUKS (Linux Unified Key Setup) yordamida to'liq shifrlangan bo'ladi.
2. *Firewall sukut bo'yicha yoqilgan*: Kiruvchi barcha trafik sukut bo'yicha bloklanadi, bir nechta istisnolar bundan mustasno: [LocalSend](https://localsend.org/) uchun 53317-port; kompyuterning Docker bridge manzilidagi (172.17.0.1) o'z resolveriga DNS so'rovlari — ular Docker o'z konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi; hamda multicast DNS (5353-port), bu tarmog'ingizdagi printerlar va boshqa qurilmalarning bir-birini topishiga imkon beradi, shuningdek u yerda kompyuteringiz nomini e'lon qiladi. Bularga qo'shimcha ravishda, firewall ping, routeringizdan manzil olish (DHCP) va UPnP discovery uchun UFWning standart ruxsatlarini saqlab qoladi. Hatto ssh ham uni _Sozlash > Xavfsizlik > SSHD_ orqali yoqmaguningizcha o'chiq bo'ladi; bu SSH kalitingizga ruxsat beradi, parol bilan kirishlarni o'chiradi va faqat shundan keyingina 22-portni ochadi (brute force hujumlariga qarshi tezlik cheklovi bilan). Biz hatto konteynerlaringiz tasodifan dunyoga ochilib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanib Docker kirishini ham qulflab qo'yamiz.
3. *Arch doim eng so'nggi yangilanishlarga ega*: Omarchy asoslangan bazaviy distro — Arch — rolling distribution hisoblanadi. Bu shuni anglatadiki, istalgan paketda aniqlangan va tuzatilgan har qanday xavfsizlik zaifligi `omarchy-update` yordamida o'rnatish uchun tezda mavjud bo'ladi. Shu tariqa siz doim hamma narsaning eng so'nggi, eng xavfsiz versiyalarini ishlatasiz.
4. *Omarchy o'z paketlari va mirrorini yuritadi*: Omarchy sukut bo'yicha faqat Archning o'z core/extra/multilib repozitoriyalaridagi (ARM mashinalarida Arch Linux ARMning) paketlariga va o'zining Omarchy Package Repositorysiga tayanadi. Siz dasturlarni bevosita AURdan o'rnatishingiz mumkin, lekin bazaviy o'rnatish bunday qilmaydi — faqat uchinchi tomon brauzerlari kabi bir nechta ixtiyoriy o'rnatishlar AURdan oladi.
5. *Cloudflare bizni DDoSdan himoya qiladi*: Omarchy tarqatish infratuzilmasi — ISOlar, Omarchy paketlari, Arch mirrori — Cloudflarning qudratli DDoS qalqoni ortida himoyalangan va ularning CDNida joylashtirilgan. Bu a'lo darajadagi mavjudlikni ta'minlaydi.

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda sizda ikkita parol bo'ladi: biri yuklanishda diskni ochadigan parol, ikkinchisi esa tizimga kirish va `sudo` uchun ishlatadigan parolingiz. Dastlabki sozlash ularni bir xil qiladi. Omarchy menyusidagi _Yangilash > Parol_ ikkalasini ham bir vaqtda o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi: u joriy disk parolini, keyin yangi parolni so'raydi, disk parolini o'zgartiradi va keyin kirish parolingizni ham shunga mos qilib belgilaydi. Disk shifrlashsiz u faqat kirish parolingizni o'zgartiradi. Agar o'zgartirish uzilib qolsa, _Yangilash > Parol_ni yana ishga tushiring: u hozir diskni ochadigan parolni so'raydi, o'zgartirishni yakunlaydi va kirish parolingizni ham o'shanga belgilaydi. Boshqa shifrlangan diskning parolini o'zgartirish uchun terminalda `omarchy-drive-password`ni ishga tushiring.

## O'zingiz ishlatgan mashinani boshqaga berish

Agar mashinangizni boshqa birovga berayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _O'chirish > Zavod holatiga qaytarish_ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa disk shifrlash parolingizni kiriting va qayta yuklang. Bu har bir foydalanuvchi hisobini va `/home`dagi hamma narsani o'chirib tashlaydi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgarishlaringizni tashlab yuboradi, shuningdek mashina identifikatorini — tarmoq ulanishlari, host kalitlari va hammasini tozalaydi. Qayta yuklanganda birinchi yuklashdagi sozlash ustasi chiqadi, u yangi egasi o'z ismini va parolini kiritishi uchun tayyor bo'ladi, bu parol, agar disk shifrlangan bo'lsa, diskni ham ochadi.

Bu o'rnatuvchi oladigan bazaviy snapshotni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISOdan o'rnatilgan mashinalarda mavjud. Shifrlashsiz o'rnatilgan diskda esa, eski o'rnatuvchilar bunga ruxsat berganidek, qaytarish xavfsiz o'chirish emas, balki oddiy o'chirish bo'ladi, shuning uchun ma'lumotlar nozik bo'lgan bo'lsa, uning o'rniga toza o'rnatish qiling. Agar Secure Bootni yoqqan bo'lsangiz, qaytarishdan oldin [uni o'chiring](#turn-off-secure-boot). Secure Boot uchun systemd-bootga ko'chirilgan mashina o'zining asl boot loaderiga qaytadi, shuning uchun uning keyingi egasi Secure Bootni boshidan sozlaydi.

## Parolsiz sudo

Ba'zan `sudo` so'rashni to'xtatishini xohlaysiz, bu ko'pincha AI agent siz uchun uzoq davom etadigan tizim ishini bajarayotganda kerak bo'ladi. _Sozlash > Xavfsizlik > Parolsiz Sudo_ kirishga qancha vaqt ruxsat berishni so'raydi: **15 daqiqa**, **1 soat**, **1 kun** yoki **Doimiy**. Kirish faol bo'lganda boshqa menyu paneli indikatorlari yonida qizil ogohlantirish belgisi paydo bo'ladi. Kirishni o'chirish uchun uni bosing yoki buyruqni yana ishga tushiring. Shuningdek, `omarchy-sudo-passwordless 30` bilan o'zingizning daqiqalar soningizni (1 dan 1440 gacha) berishingiz yoki `omarchy-sudo-passwordless permanent`dan foydalanishingiz mumkin.

Vaqtli kirish avtomatik ravishda tugaydi, shu jumladan muddatdan o'tib ketgan uyqudan uyg'ongandan keyin darhol. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy kirish qayta yuklanishlardan keyin ham saqlanib qoladi va siz uni o'chirmaguningizcha yoqilgan bo'lib qoladi.

Omarchyning settings paketini yangilash yoki o'chirish, uning amal qilish muddatini qo'llab-quvvatlashi o'zgarishidan oldin har qanday vaqtinchalik ruxsatni tugatadi. Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, boshqa ruxsatni yoqishga urinishdan oldin uni hal qiling; xato parolsiz kirish faol emas degani emas.

Bu masalada ko'zingiz ochiq bo'lsin: u yoqiq bo'lganda, sizning foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida istalgan ishni qila oladi. Aynan shu uning butun mohiyati va aynan shu uning butun xavfi hamdir.

## Parolsiz kirish

Ba'zi mashinalar disk parolini yozadigan hech kim yo'q holda ishga tushishi kerak: uzoqdagi mashina, uy serveri yoki agentga bergan mashinangiz. _Sozlash > Xavfsizlik > Parolsiz Kirish_ diskni ochadigan kalitni boot imageda joylashtiradi, shuning uchun mashina **Keyingi yuklanish**, **Keyingi 3 yuklanish** yoki **Doim** uchun to'g'ridan-to'g'ri ish stolingizga yuklanadi. Uyqudan uyg'onish ham parolingizni so'rashni to'xtatadi. Uni o'chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqiq bo'lganda, shifrlash endi mashinani uni olib ketgan odamdan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing.

## Secure Boot

Secure Boot kompyuteringiz bootloader va kernelni ishga tushirishdan oldin ularning imzolanganligini tekshirishini ta'minlaydi. Ba'zi o'yinlarga u kerak, masalan [Fortnite](26-gaming.md#fortnite). U ko'pchilik Intel va AMD kompyuterlarida ishlaydi. U ARM mashinalarida (RTX Spark noutbuklari, DGX Spark, Snapdragon noutbuklari, Raspberry Pi), Maclarda, Steam Deckda yoki HP ZBook Ultra G3a 16da mavjud emas. ZBookga Secure Boot bilan ziddiyatga kirishadigan uyqu uchun vaqtinchalik yechim kerak.

### Boshlashdan oldin

- Agar Windowsni BitLocker bilan ham ishlatsangiz, UEFI sozlamalaringizda biror narsani o'zgartirishdan oldin [BitLockerni to'xtatib turing](#windows-and-bitlocker).
- `omarchy update`ni ishga tushiring va u so'rasa qayta yuklang.
- UEFI sozlamalaringizda **TPM 2.0**ni (ko'pincha Intel PTT yoki AMD fTPM deb ataladi) va **IOMMU**ni (Intel VT-d yoki AMD-Vi) yoqing.
- UEFI sozlamalaringiz Secure Boot kalitlarini tozalashingizga imkon berishi kerak. Ba'zi noutbuklar, masalan ko'plab Razer Bladelar, bunga imkon bermaydi va hali Secure Bootdan foydalana olmaydi.
- Eng oson yo'li — Omarchy menyusidagi (`Super + Space`) _Sozlash > Xavfsizlik > Secure Boot_, u quyidagi hamma narsa bo'yicha sizni olib boradi va har bir qayta yuklashdan keyin qayta ochiladi. Agar bu menyu bandi u yerda bo'lmasa, Secure Boot ushbu o'rnatishda mavjud emas.
- Avval `omarchy-boot-backend`ni ishga tushiring. Agar u `limine` desa, menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Bootga kerak bo'lgan boot loader — systemd-bootga ko'chiradi. Bu ikkita qayta yuklashni talab qiladi va uni bekor qilib bo'lmaydi. Ko'chirish eski snapshotlaringizni o'chiradi va Windows yuklash menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z yuklash menyusi Windowsni ishga tushira olishiga ishonch hosil qiling.
- Secure Boot yoqiq bo'lganda hibernation ishlamaydi va ba'zi eski snapshotlarni tiklab bo'lmaydi.

### Secure Bootni yoqish

1. Kompyuteringiz tayyorligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating (qarang [Muammolarni bartaraf etish](#troubleshooting)) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Bootni sozlagan va uning kalitlarini saqlagan bo'lsangiz yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o'ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to'xtang va o'sha kalitlarni boshqaradigan odam bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko'rsatilganidek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchyga qaytib, Secure Bootni yoqing va qayta yuklang:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Ko'pchilik kompyuterlar bundan keyin Secure Bootni o'zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida, shuningdek **OS Type**ni **Windows UEFI Mode**ga belgilang.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLockerni to'xtatib turgan bo'lsangiz, Windowsga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**Barcha** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys** yoki **Reset BIOS Defaults**ni tanlamang. Menyu nomlari modellarga qarab farq qiladi, shuning uchun uni topa olmasangiz kompyuteringiz qo'llanmasini tekshiring.

| Brend | Uni qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**ni yoqing, keyin **Delete All Keys**. Custom Modeni yoqilgan holda qoldiring. Agar bundan keyin grafik kartali desktopda ishga tushirishda ekran qora bo'lib qolsa, monitorni uning o'rniga anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**ni **Custom**ga belgilang, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**ni **Custom**ga belgilang, **Provision Factory Default Keys**ni o'chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**ni **Custom**ga belgilang, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving**ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**ni **Custom**ga belgilang, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**ni yoqilgan holda qoldiring. |

### Windows va BitLocker

Agar Windowsni BitLocker bilan ham ishlatsangiz, 48 xonali recovery keyni ushbu kompyuterdan boshqa joyda saqlang. Har qanday UEFI sozlamalarini o'zgartirishdan oldin, Windowsda administrator sifatida terminal oching va quyidagini ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLockerni qayta yoqishga tayyor bo'lganingizda, Windowsni kompyuteringizning o'z yuklash menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootni o'chirish

1. Agar Windowsni BitLocker bilan ishlatsangiz, avval [uni to'xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot**ni **Disabled**ga belgilang.
3. Omarchyga qaytib, quyidagini ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLockerni to'xtatib turgan bo'lsangiz, Windowsga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Yechim |
|---|---|
| Tekshiruv DKMS modullarini tilga oladi | Secure Boot kompyuteringiz o'zi qurgan drayverlarni yuklay olmaydi. U nomlagan `-dkms` paketini va uning `/var/lib/dkms`dagi qolgan papkasini olib tashlang yoki uni Omarchyning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers`ni ishga tushiring. Imzolangan drayverlarga `linux-omarchy` sizning yagona kernelingiz bo'lishi va yangilanishlardan ushlab qolinmasligi kerak. |
| TPM 2.0 yo'q | UEFI sozlamalaringizda **TPM 2.0**ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256**ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi**ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild`ni ishga tushiring va qayta yuklang. |
| Ro'yxatga olish paytida `immutable` kalit xatosi | Firmwareingiz faqat bitta kalitni tozalagan bo'lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo'lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot**ni yoqing. ASUS platalarida, shuningdek **OS Type**ni **Windows UEFI Mode**ga belgilang. |
| `extra signature` xatosi | `sbctl sign` kabi boshqa vosita Omarchyning boot fayllarini qayta imzolagan. `sudo omarchy boot secure status`ni ishga tushiring va `sbctl tracking` qatorida ko'rsatilgan har bir yo'l uchun `sudo sbctl remove-file <path>`dan foydalaning. Agar xato kernelni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u loaderni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed`ni ishga tushiring. Keyin `sudo omarchy-boot-rebuild`ni ishga tushiring. Omarchy fayllarida `sbctl sign`dan foydalanmang. |
| Factory reset yoki snapshot restore ishga tushishdan bosh tortadi | Avval [Secure Bootni o'chiring](#turn-off-secure-boot). |

## Imzolash kalitlari

Barcha ISO imzolari va Omarchy repo paketi uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org saytida tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketida ham bu bor va har qanday ehtimoliy yangilanishlarni muammosiz tarqatish uchun ishlatiladi.

Siz har qanday ISO relizining imzosini uning URLiga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Xitoy nashrining ISOlari uning o'rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
