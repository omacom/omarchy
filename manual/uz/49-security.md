# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu _Real Dunyoda_ _Real Ish_ qilish uchun ishlata oladigan operatsion tizim bo‘lishi mo‘ljallangan, bunda noutbukni yo‘qotish xavfsizlik favqulodda holatiga olib kelmasligi kerak. Qutidan chiqqan holatidayoq, hech narsa sozlashingizga hojat bo‘lmasdan:

- **Hozirgi Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U standart Linux disk shifrlashi — LUKS dan foydalanadi. Kompyuteringiz yo‘qolsa yoki o‘g‘irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o‘rnatmalar shifrlashsiz sozlangan bo‘lishi mumkin.
- **Xavfsizlik devori yoqilgan.** Uy tarmog‘iga kerak bo‘ladigan ozgina narsadan tashqari, barcha kiruvchi trafik bloklangan. [Xavfsizlik devori](#the-firewall) bo‘limiga qarang.
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Omarchy asoslangan distributiv — Arch uzluksiz yangilanadigan distributivdir, shuning uchun har qanday zaiflik uchun tuzatish paketlangani zahoti mavjud bo‘ladi. `omarchy update` ni ishga tushiring — va u sizda.
- **Dasturiy ta’minotingiz manbalarning qisqa ro‘yxatidan keladi.** [Dasturiy ta’minotingiz qayerdan keladi](#where-your-software-comes-from) bo‘limiga qarang.

Ushbu bobning qolgan qismi siz o‘zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so‘rashi, mashinani boshqa birovga berish va Secure Boot. Barmoq izi va FIDO2 orqali kirish uchun [hardware authentication](38-hardware-authentication.md) bo‘limiga qarang.

## Parollaringizni o‘zgartirish

Shifrlangan o‘rnatmada ikkita parol bor: biri yuklanishda diskni ochadi, ikkinchisi tizimga kirish va `sudo` uchun. Sozlash ularni bir xil qiladi, va Omarchy menyusidagi (`Super + Space`) _Update > Password_ ikkalasini birgalikda o‘zgartiradi, shuning uchun ular bir xil bo‘lib qoladi. U joriy disk parolini, keyin yangisini so‘raydi, disk parolini o‘zgartiradi, so‘ngra kirish parolingizni ham shunga mos qilib belgilaydi.

- Disk shifrlashi yo‘q mashinada u faqat kirish parolingizni o‘zgartiradi.
- Agar o‘zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring. U hozir diskni ochadigan parolni so‘raydi, o‘zgartirishni yakunlaydi va kirish parolingizni shunga belgilaydi.
- Boshqa shifrlangan diskning parolini o‘zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba’zan `sudo` so‘rashni to‘xtatishini xohlaysiz, ko‘pincha AI agent siz uchun uzoq cho‘zilgan tizim ishini bajarayotganda. _Setup > Security > Passwordless Sudo_ qancha vaqtga ruxsat berishni so‘raydi: **15 daqiqa**, **1 Soat**, **1 Kun** yoki **Doimiy**. Ruxsat faol bo‘lgan paytda yuqori paneldagi boshqa indikatorlar yonida qizil ogohlantirish belgisi paydo bo‘ladi. Ruxsatni o‘chirish uchun uni bosing yoki buyruqni yana ishga tushiring. `omarchy sudo passwordless 30` bilan o‘zingizning daqiqalar soningizni (1 dan 1440 gacha) ham berishingiz, yoki `omarchy sudo passwordless permanent` dan foydalanishingiz mumkin.

Vaqtli ruxsat avtomatik ravishda tugaydi, jumladan muddatdan o‘tgan uyqudan uyg‘ongandan keyin darhol ham. Kompyuterni qayta yuklash uni erta tugatadi. Doimiy ruxsat qayta yuklashlardan keyin ham saqlanib qoladi va siz o‘chirguningizcha yoqilgan bo‘lib turadi.

Omarchy yangilanishi vaqtli ruxsatni erta tugatishi mumkin. Va agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz ruxsat o‘chirilganini anglatmaydi.

Bunga ochiq ko‘z bilan qarang: u yoqilgan paytda, foydalanuvchingiz sifatida ishlayotgan har qanday narsa so‘ralmasdan root sifatida har qanday ishni qila oladi. Aynan shu uning butun mohiyati, va aynan shu uning butun xavfi ham.

## Parolsiz kirish

Ba’zi mashinalar disk parolini yozadigan hech kim yo‘q holda ishga tushishi kerak: masofadagi mashina, uy serveri yoki siz agentga topshirgan mashina. _Setup > Security > Passwordless Login_ diskni ochadigan kalitni yuklanish tasviriga joylashtiradi, shuning uchun mashina **Keyingi yuklanish**, **Keyingi 3 ta yuklanish** yoki **Har doim** uchun to‘g‘ridan-to‘g‘ri ish stolingizga yuklanadi. Uyqudan uyg‘onish ham parolingizni so‘rashni to‘xtatadi. Uni o‘chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqilgan paytda, shifrlash endi mashinani uni olib ketgan odamdan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo‘lgan vaqtga yoqing. (Bunday mashinalarni qarovsiz o‘rnatish uchun [qarovsiz o‘rnatmalar](06-unattended-installs.md) bo‘limiga qarang.)

## SSH agent

Agar SSH kalitingizda parol iborasi bo‘lsa, siz har safar `ssh` yoki `git push` qilganingizda u so‘raladi. SSH agent ochilgan kalitni siz uchun saqlab turadi, shuning uchun parol iborasini bir marta yozasiz. Omarchy qutidan chiqqan holda uni ishga tushirmaydi, lekin uni yoqish bir qadamdir:

1. Omarchy menyusida _Setup > Security > SSH Agent_ ni tanlang.
2. Tizimdan chiqib, qayta kiring, shunda har bir ilova bu haqda biladi.

Parol iborasi bor kalitdan birinchi marta foydalanganingizda, uni so‘raydigan muloqot oynasi chiqadi, uni keyringingizda eslab qolish imkoniyati bilan, shunda sizdan yana so‘ralmaydi.

Uni o‘chirish uchun _Remove > Services > SSH Agent_ ni tanlang, va tizimdan chiqib, qayta kiring.

Agar SSH kalitlaringiz uchun 1Password dan foydalansangiz, sizga bu kerak emas. 1Password ning o‘z agenti bor.

## Xavfsizlik devori

Xavfsizlik devori sukut bo‘yicha yoqilgan va bir nechta istisnodan tashqari barcha kiruvchi trafikni bloklaydi:

| Ruxsat berilgan kiruvchi | Nima uchun |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (port 5353) | Printerlar va tarmog‘ingizdagi boshqa qurilmalarga bir-birini topishga imkon beradi. U kompyuteringiz nomini ham o‘sha yerda e’lon qiladi. |
| Ping, DHCP va UPnP discovery | UFW ning standart ruxsatlari, jumladan routeringizdan manzil olish |
| DNS queries from Docker containers | Faqat Docker bridge manzilida (172.17.0.1), kompyuterning o‘z resolverida, Docker o‘z konteynerlariga beradigan xususiy manzil oraliqlaridan qabul qilinadi |

Ochiq bo‘lishini kutishingiz mumkin bo‘lgan yana ikkita narsa qulflangan:

- **SSH o‘chirilgan**, siz uni _Setup > Security > SSHD_ orqali yoqguningizcha, u SSH kalitingizni avtorizatsiya qiladi, parol bilan kirishlarni o‘chiradi va shundan keyingina 22-portni ochadi (brute force ga qarshi tezlik cheklangan).
- **Docker tasodifan portlarni dunyoga ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo‘lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta’minotingiz qayerdan keladi

Sukut bo‘yicha, Omarchy faqat Arch ning o‘z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM ning) paketlarga va o‘zining Omarchy Package Repository siga tayanadi. Siz AUR dan dasturiy ta’minot o‘rnatishingiz mumkin, lekin asosiy o‘rnatma bunday qilmaydi. Faqat bir nechta ixtiyoriy o‘rnatmalar, masalan uchinchi tomon brauzerlari, AUR dan oladi.

Omarchy ning tarqatish infratuzilmasi (ISO lar, Omarchy paketlari, Arch mirror) Cloudflare ning CDN ida, uning DDoS himoyasi ortida joylashgan, bu uni mavjud qilib turadi. Hammasi imzolangan, [imzolash kalitlari](#signing-keys) bo‘limiga qarang.

## Ishlatgan mashinangizni boshqa birovga berish

Agar mashinangizni boshqa birovga berayotgan bo‘lsangiz, uni qayta o‘rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so‘ralsa disk shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o‘chirib tashlaydi, o‘rnatgandan beri qilgan barcha paketlaringiz va tizim o‘zgarishlaringizni tashlab yuboradi, va mashinaning identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va barchasini. Qayta ishga tushadigan narsa birinchi yuklanishdagi sozlash ustasi bo‘ladi, u yangi egasi o‘z ismini va parolni kiritishga tayyor bo‘ladi, bu, agar u shifrlangan bo‘lsa, diskni ham ochadi.

Avval bilish kerak bo‘lgan uchta narsa:

- U o‘rnatuvchi oladigan asosiy [snapshot](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO dan o‘rnatilgan mashinalarda mavjud.
- Factory reset xavfsiz o‘chirish emas. Shifrlanmagan diskda u fayllaringizni o‘chiradi, shifrlanganida esa u yerda bo‘lgan narsani qayta shifrlamasdan parolni o‘zgartiradi. Agar ma’lumotlar hassos bo‘lgan bo‘lsa, qayta o‘rnatish va mashinani topshirishdan oldin disk ishlab chiqaruvchisining xavfsiz o‘chirish protsedurasidan foydalaning.
- Agar Secure Boot ni yoqqan bo‘lsangiz, reset dan oldin uni [o‘chiring](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga ko‘chirilgan mashina asl bootloader iga qaytadi, shuning uchun uning keyingi egasi Secure Boot ni boshidan sozlaydi.

## Imzolash kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun siz yuklab olgan narsangiz Omarchy nashr etgan narsa ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o‘z ichiga oladi, va kelajakdagi har qanday kalit o‘zgarishi mashinangizga shu orqali yetib keladi.

Har qanday ISO relizi uchun imzoni uning URL siga `.sig` qo‘shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Xitoy nashrining ISO lari buning o‘rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringizni bootloader (Omarchy ni ishga tushiradigan kichik dastur) va kernel ishga tushirishdan oldin imzolanganini tekshirishga majbur qiladi, shuning uchun yuklanishda buzilgan hech narsa yuklana olmaydi. Sizga u kundalik foydalanish uchun kerak emas, lekin ba’zi o‘yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U ko‘pchilik Intel va AMD PC larida, va TPM 2.0, ARM SMMU va imzolangan ARM64 kernel (`linux-omarchy-efi-signed`, masalan qo‘llab-quvvatlanadigan Snapdragon noutbuklari) bo‘lgan UEFI ARM64 mashinalarida ishlaydi. U Mac larda, Raspberry Pi da, Steam Deck da, HP ZBook Ultra G3a 16 da, yoki TPM 2.0 yoki UEFI Secure Boot kalitlarini boshqarishi yo‘q ARM mashinalarida mavjud emas. ZBook ga Secure Boot bilan zid keladigan uyqu uchun vaqtinchalik yechim kerak.

Uni sozlashning eng oson yo‘li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ bo‘lib, u sizni quyidagi hamma narsa orqali olib boradi va har bir qayta yuklashdan keyin qayta ochiladi. Agar o‘sha menyu elementi u yerda bo‘lmasa, Secure Boot ushbu o‘rnatmada mavjud emas. Quyidagi qadamlar xuddi shu narsani qo‘lda qilishdir.

Bir nechta qadam UEFI sozlamalaringizda, ilgari BIOS deb atalgan firmware sozlash ekranida sodir bo‘ladi. `systemctl reboot --firmware-setup` to‘g‘ridan-to‘g‘ri unga qayta yuklaydi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan paytda Hibernation ishlamaydi.
- Ba’zi eski snapshot larni tiklab bo‘lmaydi.

Keyin bularning har birini tekshiring:

- **BitLocker li Windows bormi?** UEFI sozlamalaringizda biror narsani o‘zgartirishdan oldin [BitLocker ni to‘xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va u so‘rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi **TPM 2.0** ni (ko‘pincha Intel PTT yoki AMD fTPM deb ataladi), va qurilmalar xotirada nimaga yeta olishini to‘sadigan **IOMMU** ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz bunga imkon berishi kerak. Ba’zi noutbuklar, masalan ko‘plab Razer Blade lar, imkon bermaydi, va hali Secure Boot dan foydalana olmaydi.
- **Qaysi bootloader?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlar o‘rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Boot kerak qiladigan bootloader — systemd-boot ga ko‘chiradi. Bu ikkita qayta yuklashni oladi va uni bekor qilib bo‘lmaydi. Ko‘chirish eski snapshot laringizni o‘chiradi, va Windows yuklanish menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o‘z yuklanish menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyormi yoki yo‘qligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chop etmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating ([Troubleshooting](#troubleshooting) bo‘limiga qarang) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Boot ni sozlagan va uning kalitlarini saqlagan bo‘lsangiz, yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o‘ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to‘xtang va o‘sha kalitlarni kim boshqarishi bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to‘xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko‘rsatilganidek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchy ga qaytib, Secure Boot kalitlarini yozdiring:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da, `systemctl reboot --firmware-setup` bilan to‘g‘ridan-to‘g‘ri UEFI sozlamalariga qayta yuklang va Omarchy ni yuklashdan oldin **Secure Boot** ni **Enabled** qilib belgilang. **Clear All Secure Boot Keys** dan keyingi darhol birinchi yuklanishda, HP firmware yangi yozdirilgan kalitlarni bir marta o‘chirib tashlashi mumkin (hatto to‘g‘ridan-to‘g‘ri UEFI ga kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko‘rsatsa, saqlamasdan chiqing, bir marta yana yozdiring, keyin UEFI da **Secure Boot** ni yoqing. Boshqa modellarda, odatdagidek qayta yuklang.

4. Ko‘pchilik kompyuterlar bundan keyin Secure Boot ni o‘zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida, **OS Type** ni ham **Windows UEFI Mode** qilib belgilang.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, Windows ga yuklaning va uni [qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**all** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys** yoki **Reset BIOS Defaults** ni tanlamang. Menyu nomlari modellar orasida farq qiladi, shuning uchun uni topa olmasangiz kompyuteringiz qo‘llanmasini tekshiring.

| Brand | Uni qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. Agar bundan keyin grafik kartali desktop da ishga tushishda ekran qora bo‘lib qolsa, monitorni buning o‘rniga anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba’zi modellarda, **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, **Provision Factory Default Keys** ni o‘chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo‘q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBook da _Boot Options_): **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoqilgan holda qoldiring. |

### Windows va BitLocker

BitLocker Windows ning disk shifrlashi, va yuklanish sozlamasi o‘zgarganda u tiklash kalitini talab qilishi mumkin. Shuning uchun agar siz Windows dan BitLocker bilan ham foydalansangiz, Secure Boot ni sozlayotganingizda uni to‘xtatib turing. (Bu yerda to‘xtatib turish yetarli. Omarchy ni Windows yoniga o‘rnatish boshqacha: buning uchun BitLocker [butunlay o‘chirilishi](04-dual-boot-install.md#bitlocker) kerak.)

Avval, 48 xonali tiklash kalitingizni ushbu kompyuterdan boshqa joyda saqlang. Keyin, biror UEFI sozlamasini o‘zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo‘lganingizda, Windows ni kompyuteringizning o‘z yuklanish menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o‘chirish

1. Agar Windows dan BitLocker bilan foydalansangiz, avval uni [to‘xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot** ni **Disabled** qilib belgilang.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, Windows ga yuklaning va uni [qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Tuzatish |
|---|---|
| Tekshiruv DKMS modullarini tilga oladi | DKMS modullari kompyuteringiz o‘zi qurgan drayverlar, va Secure Boot ularni yuklay olmaydi. U nomlaydigan `-dkms` paketini va uning `/var/lib/dkms` dagi qolgan papkasini olib tashlang, yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlarga `linux-omarchy` sizning yagona kernelingiz bo‘lishi, va yangilanishlardan ushlab turilmasligi kerak. |
| TPM 2.0 yo‘q | UEFI sozlamalaringizda **TPM 2.0** ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo‘lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Yozdirish paytida `immutable` kalit xatosi | Firmwareingiz faqat bitta kalitni tozalagan bo‘lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo‘lsangiz, **all** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida, **OS Type** ni ham **Windows UEFI Mode** qilib belgilang. |
| `extra signature` xatosi | Boshqa vosita, masalan `sbctl sign`, Omarchy ning yuklanish fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o‘tilgan har bir yo‘l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernelni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o‘rnating. Agar u loaderni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Factory reset yoki snapshot ni tiklash ishga tushishdan bosh tortadi | Avval [Secure Boot ni o‘chiring](#turn-off-secure-boot). |
