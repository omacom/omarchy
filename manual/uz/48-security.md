# Xavfsizlik

Omarchy xavfsizlikka juda jiddiy qaraydi. Bu siz _haqiqiy dunyo_da _haqiqiy ish_ qilish uchun ishlata oladigan operatsion tizim bo'lishi kerak. Noutbukni yo'qotish xavfsizlik bo'yicha favqulodda holatga olib kelmasligi kerak. Mana, biz nima qilamiz:

1. *To'liq disk shifrlash har doim yoqilgan*: Bu ma'lumotlaringizni jismoniy himoya qilishdagi eng muhim qadam. Agar kompyuteringiz yo'qolsa yoki o'g'irlansa, ma'lumotlar standart LUKS (Linux Unified Key Setup) yordamida to'liq shifrlangan bo'ladi.
2. *Firewall sukut bo'yicha yoqilgan*: Kiruvchi barcha trafik sukut bo'yicha bloklanadi, bir nechta istisnolar bilan: [LocalSend](https://localsend.org/) uchun 53317-port; kompyuterning Docker bridge manzilidagi (172.17.0.1) o'z resolveriga DNS so'rovlari, Docker o'z konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi; va multicast DNS (5353-port), bu tarmog'ingizdagi printerlar va boshqa qurilmalarga bir-birini topish imkonini beradi va u yerda kompyuteringiz nomini ham e'lon qiladi. Bular ustiga, firewall ping, routeringizdan manzil olish (DHCP) va UPnP discovery uchun UFW ning standart ruxsatlarini saqlab qoladi. Hatto ssh ham uni _Setup > Security > SSHD_ orqali yoqmaguningizcha o'chiq bo'ladi, bu sizning SSH kalitingizni avtorizatsiya qiladi, parol bilan kirishlarni o'chiradi va shundan keyingina 22-portni ochadi (brute force ga qarshi tezligi cheklangan). Biz hatto konteynerlaringiz tasodifan dunyoga ochilib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanib Docker ga kirishni ham cheklaymiz.
3. *Arch da har doim eng so'nggi yangilanishlar bo'ladi*: Arch, Omarchy qurilgan asosiy distro, rolling distribution hisoblanadi. Bu shuni anglatadiki, istalgan paketda aniqlangan va tuzatilgan har qanday xavfsizlik zaifligi `omarchy-update` yordamida o'rnatish uchun tezda mavjud bo'ladi. Shu tarzda siz har doim hamma narsaning eng so'nggi, eng xavfsiz versiyalarini ishlatasiz.
4. *Omarchy o'z paketlari va mirrorini yuritadi*: Omarchy sukut bo'yicha faqat Arch ning o'z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM ning) paketlariga va o'zining Omarchy Package Repository siga tayanadi. Siz dasturlarni to'g'ridan-to'g'ri AUR dan o'rnatishingiz mumkin, lekin asosiy o'rnatish bunday qilmaydi — faqat uchinchi tomon brauzerlari kabi bir nechta ixtiyoriy o'rnatishlar AUR dan oladi.
5. *Cloudflare bizni DDoS dan himoya qiladi*: Omarchy tarqatish infratuzilmasi — ISO lar, Omarchy paketlari, Arch mirrori — Cloudflare ning kuchli DDoS qalqoni ortida himoyalangan va ularning CDN ida joylashtirilgan. Bu juda yuqori mavjudlikni ta'minlaydi.

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda sizda ikkita parol bor: biri yuklanishda diskni qulfdan chiqaradi, ikkinchisi bilan tizimga kirasiz va `sudo` ishlatasiz. Setup ularni bir xil qiladi. Omarchy menyusidagi _Update > Password_ ikkalasini ham bir vaqtda o'zgartiradi, shunda ular bir xil bo'lib qoladi: u joriy disk parolini, keyin yangisini so'raydi, disknikini o'zgartiradi va keyin login parolingizni unga mos qilib belgilaydi. Disk shifrlashsiz u faqat login parolingizni o'zgartiradi. Agar o'zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring: u hozir diskni qulfdan chiqaradigan parolni so'raydi, o'zgartirishni tugatadi va login parolingizni unga moslab belgilaydi. Boshqa shifrlangan disk parolini o'zgartirish uchun terminalda `omarchy-drive-password` ni ishga tushiring.

## Allaqachon ishlatgan kompyuteringizni birovga berish

Agar kompyuteringizni boshqa birovga topshirayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa disk shifrlash parolingizni kiriting va qayta yuklang. Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chirib tashlaydi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgarishlaringizni tashlab yuboradi hamda kompyuterning identifikatorini — tarmoq ulanishlari, host keys va hammasini tozalaydi. Qayta yuklanganda birinchi yuklashdagi setup wizard chiqadi, yangi egasi o'z ismini va parolini kiritishga tayyor, bu parol disk shifrlangan bo'lsa uni ham qulfdan chiqaradi.

U o'rnatuvchi oladigan baseline snapshot ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO sidan o'rnatilgan kompyuterlarda mavjud. Va eski o'rnatuvchilar ruxsat berganidek, shifrlashsiz o'rnatilgan diskda reset xavfsiz o'chirish emas, shunchaki o'chirish bo'ladi, shuning uchun ma'lumotlar maxfiy bo'lgan bo'lsa, o'rniga toza o'rnatish qiling.

## Parolsiz sudo

Ba'zida siz `sudo` so'rashni to'xtatishini xohlaysiz, ko'pincha AI agent siz uchun uzoq davom etadigan tizim ishini bajarayotganda. _Setup > Security > Passwordless Sudo_ qancha vaqtga kirishga ruxsat berishni so'raydi: **15 minutes**, **1 Hour**, **1 Day** yoki **Permanently**. Kirish faol bo'lgan vaqtda boshqa menu bar indikatorlari yonida qizil ogohlantirish belgisi paydo bo'ladi. Kirishni o'chirish uchun uni bosing yoki buyruqni yana ishga tushiring. Shuningdek, `omarchy-sudo-passwordless 30` bilan o'zingizning daqiqalar soningizni (1 dan 1440 gacha) berishingiz yoki `omarchy-sudo-passwordless permanent` dan foydalanishingiz mumkin.

Vaqtli kirish avtomatik tugaydi, shu jumladan muddat o'tib ketgan suspend dan uyg'ongandan keyin darhol. Kompyuterni qayta ishga tushirish uni erta tugatadi. Permanent kirish qayta yuklashlardan keyin ham saqlanadi va siz o'chirmaguningizcha yoqilgan bo'lib qoladi.

Omarchy ning settings paketini yangilash yoki olib tashlash, uning amal qilish muddatini qo'llab-quvvatlashi o'zgarishidan oldin har qanday vaqtinchalik ruxsatni tugatadi. Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, boshqa ruxsatni yoqishga urinishdan oldin uni hal qiling; xato parolsiz kirish faol emas degani emas.

Bunga ochiq ko'z bilan qarang: u yoqilgan vaqtda, foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Maqsad ham shu, xavf ham shu.

## Parolsiz kirish

Ba'zi kompyuterlar disk parolini yozadigan hech kim yo'q joyda ishga tushishi kerak: uzoqdagi kompyuter, uy serveri yoki agentga topshirgan kompyuteringiz. _Setup > Security > Passwordless Login_ diskni qulfdan chiqaradigan kalitni boot image ga qo'yadi, shunda kompyuter **Next boot**, **Next 3 boots** yoki **Always** uchun to'g'ridan-to'g'ri desktopingizga yuklanadi. Sleep dan uyg'onish ham parolingizni so'rashni to'xtatadi. Uni o'chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqilgan vaqtda, shifrlash kompyuterni uni olib ketgan odamdan endi himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing.

## Secure Boot

Secure Boot kompyuteringiz bootloader va kernel ni ishga tushirishdan oldin ularning imzolanganligini tekshirishga majbur qiladi. Ba'zi o'yinlar, masalan [Fortnite](26-gaming.md#fortnite), uni talab qiladi. U ko'pchilik Intel va AMD PC larda ishlaydi. Mac lar, Steam Deck va HP ZBook Ultra G3a 16 bundan mustasno. ZBook Secure Boot bilan ziddiyatga keladigan sleep uchun vaqtinchalik yechimga muhtoj.

### Boshlashdan oldin

- Agar siz Windows ni BitLocker bilan ham ishlatsangiz, UEFI sozlamalaringizda biror narsani o'zgartirishdan oldin [BitLocker ni to'xtatib turing](#windows-and-bitlocker).
- `omarchy update` ni ishga tushiring va u so'rasa qayta yuklang.
- UEFI sozlamalaringizda **TPM 2.0** (ko'pincha Intel PTT yoki AMD fTPM deb ataladi) va **IOMMU** (Intel VT-d yoki AMD-Vi) ni yoqing.
- UEFI sozlamalaringiz Secure Boot kalitlarini tozalashga ruxsat berishi kerak. Ba'zi noutbuklar, masalan ko'plab Razer Blade lar, bunga ruxsat bermaydi va hali Secure Boot dan foydalana olmaydi.
- `omarchy-boot-backend` ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlar o'rniga Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ dan foydalaning. U avval kompyuteringizni Secure Boot talab qiladigan boot loader bo'lgan systemd-boot ga o'tkazadi, bu ikki marta qayta yuklashni talab qiladi va uni bekor qilib bo'lmaydi, keyin Secure Boot ni yoqish bo'yicha sizni bosqichma-bosqich olib boradi. O'tkazish eski snapshotlaringizni o'chiradi va Windows boot menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z boot menyusi Windows ni ishga tushira olishiga ishonch hosil qiling. Agar o'sha menyu bandi u yerda bo'lmasa, Secure Boot ushbu o'rnatishda mavjud emas.
- Secure Boot yoqilgan vaqtda Hibernation ishlamaydi va ba'zi eski snapshotlarni tiklab bo'lmaydi.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyormiligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating ([Muammolarni bartaraf etish](#troubleshooting) ga qarang) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Boot ni sozlagan va uning kalitlarini saqlagan bo'lsangiz, yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o'ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to'xtang va o'sha kalitlarni boshqaradigan odam bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko'rsatilganidek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchy ga qaytgach, Secure Boot ni yoqing va qayta yuklang:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Ko'pchilik kompyuterlar bundan keyin Secure Boot ni o'zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga o'rnating.

5. Uning ishlayotganini tekshiring. Har bir qatorda `PASS` deyilishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**barcha** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys** yoki **Reset BIOS Defaults** ni tanlamang. Menyu nomlari modellar orasida farq qiladi, shuning uchun uni topa olmasangiz kompyuteringiz qo'llanmasini tekshiring.

| Brend | Uni qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. Agar bundan keyin graphics card li desktopda ishga tushirishda ekran qora bo'lib qolsa, o'rniga monitorni motherboard ga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, **Provision Factory Default Keys** ni o'chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoqilgan holda qoldiring. |

### Windows va BitLocker

Agar siz Windows ni BitLocker bilan ham ishlatsangiz, 48 xonali recovery key ingizni ushbu kompyuterdan boshqa joyda saqlang. Har qanday UEFI sozlamalarini o'zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo'lganingizda, Windows ni kompyuteringizning o'z boot menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o'chirish

1. Agar Windows ni BitLocker bilan ishlatsangiz, avval [uni to'xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot** ni **Disabled** ga o'rnating.
3. Omarchy ga qaytgach, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Tuzatish |
|---|---|
| Tekshiruv DKMS modullarini tilga oladi | Secure Boot kompyuteringiz o'zi qurgan driverlarni yuklay olmaydi. U nomlagan `-dkms` paketini va uning `/var/lib/dkms` dagi qolgan papkasini olib tashlang, yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox controllerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan driverlar `linux-omarchy` sizning yagona kernelingiz bo'lishini va yangilanishlardan ushlab qolinmasligini talab qiladi. |
| TPM 2.0 yo'q | UEFI sozlamalaringizda **TPM 2.0** (Intel PTT yoki AMD fTPM) ni yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` ni ishga tushiring va qayta yuklang. |
| Ro'yxatga olish paytida `immutable` kalit xatosi | Firmware ingiz faqat bitta kalitni tozalagan bo'lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo'lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga o'rnating. |
| `extra signature` xatosi | `sbctl sign` kabi boshqa vosita Omarchy ning boot fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida ko'rsatilgan har bir path uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernel ni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u loader ni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy-boot-rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Factory reset yoki snapshot ni tiklash ishga tushishdan bosh tortadi | Avval [Secure Boot ni o'chiring](#turn-off-secure-boot). |

## Imzolash kalitlari

Barcha ISO imzolari va Omarchy repo paketi uchun public key `40DFB630FF42BCFFB047046CF0134EE680CAC571` hisoblanadi ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham buni o'z ichiga oladi va har qanday potensial yangilanishlarni muammosiz tarqatish uchun ishlatiladi.

Har qanday ISO relizining imzosini uning URL iga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
