# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu _Haqiqiy Dunyoda_ _Haqiqiy Ish_ qilish uchun ishlata oladigan operatsion tizim bo‘lishi uchun mo‘ljallangan. Laptop yo‘qolishi xavfsizlik bo‘yicha favqulodda holatga olib kelmaydigan tizim. Demak, biz shunday qilamiz:

1. *To‘liq disk shifrlashi doim yoqilgan*: Bu ma’lumotlaringizni jismoniy himoya qilishdagi eng muhim qadam. Agar kompyuteringiz yo‘qolsa yoki o‘g‘irlansa, ma’lumotlar standart LUKS (Linux Unified Key Setup) yordamida to‘liq shifrlangan bo‘ladi.
2. *Firewall sukut bo‘yicha yoqilgan*: Kiruvchi barcha trafik sukut bo‘yicha bloklanadi, bir nechta istisnolar bilan: [LocalSend](https://localsend.org/) uchun 53317-port; kompyuterning Docker bridge manzilidagi (172.17.0.1) o‘z resolveriga DNS so‘rovlari, Docker o‘z konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi; va multicast DNS (5353-port), bu printerlar va tarmog‘ingizdagi boshqa qurilmalarga bir-birini topish imkonini beradi va u yerda kompyuteringiz nomini ham e’lon qiladi. Bularga qo‘shimcha ravishda, firewall ping, routeringizdan manzil olish (DHCP) va UPnP discovery uchun UFW ning standart ruxsatlarini saqlab qoladi. Hatto ssh ham uni _Setup > Security > SSHD_ orqali yoqmaguningizcha o‘chiq bo‘ladi, bu sizning SSH kalitingizni avtorizatsiya qiladi, parol bilan kirishni o‘chiradi va shundan keyingina 22-portni ochadi (brute force ga qarshi tezlik cheklangan). Biz hatto konteynerlaringiz tasodifan dunyoga ochilib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasi yordamida Docker ga kirishni ham cheklaymiz.
3. *Arch da doim eng so‘nggi yangilanishlar bo‘ladi*: Arch, Omarchy qurilgan asosiy distro, rolling distribution hisoblanadi. Bu shuni anglatadiki, biror paketda aniqlangan va tuzatilgan har qanday xavfsizlik zaifligi `omarchy-update` yordamida o‘rnatish uchun tezda mavjud bo‘ladi. Shu tarzda siz doim hamma narsaning eng so‘nggi, eng xavfsiz versiyalarini ishlatasiz.
4. *Omarchy o‘z paketlari va mirrorini yuritadi*: Omarchy sukut bo‘yicha faqat Arch ning o‘z core/extra/multilib repozitoriylaridagi (ARM mashinalarda Arch Linux ARM ning) va o‘zining Omarchy Package Repository dagi paketlarga tayanadi. Siz dasturlarni to‘g‘ridan-to‘g‘ri AUR dan o‘rnatishingiz mumkin, lekin baza o‘rnatish buni qilmaydi — faqat bir nechta ixtiyoriy o‘rnatishlar, masalan uchinchi tomon brauzerlari, AUR dan oladi.
5. *Cloudflare bizni DDoS dan himoya qiladi*: Omarchy tarqatish infratuzilmasi — ISO lar, Omarchy paketlari, Arch mirrori — Cloudflare ning kuchli DDoS qalqoni ortida himoyalangan va ularning CDN ida joylashtirilgan. Bu ajoyib mavjudlikni ta’minlaydi.

## Parollaringizni o‘zgartirish

Shifrlangan o‘rnatishda sizda ikkita parol bo‘ladi: biri yuklanishda drayvni ochadi, ikkinchisi bilan tizimga kirasiz va `sudo` ishlatasiz. Setup ularni bir xil qiladi. Omarchy menyusidagi _Update > Password_ ikkalasini ham bir vaqtda o‘zgartiradi, shuning uchun ular bir xil bo‘lib qoladi: u joriy drayv parolini, keyin yangi parolni so‘raydi, drayv parolini o‘zgartiradi va keyin kirish parolingizni unga mos qilib o‘rnatadi. Drayv shifrlashisiz u faqat kirish parolingizni o‘zgartiradi. Agar o‘zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring: u hozir drayvni ochadigan parolni so‘raydi, o‘zgartirishni yakunlaydi va kirish parolingizni unga o‘rnatadi. Boshqa shifrlangan drayv parolini o‘zgartirish uchun terminalda `omarchy-drive-password` ni ishga tushiring.

## Allaqachon ishlatgan mashinani boshqaga topshirish

Agar mashinangizni boshqa birovga topshirayotgan bo‘lsangiz, uni qayta o‘rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so‘ralsa drayv shifrlash parolingizni kiriting va qayta yuklang. Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o‘chiradi, o‘rnatishdan beri qilgan barcha paketlaringiz va tizim o‘zgarishlaringizni tashlab yuboradi va mashinaning identifikatorini tozalaydi — tarmoq ulanishlari, host keys va hammasini. Qayta yuklanganda birinchi yuklanishdagi setup wizard chiqadi, yangi egasi o‘z ismini va parolini kiritishga tayyor, bu shuningdek, agar drayv shifrlangan bo‘lsa, uni ham ochadi.

U o‘rnatuvchi olgan baseline snapshot ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO dan o‘rnatilgan mashinalarda mavjud. Va shifrlashsiz o‘rnatilgan drayvda, eski o‘rnatuvchilar ruxsat berganidek, reset xavfsiz o‘chirish emas, balki oddiy o‘chirish hisoblanadi, shuning uchun agar ma’lumotlar maxfiy bo‘lgan bo‘lsa, buning o‘rniga toza o‘rnatish qiling.

## Parolsiz sudo

Ba’zida siz `sudo` so‘rashdan to‘xtashini xohlaysiz, ko‘pincha AI agent siz uchun uzoq tizim ishlarini bajarayotgan paytda. _Setup > Security > Passwordless Sudo_ kirishga qancha vaqt ruxsat berishni so‘raydi: **15 daqiqa**, **1 Soat**, **1 Kun** yoki **Doimiy**. Kirish faol bo‘lgan paytda boshqa menyu paneli indikatorlari yonida qizil ogohlantirish belgisi paydo bo‘ladi. Uni bosing yoki kirishni o‘chirish uchun buyruqni yana ishga tushiring. Shuningdek, `omarchy-sudo-passwordless 30` bilan o‘zingizning daqiqalar sonini (1 dan 1440 gacha) berishingiz yoki `omarchy-sudo-passwordless permanent` dan foydalanishingiz mumkin.

Vaqtli kirish muddati avtomatik tugaydi, jumladan muddat o‘tgan paytda to‘xtatilgan holatdan uyg‘ongandan keyin darhol. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy kirish qayta yuklanishlardan keyin ham saqlanadi va uni o‘chirmaguningizcha yoqilgan bo‘lib qoladi.

Omarchy ning settings paketini yangilash yoki olib tashlash, uning amal qilish muddatini qo‘llab-quvvatlashi o‘zgarishidan oldin har qanday vaqtinchalik ruxsatni tugatadi. Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, boshqa ruxsatni yoqishga urinishdan oldin uni hal qiling; xato parolsiz kirish faol emas degani emas.

Bunga ochiq ko‘z bilan qarang: u yoqilgan paytda, sizning foydalanuvchingiz sifatida ishlaydigan har qanday narsa so‘ralmasdan root sifatida har qanday ishni qila oladi. Maqsad ham shu, xavf ham shu.

## Parolsiz kirish

Ba’zi mashinalar disk parolini yozadigan hech kim yo‘q holda ishga tushishi kerak: uzoqdagi mashina, uy serveri yoki agentga topshirgan mashinangiz. _Setup > Security > Passwordless Login_ diskni ochadigan kalitni boot image ga qo‘yadi, shuning uchun mashina **Keyingi yuklanish**, **Keyingi 3 yuklanish** yoki **Doim** uchun to‘g‘ridan-to‘g‘ri desktopingizga yuklanadi. Uyqudan uyg‘onish ham parolingizni so‘rashdan to‘xtaydi. Uni o‘chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqilgan paytda, shifrlash mashinani uni olib ketgan odamdan endi himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo‘lgan vaqtga yoqing.

## Secure Boot

Secure Boot kompyuteringiz bootloader va kernel ni ishga tushirishdan oldin ular imzolanganini tekshirishga majbur qiladi. Ba’zi o‘yinlarga u kerak, masalan [Fortnite](26-gaming.md#fortnite). U aksariyat Intel va AMD PC larda ishlaydi. Mac lar, Steam Deck va HP ZBook Ultra G3a 16 bundan mustasno. ZBook ga Secure Boot bilan zid keladigan uyqu uchun workaround kerak.

### Boshlashdan oldin

- Agar Windows ni BitLocker bilan ham ishlatsangiz, UEFI sozlamalaringizda biror narsani o‘zgartirishdan oldin [BitLocker ni to‘xtatib turing](#windows-and-bitlocker).
- `omarchy update` ni ishga tushiring va u so‘rasa qayta yuklang.
- UEFI sozlamalaringizda **TPM 2.0** (ko‘pincha Intel PTT yoki AMD fTPM deb ataladi) va **IOMMU** (Intel VT-d yoki AMD-Vi) ni yoqing.
- `omarchy-boot-backend` ni ishga tushiring. Agar u `limine` desa, avval Omarchy menyusidagi _Update > Secure Bootloader_ (`Super + Space`) bilan systemd-boot ga o‘ting va so‘ralganda ikki marta qayta yuklang. O‘tish eski snapshotlaringizni o‘chiradi va Windows boot menyusidan tushib qolishi mumkin (uni baribir kompyuteringizning o‘z boot menyusidan ishga tushirishingiz mumkin). Agar o‘sha menyu elementi u yerda bo‘lmasa, Secure Boot bu o‘rnatishda mavjud emas.
- UEFI sozlamalaringiz Secure Boot kalitlarini tozalashga ruxsat berishi kerak. Ba’zi laptoplar, masalan ko‘plab Razer Blade lar, bunga ruxsat bermaydi va hali Secure Boot dan foydalana olmaydi.
- Secure Boot yoqilgan paytda Hibernation ishlamaydi va ba’zi eski snapshotlarni tiklab bo‘lmaydi.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyorligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating ([Nosozliklarni bartaraf etish](#troubleshooting) ga qarang) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Boot ni sozlagan va uning kalitlarini saqlab qolgan bo‘lsangiz yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o‘ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to‘xtang va o‘sha kalitlarni boshqaradigan odam bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to‘xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko‘rsatilganidek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchy ga qaytib, Secure Boot ni yoqing va qayta yuklang:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Aksariyat kompyuterlar bundan keyin Secure Boot ni o‘zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida, shuningdek **OS Type** ni **Windows UEFI Mode** ga o‘rnating.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**Barcha** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys** yoki **Reset BIOS Defaults** ni tanlamang. Menyu nomlari modellar orasida farq qiladi, shuning uchun uni topa olmasangiz kompyuteringiz qo‘llanmasini tekshiring.

| Brend | Uni qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. Agar keyin ishga tushishda ekran qora bo‘lib qolsa, grafik kartali desktop da monitorni motherboard ga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba’zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, **Provision Factory Default Keys** ni o‘chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo‘q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o‘rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoqilgan holda qoldiring. |

### Windows va BitLocker

Agar Windows ni BitLocker bilan ham ishlatsangiz, 48 xonali recovery key ingizni ushbu kompyuterdan boshqa joyda saqlang. Har qanday UEFI sozlamalarini o‘zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo‘lganingizda, Windows ni kompyuteringizning o‘z boot menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o‘chirish

1. Agar Windows ni BitLocker bilan ishlatsangiz, avval [uni to‘xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot** ni **Disabled** ga o‘rnating.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Nosozliklarni bartaraf etish

| Muammo | Tuzatish |
|---|---|
| Tekshiruv DKMS modullarini tilga oladi | Secure Boot kompyuteringiz o‘zi yaratgan drayverlarni yuklay olmaydi. U nomlagan `-dkms` paketini va `/var/lib/dkms` dagi uning qolgan papkasini olib tashlang yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlar uchun `linux-omarchy` sizning yagona kernelingiz bo‘lishi va yangilanishlardan ushlab turilmasligi kerak. |
| TPM 2.0 yo‘q | UEFI sozlamalaringizda **TPM 2.0** (Intel PTT yoki AMD fTPM) ni yoqing. Agar PCR bank sozlamasi bo‘lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` ni ishga tushiring va qayta yuklang. |
| Ro‘yxatdan o‘tkazishda `immutable` kalit xatosi | Firmwareingiz faqat bitta kalitni tozalagan bo‘lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo‘lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida, shuningdek **OS Type** ni **Windows UEFI Mode** ga o‘rnating. |
| `extra signature` xatosi | Boshqa vosita, masalan `sbctl sign`, Omarchy ning boot fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida ko‘rsatilgan har bir yo‘l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernel ni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o‘rnating. Agar u loader ni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy-boot-rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Factory reset yoki snapshot restore ishga tushishdan bosh tortadi | Avval [Secure Boot ni o‘chiring](#turn-off-secure-boot). |

## Imzolash kalitlari

Barcha ISO imzolari va Omarchy repo paketi uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham buni o‘z ichiga oladi va har qanday mumkin bo‘lgan yangilanishlarni muammosiz tarqatish uchun ishlatiladi.

Har qanday ISO relizi uchun imzoni uning URL iga `.sig` qo‘shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
