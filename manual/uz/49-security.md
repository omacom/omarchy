# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu _Real Ish_ ni _Real Dunyo_ da bajarish uchun ishlatishingiz mumkin bo'lgan operatsion tizim bo'lishi nazarda tutilgan, bu yerda noutbukni yo'qotish xavfsizlik favqulodda holatiga olib kelmasligi kerak. Qutidan chiqqan holda, siz hech narsa sozlashingiz shart bo'lmasdan:

- **Joriy Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U standart Linux disk shifrlashi bo'lgan LUKS dan foydalanadi. Agar kompyuteringiz yo'qolsa yoki o'g'irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o'rnatishlar shifrlashsiz sozlangan bo'lishi mumkin.
- **Xavfsizlik devori yoqilgan.** Uy tarmog'iga kerak bo'lgan ozgina narsadan tashqari barcha kiruvchi trafik bloklanadi. [Xavfsizlik devori](#the-firewall) ga qarang.
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Arch, Omarchy qurilgan distributiv, rolling distributivdir, shuning uchun har qanday zaiflik uchun tuzatish paketlangan zahoti mavjud bo'ladi. `omarchy update` ni ishga tushiring va u sizda bo'ladi.
- **Dasturiy ta'minotingiz qisqa manbalar ro'yxatidan keladi.** [Dasturiy ta'minotingiz qayerdan kelishi](#where-your-software-comes-from) ga qarang.

Ushbu bobning qolgan qismi siz o'zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so'rashi, mashinani qanday topshirish va Secure Boot. Barmoq izi va FIDO2 kirishi uchun [apparat autentifikatsiyasi](38-hardware-authentication.md) ga qarang.

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda ikkita parol bor: biri yuklanishda drayvni qulfdan chiqaradi, ikkinchisi kirish va `sudo` uchun. Sozlash ularni bir xil qiladi va Omarchy menyusidagi (`Super + Space`) _Update > Password_ ikkalasini ham birgalikda o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi. U joriy drayv parolini, keyin yangi parolni so'raydi, drayv parolini o'zgartiradi va keyin login parolingizni unga mos qilib o'rnatadi.

- Drayv shifrlashi bo'lmagan mashinada u faqat login parolingizni o'zgartiradi.
- Agar o'zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring. U hozir drayvni qulfdan chiqaradigan parolni so'raydi, o'zgartirishni tugatadi va login parolingizni unga o'rnatadi.
- Boshqa shifrlangan drayvning parolini o'zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba'zan `sudo` so'rashni to'xtatishini xohlaysiz, ko'pincha AI agent siz uchun uzoq tizim ishini bajarayotganda. _Setup > Security > Passwordless Sudo_ qancha vaqtga ruxsat berishni so'raydi: **15 daqiqa**, **1 Soat**, **1 Kun** yoki **Doimiy**. Ruxsat faol bo'lganda yuqori paneldagi boshqa indikatorlar yonida qizil ogohlantirish belgisi paydo bo'ladi. Uni bosing yoki ruxsatni o'chirish uchun buyruqni yana ishga tushiring. `omarchy security passwordless sudo 30` bilan o'zingizning daqiqalar soningizni (1 dan 1440 gacha) ham berishingiz mumkin yoki `omarchy security passwordless sudo permanent` dan foydalaning.

Vaqtli ruxsat avtomatik tugaydi, shu jumladan muddatdan o'tgan to'xtatib turishdan davom ettirgandan keyin darhol. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy ruxsat qayta yuklashlardan keyin ham saqlanadi va siz o'chirmaguningizcha yoqilgan bo'lib qoladi.

Omarchy yangilanishi vaqtli ruxsatni erta tugatishi mumkin. Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz ruxsat o'chirilganligini anglatmaydi.

Bu borada ko'zingizni oching: u yoqilgan paytda, foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Aynan maqsad ham shu, xavf ham aynan shu.

## Parolsiz kirish

Ba'zi mashinalar disk parolini yozadigan hech kim bo'lmagan holda ishga tushishi kerak: masofaviy mashina, uy serveri yoki agentga bergan mashinangiz. _Setup > Security > Passwordless Login_ diskni qulfdan chiqaradigan kalitni yuklash tasviriga joylashtiradi, shuning uchun mashina **Keyingi yuklash**, **Keyingi 3 yuklash** yoki **Har doim** to'g'ridan-to'g'ri ish stolingizga yuklanadi. Uyqudan uyg'onish ham parolingizni so'rashni to'xtatadi. Uni o'chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqilgan paytda, shifrlash endi mashinani uni olib ketgan odamdan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing. (Bunday mashinalarni qo'lsiz o'rnatish uchun [qarovsiz o'rnatishlar](06-unattended-installs.md) ga qarang.)

## SSH agent

Agar SSH kalitingizda parol iborasi bo'lsa, har safar `ssh` yoki `git push` qilganingizda sizdan u so'raladi. SSH agent siz uchun qulfdan chiqarilgan kalitni ushlab turadi, shuning uchun parol iborasini bir marta yozasiz. Omarchy qutidan chiqqan holda unisini ishga tushirmaydi, lekin uni yoqish bir qadamdir:

1. Omarchy menyusida _Setup > Security > SSH Agent_ ni tanlang.
2. Chiqib, qayta kiring, shunda har bir ilova bu haqda biladi.

Parol iborasi bo'lgan kalitni birinchi marta ishlatganingizda, dialog uni so'raydi, yana so'ralmasligi uchun uni kalitlar to'plamingizda eslab qolish imkoniyati bilan.

Uni o'chirish uchun _Remove > Services > SSH Agent_ ni tanlang va chiqib, qayta kiring.

Agar SSH kalitlaringiz uchun 1Password dan foydalansangiz, sizga bu kerak emas. 1Password ning o'z agenti bor.

## Xavfsizlik devori

Xavfsizlik devori sukut bo'yicha yoqilgan va barcha kiruvchi trafikni bloklaydi, bir nechta istisnolardan tashqari:

| Kirishga ruxsat berilgan | Nima uchun |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (port 5353) | Printerlar va tarmog'ingizdagi boshqa qurilmalarga bir-birini topishga imkon beradi. U yerda kompyuteringiz nomini ham e'lon qiladi. |
| Ping, DHCP va UPnP discovery | UFW ning standart ruxsatlari, shu jumladan routeringizdan manzil olish |
| Docker konteynerlaridan DNS so'rovlari | Faqat Docker bridge manzilida (172.17.0.1), kompyuterning o'z resolverida, Docker konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi |

Ochiq bo'lishini kutishingiz mumkin bo'lgan yana ikkita narsa qulflangan:

- **SSH o'chirilgan**, uni _Setup > Security > SSHD_ orqali yoqmaguningizcha, bu SSH kalitingizni avtorizatsiya qiladi, parol bilan kirishlarni o'chiradi va shundan keyingina 22-portni ochadi (brute force ga qarshi tezlik cheklangan).
- **Docker tasodifan portlarni dunyoga ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo'lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta'minotingiz qayerdan keladi

Sukut bo'yicha, Omarchy faqat Arch ning o'z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM ning) paketlarga va o'zining Omarchy Package Repository siga tayanadi. Siz AUR dan dasturiy ta'minot o'rnatishingiz mumkin, lekin asosiy o'rnatish buni qilmaydi. Faqat bir nechta ixtiyoriy o'rnatishlar, masalan uchinchi tomon brauzerlari, AUR dan oladi.

Omarchy ning tarqatish infratuzilmasi (ISO lar, Omarchy paketlari, Arch mirror i) Cloudflare ning CDN ida, uning DDoS himoyasi orqasida joylashgan, bu uni mavjud qilib turadi. Hammasi imzolangan, [imzolash kalitlari](#signing-keys) ga qarang.

## Ishlatgan mashinangizni topshirish

Agar mashinangizni boshqa odamga topshirsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa drayv shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chiradi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgartirishlaringizni tashlab yuboradi va mashinaning identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va barchasi. Qayta ishga tushadigan narsa birinchi yuklashdagi sozlash ustasi bo'lib, yangi egasi o'z ismini va parolini kiritishga tayyor, bu shuningdek shifrlangan bo'lsa drayvni qulfdan chiqaradi.

Avval bilish kerak bo'lgan uchta narsa:

- U o'rnatuvchi oladigan asosiy [oniy nusxa](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO dan o'rnatilgan mashinalarda mavjud.
- Zavod sozlamalariga qaytarish xavfsiz o'chirish emas. Shifrlanmagan drayvda u fayllaringizni o'chiradi, shifrlanganda esa u yerda bo'lgan narsani qayta shifrlamasdan parolni o'zgartiradi. Agar ma'lumotlar nozik bo'lsa, qayta o'rnatish va mashinani topshirishdan oldin drayv ishlab chiqaruvchisining xavfsiz o'chirish protsedurasidan foydalaning.
- Agar Secure Boot ni yoqqan bo'lsangiz, qaytarishdan oldin [uni o'chiring](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga ko'chirilgan mashina asl bootloader iga qaytadi, shuning uchun uning keyingi egasi Secure Boot ni boshidan sozlaydi.

## Imzolash Kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun yuklab olgan narsangiz Omarchy nashr qilgan narsa ekanligini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o'z ichiga oladi va kelajakdagi har qanday kalit o'zgarishi mashinangizga shu tarzda yetib keladi.

Har qanday ISO relizi uchun imzoni uning URL iga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Xitoy nashrining ISO lari o'rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringizni ishga tushirishdan oldin bootloader (Omarchy ni ishga tushiradigan kichik dastur) va kernel imzolanganligini tekshirishga majbur qiladi, shuning uchun buzilgan hech narsa yuklashda yuklana olmaydi. Sizga u kundalik foydalanish uchun kerak emas, lekin ba'zi o'yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U ko'pchilik Intel va AMD PC larida, shuningdek TPM 2.0, ARM SMMU va imzolangan ARM64 kernel (`linux-omarchy-efi-signed`, masalan qo'llab-quvvatlanadigan Snapdragon noutbuklari) bo'lgan UEFI ARM64 mashinalarida ishlaydi. U Mac larda, Raspberry Pi da, Steam Deck da, HP ZBook Ultra G3a 16 da yoki TPM 2.0 yoki UEFI Secure Boot kalit boshqaruvi bo'lmagan ARM mashinalarida mavjud emas. ZBook ga Secure Boot bilan ziddiyat qiladigan uyqu uchun yechim kerak.

Uni sozlashning eng oson yo'li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ bo'lib, u quyidagi hamma narsani bosib o'tishga yordam beradi va har bir qayta yuklashdan keyin qayta ochiladi. Agar bu menyu bandi u yerda bo'lmasa, Secure Boot bu o'rnatishda mavjud emas. Quyidagi qadamlar xuddi shu ishni qo'lda bajarishdir.

Bir nechta qadam UEFI sozlamalaringizda, ilgari BIOS deb atalgan proshivka sozlash ekranida amalga oshiriladi. `systemctl reboot --firmware-setup` to'g'ridan-to'g'ri unga qayta yuklanadi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan paytda gibernatsiya ishlamaydi.
- Ba'zi eski oniy nusxalarni tiklab bo'lmaydi.

Keyin bularning har birini tekshiring:

- **Windows BitLocker bilanmi?** Har qanday UEFI sozlamalarini o'zgartirishdan oldin [BitLocker ni to'xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va so'rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda **TPM 2.0** ni, kompyuteringizdagi xavfsizlik chipini (ko'pincha Intel PTT yoki AMD fTPM deb ataladi) va **IOMMU** ni yoqing, bu qurilmalar xotirada nimaga kira olishini to'sadi (Intel VT-d yoki AMD-Vi).
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz bunga ruxsat berishi kerak. Ba'zi noutbuklar, masalan ko'plab Razer Blade lar, bunga ruxsat bermaydi va hali Secure Boot dan foydalana olmaydi.
- **Qaysi bootloader?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlar o'rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni systemd-boot ga, Secure Boot kerak bo'lgan bootloader ga ko'chiradi. Bu ikki marta qayta yuklashni oladi va uni bekor qilib bo'lmaydi. Ko'chirish eski oniy nusxalaringizni o'chiradi va Windows yuklash menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z yuklash menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyorligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating ([Muammolarni bartaraf etish](#troubleshooting) ga qarang) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Boot ni sozlagan va uning kalitlarini saqlagan bo'lsangiz yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o'ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to'xtang va bu kalitlarni boshqaradigan odam bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko'rsatilgandek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchy ga qaytib, Secure Boot kalitlarini ro'yxatga oling:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da, `systemctl reboot --firmware-setup` bilan to'g'ridan-to'g'ri UEFI sozlamalariga qayta yuklang va Omarchy ni yuklashdan oldin **Secure Boot** ni **Enabled** qilib o'rnating. **Clear All Secure Boot Keys** dan keyingi birinchi yuklashda HP proshivkasi yangi ro'yxatga olingan kalitlarni bir marta o'chirib yuborishi mumkin (hatto to'g'ridan-to'g'ri UEFI ga kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko'rsatsa, saqlamasdan chiqing, bir marta yana ro'yxatga oling, keyin UEFI da **Secure Boot** ni yoqing. Boshqa modellarda normal qayta yuklang.

4. Ko'pchilik kompyuterlar bundan keyin Secure Boot ni o'zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** qilib o'rnating.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**barcha** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys** yoki **Reset BIOS Defaults** ni tanlamang. Menyu nomlari modellar orasida farq qiladi, shuning uchun topa olmasangiz kompyuteringiz qo'llanmasini tekshiring.

| Brend | Uni qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. Agar keyin grafik karta bo'lgan ish stolida ishga tushirishda ekran qora bo'lib qolsa, o'rniga monitorni anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib o'rnating, **Provision Factory Default Keys** ni o'chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib o'rnating, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBook da _Boot Options_): **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoqilgan holda qoldiring. |

### Windows va BitLocker

BitLocker Windows ning disk shifrlashi bo'lib, yuklash sozlamasi o'zgarganda tiklash kalitini talab qilishi mumkin. Shuning uchun agar Windows dan BitLocker bilan ham foydalansangiz, Secure Boot ni sozlash paytida uni to'xtatib turing. (Bu yerda to'xtatib turish yetarli. Omarchy ni Windows yoniga o'rnatish boshqacha: buning uchun BitLocker [butunlay o'chirilgan](04-dual-boot-install.md#bitlocker) bo'lishi kerak.)

Avval, 48 xonali tiklash kalitingizni ushbu kompyuterdan boshqa joyda saqlang. Keyin, har qanday UEFI sozlamalarini o'zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo'lganda, Windows ni kompyuteringizning o'z yuklash menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o'chirish

1. Agar Windows dan BitLocker bilan foydalansangiz, avval [uni to'xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot** ni **Disabled** qilib o'rnating.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Tuzatish |
|---|---|
| Tekshiruv DKMS modullarini tilga oladi | DKMS modullari kompyuteringiz o'zi qurgan drayverlar bo'lib, Secure Boot ularni yuklay olmaydi. U nomlagan `-dkms` paketini va `/var/lib/dkms` dagi uning qolgan papkasini olib tashlang yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlar `linux-omarchy` sizning yagona kernelingiz bo'lishini va yangilanishlardan ushlab qolinmasligini talab qiladi. |
| TPM 2.0 yo'q | UEFI sozlamalaringizda **TPM 2.0** (Intel PTT yoki AMD fTPM) ni yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Ro'yxatga olish paytida `immutable` kalit xatosi | Proshivkangiz faqat bitta kalitni tozalagan bo'lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo'lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** qilib o'rnating. |
| `extra signature` xatosi | `sbctl sign` kabi boshqa vosita Omarchy ning yuklash fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o'tilgan har bir yo'l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernelni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u loaderni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Zavod sozlamalariga qaytarish yoki oniy nusxani tiklash ishga tushishni rad etadi | Avval [Secure Boot ni o'chiring](#turn-off-secure-boot). |
