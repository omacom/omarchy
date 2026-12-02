# Xavfsizlik

Omarchy xavfsizlikka juda jiddiy yondashadi. Bu _Haqiqiy dunyoda_ _Haqiqiy ish_ qilish uchun ishlata oladigan operatsion tizim boʻlishi nazarda tutilgan. Bunda noutbukni yoʻqotish xavfsizlik boʻyicha favqulodda holatga olib kelmasligi kerak. Shunday qilib, biz quyidagilarni qilamiz:

1. *Diskni toʻliq shifrlash har doim yoqiq*: Bu maʼlumotlaringizni jismoniy himoya qilishni taʼminlashdagi eng muhim qadamdir. Agar kompyuteringiz yoʻqolsa yoki oʻgʻirlansa, maʼlumotlar standart LUKS (Linux Unified Key Setup) yordamida toʻliq shifrlangan boʻladi.
2. *Firewall sukut boʻyicha yoqiq*: Barcha kiruvchi trafik sukut boʻyicha bloklanadi, bir nechta istisnolar bilan: [LocalSend](https://localsend.org/) uchun 53317-port; DNS soʻrovlari Docker bridge manzilidagi (172.17.0.1) kompyuterning oʻz resolveriga, Docker oʻz konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi; va multicast DNS (5353-port), bu tarmogʻingizdagi printerlar va boshqa qurilmalarga bir-birini topish imkonini beradi hamda u yerda kompyuteringiz nomini ham eʼlon qiladi. Bularga qoʻshimcha ravishda, firewall ping, routeringizdan manzil olish (DHCP) va UPnP aniqlash uchun UFW ning standart ruxsatlarini saqlab qoladi. Hatto ssh ham uni _Sozlash > Xavfsizlik > SSHD_ orqali yoqmaguningizcha oʻchiq boʻladi, bu sizning SSH kalitingizni avtorizatsiya qiladi, parol bilan kirishlarni oʻchiradi va shundan keyingina 22-portni ochadi (brute force ga qarshi tezlik cheklangan). Biz hatto konteynerlaringiz tasodifan dunyoga ochilib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanib Docker ga kirishni ham cheklaymiz.
3. *Arch da har doim eng soʻnggi yangilanishlar bor*: Arch, Omarchy qurilgan asosiy distro, rolling distribution hisoblanadi. Bu shuni anglatadiki, istalgan paketda aniqlangan va tuzatilgan har qanday xavfsizlik zaifligi `omarchy-update` yordamida oʻrnatish uchun tezda mavjud boʻladi. Shu tarzda siz har doim hamma narsaning eng soʻnggi, eng xavfsiz versiyalarini ishlatasiz.
4. *Omarchy oʻz paketlari va mirrorini yuritadi*: Omarchy sukut boʻyicha faqat Arch ning oʻz core/extra/multilib repozitoriyalaridagi (ARM mashinalarida Arch Linux ARM ning) va oʻzining Omarchy Package Repository dagi paketlarga tayanadi. Siz dasturiy taʼminotni bevosita AUR dan oʻrnatishingiz mumkin, lekin bazaviy oʻrnatish buni qilmaydi — faqat uchinchi tomon brauzerlari kabi bir nechta ixtiyoriy oʻrnatishlar AUR dan oladi.
5. *Cloudflare bizni DDoS dan himoya qiladi*: Omarchy tarqatish infratuzilmasi — ISO lar, Omarchy paketlari, Arch mirrori — Cloudflare ning kuchli DDoS qalqoni ortida himoyalangan va ularning CDN ida joylashtirilgan. Bu aʼlo darajadagi mavjudlikni taʼminlaydi.

## Parollaringizni oʻzgartirish

Shifrlangan oʻrnatishda sizda ikkita parol bor: biri yuklanishda drayvni qulfdan chiqaradi, ikkinchisi bilan esa kirish qilasiz va `sudo` ishlatasiz. Oʻrnatish ularni bir xil qiladi. Omarchy menyusidagi _Yangilash > Parol_ ikkalasini ham bir vaqtda oʻzgartiradi, shuning uchun ular bir xil boʻlib qoladi: u joriy drayv parolini, keyin yangi parolni soʻraydi, drayvnikini oʻzgartiradi va keyin kirish parolingizni unga mos qilib belgilaydi. Drayv shifrlashisiz u faqat kirish parolingizni oʻzgartiradi. Agar oʻzgartirish uzilib qolsa, _Yangilash > Parol_ ni yana ishga tushiring: u hozir drayvni qulfdan chiqaradigan parolni soʻraydi, oʻzgartirishni tugatadi va kirish parolingizni unga belgilaydi. Boshqa shifrlangan drayvning parolini oʻzgartirish uchun terminalda `omarchy-drive-password` ni ishga tushiring.

## Foydalanib boʻlingan mashinani boshqaga berish

Agar mashinangizni boshqa birovga berayotgan boʻlsangiz, uni qayta oʻrnatishingiz shart emas. Omarchy menyusida _Oʻchirish > Zavod holatiga qaytarish_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, soʻralsa drayv shifrlash parolingizni kiriting va qayta yuklang. Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani oʻchirib tashlaydi, oʻrnatishdan beri qilgan barcha paketlaringiz va tizim oʻzgartirishlaringizni tashlab yuboradi hamda mashinaning identifikatorini tozalaydi — tarmoq ulanishlari, host kalitlari va barchasini. Qayta yuklanganda birinchi yuklashdagi sozlash ustasi chiqadi, yangi egasi oʻz ismi va parolini kiritishga tayyor, bu shuningdek drayv shifrlangan boʻlsa uni ham qulfdan chiqaradi.

Bu oʻrnatuvchi oladigan bazaviy snapshot ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO dan oʻrnatilgan mashinalarda mavjud. Va eski oʻrnatuvchilar ruxsat berganidek, shifrlashsiz oʻrnatilgan drayvda qaytarish xavfsiz oʻchirish emas, balki oddiy oʻchirish hisoblanadi, shuning uchun maʼlumotlar nozik boʻlgan boʻlsa, buning oʻrniga toza oʻrnatish qiling.

## Parolsiz sudo

Baʼzida `sudo` soʻrashdan toʻxtashini xohlaysiz, koʻpincha AI agent siz uchun uzoq davom etadigan tizim ishini qilayotganda. _Sozlash > Xavfsizlik > Parolsiz sudo_ kirishga qancha vaqt ruxsat berishni soʻraydi: **15 daqiqa**, **1 soat**, **1 kun** yoki **Doimiy**. Kirish faol boʻlganda menyu satrining boshqa koʻrsatkichlari yonida qizil ogohlantirish belgisi paydo boʻladi. Uni bosing yoki oʻchirish uchun buyruqni yana ishga tushiring. Shuningdek `omarchy-sudo-passwordless 30` bilan oʻzingizning daqiqalar sonini (1 dan 1440 gacha) berishingiz yoki `omarchy-sudo-passwordless permanent` dan foydalanishingiz mumkin.

Vaqtli kirish avtomatik tugaydi, muddatdan oʻtib ketgan toʻxtatib turishdan keyingi davom ettirishdan darhol keyin ham. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy kirish qayta yuklanishlardan keyin ham saqlanadi va siz oʻchirmaguningizcha yoqilgan qoladi.

Omarchy ning sozlamalar paketini yangilash yoki oʻchirish, uning muddati tugashini qoʻllab-quvvatlashi oʻzgarishidan oldin har qanday vaqtinchalik ruxsatni tugatadi. Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, boshqa ruxsatni yoqishga urinishdan oldin uni hal qiling; xato parolsiz kirish faol emasligini anglatmaydi.

Bunga ochiq koʻz bilan qarang: u yoqiq boʻlganda, foydalanuvchingiz sifatida ishlaydigan har qanday narsa soʻralmasdan root sifatida har qanday ishni qilishi mumkin. Maqsad ham shu, xavf ham shu.

## Parolsiz kirish

Baʼzi mashinalar disk parolini yozadigan hech kim boʻlmagan holda ishga tushishi kerak: masofaviy mashina, uy serveri yoki agentga bergan mashina. _Sozlash > Xavfsizlik > Parolsiz kirish_ diskni qulfdan chiqaradigan kalitni yuklash tasviriga joylashtiradi, shuning uchun mashina **Keyingi yuklanish**, **Keyingi 3 yuklanish** yoki **Har doim** uchun toʻgʻridan-toʻgʻri ish stolingizga yuklanadi. Uyqudan uygʻonish ham parolingizni soʻrashdan toʻxtaydi. Uni oʻchirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqiq boʻlganda, shifrlash endi mashinani uni olib ketgan odamdan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak boʻlgan vaqtgacha yoqing.

## Secure Boot

Omarchy x86_64 da Omarchy tomonidan imzolangan yuklagichlar va yadrolar bilan ixtiyoriy UEFI Secure Boot ni taklif qiladi. Siz mashinangizda yadro imzolash kalitlarini yaratmaysiz, saqlamaysiz yoki aylantirmaysiz: Omarchy yuklagich va yadroni markazlashtirilgan tarzda imzolaydi va `omarchy-boot-secure` Microsoft kalitlari bilan bir qatorda Omarchy ning ochiq Root CA sini roʻyxatdan oʻtkazadi.

Secure Boot ni yoqishdan oldin, mashinangiz ushbu talablarga javob berishini tasdiqlang:

- **x86_64 UEFI firmware**, UEFI sozlamalarida yoqilgan **TPM 2.0** va **apparat IOMMU** (Intel VT-d yoki AMD-Vi) bilan. BIOS/legacy yuklash, Intel va T2 Mac lar, Steam Deck, HP ZBook Ultra G3a 16 va ARM (`aarch64`) bugungi kunda qoʻllab-quvvatlanmaydi.
- **`systemd-boot` faol:** `omarchy-boot-backend` bilan tekshiring. Agar mashinangiz Limine dan foydalansa, avval _Yangilash > Xavfsiz yuklagich_ (`omarchy-update-secure-bootloader`) bilan oʻting, bu tugallash uchun ikkita muvaffaqiyatli yuklanishni talab qiladi va `omarchy-boot-switch status` bilan `Switch: active` ekanini tasdiqlang. Oʻtish Limine snapshotlarini olib tashlaydi va yuklash menyusidan boshqa OS yozuvlarini tushirib yuborishi mumkin.
- **Faol DKMS modullari yoʻq:** yadro lockdown ostida, mahalliy qurilgan imzolanmagan DKMS modullari yuklana olmaydi. Har qanday `*-dkms` paketlarini va `/var/lib/dkms` ostidagi qoldiq daraxtlarni olib tashlang yoki oldindan qurilgan Omarchy drayver paketlariga oʻting (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (yoki mavjud `sbctl` kalitlari):** firmware `omarchy-boot-secure` Omarchy ning Root CA sini roʻyxatdan oʻtkazishi uchun Secure Boot kalitlarini Setup Mode ga tozalashga imkon berishi kerak. Firmware Secure Boot kalitlarini boshqarishni yashiradigan noutbuklar (masalan, koʻplab Razer Blade modellari) Omarchy Microsoft tomonidan imzolangan shim chiqarmagunicha maxsus CA larni roʻyxatdan oʻtkaza olmaydi.
- **Hibernation boʻyicha kelishuv:** yadro lockdown tekshirilmagan hibernation tasvirlarini davom ettirishni bloklaydi, shuning uchun Secure Boot yoqilgan vaqtda hibernation mavjud emas.

### Secure Boot ni yoqish

1. `omarchy update` ni ishga tushiring va yangi yadro oʻrnatilgan boʻlsa qayta yuklang.

2. Sozlash vositasini oʻrnating va UEFI sozlamalariga tegishdan oldin mashinangizni tekshiring:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Agar Windows bilan **BitLocker** da dual-boot qilsangiz, har qanday Secure Boot kalitlari yoki sozlamalarini oʻzgartirishdan (jumladan User Mode kalit yangilanishlaridan) **oldin** yuqori huquqli Windows PowerShell da BitLocker ni toʻxtatib turing va 48 xonali BitLocker tiklash kalitingizni tayyor tuting:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **UEFI Setup Mode ga kiring (bir martalik BIOS qadami).** Agar kalitlarni `sbctl` bilan User Mode da allaqachon boshqarsangiz yoki Omarchy ning Root CA si allaqachon roʻyxatdan oʻtgan boʻlsa, bu qadamni oʻtkazib yuboring. Saqlamoqchi boʻlgan har qanday maxsus kalitlarning zaxira nusxasini oling, `systemctl reboot --firmware-setup` bilan UEFI sozlamalariga qayta yuklang va **barcha** Secure Boot kalitlarini tozalang (_Restore Factory Keys_, Dell ning _Reset All Keys_ yoki _Reset BIOS Defaults_ ni tanlamang):

   | Firmware / Ishlab chiqaruvchi | Setup Mode ga qayerda kirish |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (_Enforce Secure Boot_ ni yoqilgan holda qoldiring). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. _Custom Mode_ ni yoqilgan holda qoldiring va _Reset All Keys_ dan qoching. Diskret GPU larga ega Dell XPS ish stollarida (masalan, XPS 8950/8960), kalitlarni oʻchirgandan keyin POST boʻsh boʻlib qolsa, monitorni integratsiyalashgan displey chiqishiga oʻtkazing. |
   | **ThinkPad / Lenovo** | _Security > Secure Boot_ ostidagi **barcha** Secure Boot kalitlarini tozalaydigan modelga xos variantdan foydalaning. Faqat `PK` ni tozalash `KEK` va `db` ni oʻzgartirib boʻlmaydigan holda qoldirishi mumkin. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, ish stollari)** | _Security_ or _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (or _Delete all Secure Boot variables_). |

5. Omarchy ga qayta yuklang va Secure Boot ni yoqing:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Qayta yuklang. Koʻplab platalar roʻyxatdan oʻtkazilgandan keyin Secure Boot ni avtomatik yoqadi; agar sizniki uni oʻchiq qoldirsa, UEFI sozlamalarini oching va **Secure Boot** ni **Enabled** ga oʻrnating. Omarchy ga qayta yuklangandan keyin, barcha 14 tekshiruv oʻtganini tekshiring:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Agar Windows bilan dual-boot qilsangiz, u toza ishga tushishini tasdiqlash uchun firmware yuklash menyusi orqali Windows ni yuklang. Agar BitLocker 3-qadamda toʻxtatilgan boʻlsa, yuqori huquqli PowerShell da `Confirm-SecureBootUEFI` `True` qaytarishini tekshiring va BitLocker yangilangan Secure Boot maʼlumotlar bazasiga qarshi qayta muhrlanishi uchun uni davom ettiring:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Omarchy yadrosida yoki `systemd-boot` da hech qachon `sbctl sign` ni ishga tushirmang — ikkalasi ham Omarchy tomonidan oldindan imzolangan holda keladi va `omarchy-boot-secure` mahalliy qayta imzolangan nusxalarni rad etadi.

### Secure Boot ni oʻchirish

1. Agar Windows bilan BitLocker da dual-boot qilsangiz, UEFI Secure Boot sozlamalarini oʻzgartirishdan yoki zavod kalitlarini tiklashdan oldin BitLocker ni toʻxtatib turing (`Suspend-BitLocker -MountPoint C: -RebootCount 0`).
2. UEFI firmware sozlamalariga qayta yuklang va **Secure Boot** ni **Disabled** ga oʻrnating.
3. Omarchy ga qayta yuklang va quyidagini ishga tushiring:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` firmware hali ham Secure Boot yoqilganini xabar qilayotgan vaqtda rad etadi, shuning uchun mashinangizni tasodifan yuklab boʻlmaydigan holatda qoldira olmaysiz. Oʻchirilgach, ixtiyoriy ravishda BIOS da zavod kalitlarini tiklashingiz va keyin BitLocker ni davom ettirish uchun Windows ni yuklashingiz mumkin.

### Muammolarni bartaraf etish

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Roʻyxatdagi `*-dkms` paketini va `/var/lib/dkms` ostidagi qoldiq katalogni olib tashlang yoki `linux-omarchy-nvidia-open` yoki `linux-omarchy-nvidia-580xx` kabi oldindan qurilgan imzolangan paketga oʻting, keyin `sudo omarchy-boot-secure --check` ni qayta ishga tushiring.
- **`File is immutable: .../KEK-...` or `db-...`:** Faqat `PK` tozalangan. **Barcha** Secure Boot kalitlarini tozalaydigan firmware variantidan foydalaning, qayta yuklang va `sudo omarchy-boot-secure enable` ni qayta urinib koʻring.
- **`Stored kernel image has an extra signature` or `Signed systemd-boot loader has an extra signature`:** Xabar qilingan yoʻlni `sudo sbctl remove-file <path>` bilan kuzatuvdan chiqarib tashlang, `linux-omarchy` yoki `systemd-boot-omarchy-signed` ni qayta oʻrnating, `sudo omarchy-boot-rebuild` ni ishga tushiring va qayta urinib koʻring.
- **`Omarchy Secure Boot is enabled` zavod holatiga qaytarish yoki eski snapshot ni tiklash vaqtida:** Firmware da Secure Boot ni oʻchiring va avval `sudo omarchy-boot-secure disable` ni ishga tushiring.

## Imzolash kalitlari

Barcha ISO imzolari va Omarchy repo paketi uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshirish](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham buni oʻz ichiga oladi va har qanday potentsial yangilanishlarni muammosiz tarqatish uchun ishlatiladi.

Har qanday ISO relizining imzosini uning URL iga `.sig` qoʻshish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
