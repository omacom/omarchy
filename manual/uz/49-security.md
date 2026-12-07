# Xavfsizlik

Omarchy xavfsizlikka juda jiddiy qaraydi. Bu siz _Real Dunyoda_ _Real Ish_ qilish uchun ishlatishingiz mumkin bo'lgan operatsion tizim bo'lishi uchun mo'ljallangan, shuning uchun noutbukni yo'qotish xavfsizlik favqulodda holatiga olib kelmasligi kerak. Qutidan chiqqan holda, siz hech narsa sozlashingiz shart emas:

- **Joriy Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U Linux disk shifrlashining standarti bo'lgan LUKS dan foydalanadi. Agar kompyuteringiz yo'qolsa yoki o'g'irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o'rnatishlar shifrlashsiz sozlangan bo'lishi mumkin.
- **Firewall yoqilgan.** Uy tarmog'iga kerak bo'lgan ozgina narsadan tashqari, barcha kiruvchi trafik bloklanadi. Qarang: [firewall](#the-firewall).
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Omarchy asoslangan Arch distributivi rolling distributivdir, shuning uchun har qanday zaiflik uchun tuzatish paketlangan zahoti mavjud bo'ladi. `omarchy update` ni ishga tushiring va u sizda bo'ladi.
- **Dasturiy ta'minotingiz qisqa manbalar ro'yxatidan keladi.** Qarang: [dasturiy ta'minotingiz qayerdan kelishi](#where-your-software-comes-from).

Ushbu bobning qolgan qismi siz o'zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so'rashi, mashinani boshqaga berish va Secure Boot. Barmoq izi va FIDO2 bilan kirish uchun qarang: [apparat autentifikatsiyasi](38-hardware-authentication.md).

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda ikkita parol bor: biri yuklanishda drayv qulfini ochadi, ikkinchisi kirish va `sudo` uchun. Sozlash ularni bir xil qiladi va Omarchy menyusidagi (`Super + Space`) _Update > Password_ ikkalasini ham birgalikda o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi. U joriy drayv parolini, keyin yangi parolni so'raydi, drayv parolini o'zgartiradi va keyin kirish parolingizni unga mos qilib o'rnatadi.

- Drayv shifrlashi bo'lmagan mashinada u faqat kirish parolingizni o'zgartiradi.
- Agar o'zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring. U hozir drayv qulfini ochadigan parolni so'raydi, o'zgartirishni tugatadi va kirish parolingizni unga o'rnatadi.
- Boshqa shifrlangan drayvning parolini o'zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba'zan siz `sudo` so'rashni to'xtatishini xohlaysiz, ko'pincha AI agenti siz uchun uzoq muddatli tizim ishlarini bajarayotganda. _Setup > Security > Passwordless Sudo_ kirishga qancha vaqt ruxsat berishni so'raydi: **15 daqiqa**, **1 Soat**, **1 Kun** yoki **Doimiy**. Kirish faol bo'lsa, yuqori paneldagi boshqa ko'rsatkichlar yonida qizil ogohlantirish belgisi paydo bo'ladi. Kirishni o'chirish uchun uni bosing yoki buyruqni yana ishga tushiring. Shuningdek, `omarchy security passwordless sudo 30` bilan o'zingizning daqiqalar soningizni (1 dan 1440 gacha) berishingiz yoki `omarchy security passwordless sudo permanent` dan foydalanishingiz mumkin.

Vaqtli kirish avtomatik ravishda tugaydi, shu jumladan muddatni kesib o'tgan uyqudan uyg'ongandan so'ng darhol. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy kirish qayta yuklanishlardan keyin ham saqlanib qoladi va siz uni o'chirmaguningizcha yoqilgan bo'lib qoladi.

Omarchy yangilanishi vaqtli kirishni erta tugatishi mumkin. Va agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz kirish o'chirilganligini anglatmaydi.

Bunga ochiq ko'z bilan qarang: u yoqilgan bo'lsa, sizning foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Aynan shuning uchun u kerak va aynan shuning uchun u xavfli.

## Parolsiz kirish

Ba'zi mashinalar disk parolini yozadigan hech kim bo'lmagan holda ishga tushishi kerak: masofaviy mashina, uy serveri yoki siz agentga bergan mashina. _Setup > Security > Passwordless Login_ disk qulfini ochadigan kalitni yuklash tasviriga joylaydi, shuning uchun mashina **Keyingi yuklanish**, **Keyingi 3 yuklanish** yoki **Har doim** uchun to'g'ridan-to'g'ri ish stolingizga yuklanadi. Uyqudan uyg'onish ham parolingizni so'rashni to'xtatadi. Uni o'chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqilgan bo'lsa, shifrlash mashinani uni olib ketgan odamdan endi himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqt davomida yoqing. (Bunday mashinalarni nazoratsiz o'rnatish uchun qarang: [nazorat talab qilmaydigan o'rnatishlar](06-unattended-installs.md).)

## SSH agenti

Agar SSH kalitingizda parol iborasi bo'lsa, har safar `ssh` yoki `git push` qilganingizda sizdan u so'raladi. SSH agenti siz uchun qulfi ochilgan kalitni ushlab turadi, shuning uchun siz parol iborasini bir marta kiritasiz. Omarchy sukut bo'yicha uni ishga tushirmaydi, lekin uni yoqish bir qadamdir:

1. Omarchy menyusida _Setup > Security > SSH Agent_ ni tanlang.
2. Chiqib, qayta kiring, shunda har bir ilova bu haqda biladi.

Parol iborasi bo'lgan kalitdan birinchi marta foydalanganingizda, uni so'raydigan dialog paydo bo'ladi, uni kalitlar halqangizda eslab qolish imkoniyati bilan, shunda sizdan yana so'ralmaydi.

Uni o'chirish uchun _Remove > Services > SSH Agent_ ni tanlang va chiqib, qayta kiring.

Agar SSH kalitlaringiz uchun 1Password dan foydalansangiz, sizga bu kerak emas. 1Password ning o'z agenti bor.

## Firewall

Firewall sukut bo'yicha yoqilgan va bir nechta istisnolardan tashqari barcha kiruvchi trafikni bloklaydi:

| Ruxsat berilgan kirish | Sababi |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (port 5353) | Printerlar va tarmog'ingizdagi boshqa qurilmalarga bir-birini topish imkonini beradi. Shuningdek, u erda kompyuteringiz nomini e'lon qiladi. |
| Ping, DHCP va UPnP discovery | UFW ning standart ruxsatlari, shu jumladan routeringizdan manzil olish |
| Docker konteynerlaridan DNS so'rovlari | Faqat Docker bridge manzilida (172.17.0.1), kompyuterning o'z rezolverida, Docker o'z konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi |

Siz ochiq bo'lishini kutishingiz mumkin bo'lgan yana ikkita narsa qulflangan:

- **SSH o'chirilgan** siz uni _Setup > Security > SSHD_ orqali yoqmaguningizcha, bu sizning SSH kalitingizga ruxsat beradi, parol bilan kirishlarni o'chiradi va shundan keyingina port 22 ni ochadi (qo'pol kuch hujumlariga qarshi tezligi cheklangan).
- **Docker tasodifan dunyoga portlarni ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo'lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlashidan foydalanadi.

## Dasturiy ta'minotingiz qayerdan keladi

Sukut bo'yicha, Omarchy faqat Arch ning o'z core/extra/multilib repozitoriylaridan (ARM mashinalarida Arch Linux ARM nikidan) va o'zining Omarchy Package Repository sidan paketlarga tayanadi. Siz AUR dan dasturiy ta'minot o'rnatishingiz mumkin, lekin asosiy o'rnatish buni qilmaydi. Faqat bir nechta ixtiyoriy o'rnatishlar, masalan, uchinchi tomon brauzerlari, AUR dan oladi.

Omarchy ning tarqatish infratuzilmasi (ISO lar, Omarchy paketlari, Arch mirrori) Cloudflare CDN da, uning DDoS himoyasi orqasida joylashgan bo'lib, bu uning mavjudligini ta'minlaydi. Hamma narsa imzolangan, qarang: [imzolash kalitlari](#signing-keys).

## Foydalanilgan mashinani boshqaga berish

Agar mashinangizni boshqa birovga berayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` ni yozing, so'ralsa drayv shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chirib tashlaydi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgartirishlaringizni tashlab yuboradi va mashinaning identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va hammasi. Qayta yuklanganda birinchi yuklashdagi sozlash ustasi paydo bo'ladi, yangi egasi o'z ismini va parolini kiritishga tayyor, bu shuningdek, agar drayv shifrlangan bo'lsa, uning qulfini ochadi.

Avval bilish kerak bo'lgan uchta narsa:

- U o'rnatuvchi oladigan asosiy [oniy nusxa](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO dan o'rnatilgan mashinalarda mavjud.
- Factory reset xavfsiz o'chirish emas. Shifrlanmagan drayvda u fayllaringizni o'chiradi va shifrlangan drayvda u erda bo'lgan narsani qayta shifrlamasdan parolni o'zgartiradi. Agar ma'lumotlar nozik bo'lgan bo'lsa, mashinani qayta o'rnatish va berishdan oldin drayv ishlab chiqaruvchisining xavfsiz o'chirish protsedurasidan foydalaning.
- Agar Secure Boot ni yoqqan bo'lsangiz, reset dan oldin [uni o'chiring](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga ko'chirilgan mashina asl yuklagichiga qaytadi, shuning uchun uning keyingi egasi Secure Boot ni boshidan sozlaydi.

## Imzolash kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun siz yuklab olgan narsa Omarchy nashr qilgan narsa ekanligini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o'z ichiga oladi va kelajakdagi har qanday kalit o'zgarishi mashinangizga shu orqali yetib boradi.

Har qanday ISO relizi uchun imzoni uning URL manziliga `.sig` qo'shish orqali topishingiz mumkin, masalan, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China edition ISO lari o'rniga `omarchy-cn` bilan boshlanadi, masalan, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringizga yuklagich (Omarchy ni ishga tushiradigan kichik dastur) va kernel ularni ishga tushirishdan oldin imzolanganligini tekshirish imkonini beradi, shuning uchun yuklanishda buzilgan hech narsa yuklana olmaydi. Sizga kundalik foydalanish uchun u kerak emas, lekin ba'zi o'yinlarga kerak, masalan, [Fortnite](23-gaming.md#fortnite).

U ko'pgina Intel va AMD PC larda va TPM 2.0, ARM SMMU va imzolangan ARM64 kernel (`linux-omarchy-efi-signed`, masalan, qo'llab-quvvatlanadigan Snapdragon noutbuklari) bo'lgan UEFI ARM64 mashinalarida ishlaydi. U Mac larda, Raspberry Pi da, Steam Deck da, HP ZBook Ultra G3a 16 da yoki TPM 2.0 yoki UEFI Secure Boot kalitlarini boshqarish bo'lmagan ARM mashinalarida mavjud emas. ZBook ga Secure Boot bilan zid keladigan uyqu uchun vaqtinchalik yechim kerak.

Uni sozlashning eng oson yo'li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ dir, u quyidagi hamma narsani bosqichma-bosqich o'tkazadi va har bir qayta yuklashdan keyin qayta ochiladi. Agar ushbu menyu elementi u erda bo'lmasa, Secure Boot ushbu o'rnatishda mavjud emas. Quyidagi qadamlar xuddi shu narsani qo'lda qilishdir.

Bir nechta qadamlar UEFI sozlamalaringizda, ilgari BIOS deb atalgan firmware sozlash ekranida amalga oshiriladi. `systemctl reboot --firmware-setup` to'g'ridan-to'g'ri unga qayta ishga tushiradi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan bo'lsa, Hibernation ishlamaydi.
- Ba'zi eski oniy nusxalarni tiklab bo'lmaydi.

Keyin ularning har birini tekshiring:

- **BitLocker li Windows?** UEFI sozlamalaringizda biror narsani o'zgartirishdan oldin [BitLocker ni to'xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va agar so'rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi **TPM 2.0** ni (ko'pincha Intel PTT yoki AMD fTPM deb ataladi) va qurilmalar xotirada nimaga kira olishini to'sadigan **IOMMU** ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz bunga ruxsat berishi kerak. Ba'zi noutbuklar, masalan, ko'plab Razer Blades, ruxsat bermaydi va Secure Boot dan hali foydalana olmaydi.
- **Hali MBR diskli Limine damisiz?** Omarchy Secure Boot uchun systemd-boot ga o'tishidan oldin, EFI system partition ni ushlab turgan disk GPT dan foydalanishi kerak. Agar u MBR (`dos`) ni topsa, o'tish o'zgartirishlar qilishdan oldin to'xtaydi.
- **Qaysi yuklagich?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlar o'rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Boot kerak bo'lgan yuklagich systemd-boot ga ko'chiradi. Bu ikkita qayta yuklashni oladi va uni bekor qilib bo'lmaydi. Ko'chirish eski oniy nusxalaringizni o'chiradi va Windows yuklash menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z yuklash menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyorligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chop etmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating (qarang: [Muammolarni bartaraf etish](#troubleshooting)) va tekshiruvni yana ishga tushiring.

2. Agar siz Omarchy Secure Boot ni allaqachon sozlagan bo'lsangiz va uning kalitlarini saqlagan bo'lsangiz yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o'ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu erda to'xtang va o'sha kalitlarni boshqaradigan odam bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko'rsatilganidek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchy ga qaytib, Secure Boot kalitlarini yozing:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da `systemctl reboot --firmware-setup` bilan to'g'ridan-to'g'ri UEFI sozlamalariga qayta yuklang va Omarchy ni yuklashdan oldin **Secure Boot** ni **Enabled** ga o'rnating. **Clear All Secure Boot Keys** dan so'ng darhol birinchi yuklanishda HP firmware yangi yozilgan kalitlarni bir marta o'chirib tashlashi mumkin (hatto to'g'ridan-to'g'ri UEFI ga kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko'rsatsa, saqlamasdan chiqing, yana bir marta yozing, keyin UEFI da **Secure Boot** ni yoqing. Boshqa modellarda oddiy qayta yuklang.

4. Ko'pgina kompyuterlar bundan keyin Secure Boot ni o'zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida shuningdek **OS Type** ni **Windows UEFI Mode** ga o'rnating.

5. U ishlayotganligini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**Barcha** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys** yoki **Reset BIOS Defaults** ni tanlamang. Menyu nomlari modellar orasida farq qiladi, shuning uchun agar uni topa olmasangiz, kompyuteringiz qo'llanmasini tekshiring.

| Brend | Qayerdan topiladi |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. Agar keyin ish stolida grafik karta bilan ishga tushirishda ekran qora bo'lib qolsa, monitorni o'rniga anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, **Provision Factory Default Keys** ni o'chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBook da _Boot Options_): **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoqilgan holda qoldiring. |

### Windows va BitLocker

BitLocker Windows ning disk shifrlashidir va yuklash sozlamalari o'zgarganda u tiklash kalitini talab qilishi mumkin. Shuning uchun agar siz Windows dan BitLocker bilan ham foydalansangiz, Secure Boot ni sozlayotganingizda uni to'xtatib turing. (Bu erda to'xtatib turish etarli. Omarchy ni Windows yoniga o'rnatish boshqacha: buning uchun BitLocker [butunlay o'chirilishi](04-dual-boot-install.md#bitlocker) kerak.)

Avval, 48 xonali tiklash kalitingizni ushbu kompyuterdan boshqa joyda saqlang. Keyin, har qanday UEFI sozlamalarini o'zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo'lganingizda, Windows ni kompyuteringizning o'z yuklash menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o'chirish

1. Agar Windows dan BitLocker bilan foydalansangiz, avval [uni to'xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot** ni **Disabled** ga o'rnating.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Tuzatish |
|---|---|
| Tekshiruv DKMS modullarini eslatadi | DKMS modullari kompyuteringiz o'zi qurgan drayverlardir va Secure Boot ularni yuklay olmaydi. U nomlagan `-dkms` paketini va `/var/lib/dkms` dagi uning qolgan papkasini olib tashlang yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan, `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlarga `linux-omarchy` sizning yagona kernelingiz bo'lishi va yangilanishlardan ushlab qolinmasligi kerak. |
| TPM 2.0 yo'q | UEFI sozlamalaringizda **TPM 2.0** ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Yozish paytida `immutable` kalit xatosi | Firmwareingiz faqat bitta kalitni tozalagan bo'lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo'lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida shuningdek **OS Type** ni **Windows UEFI Mode** ga o'rnating. |
| `extra signature` xatosi | `sbctl sign` kabi boshqa vosita Omarchy ning yuklash fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o'tilgan har bir yo'l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernelni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u yuklagichni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Factory reset yoki oniy nusxani tiklash ishga tushirishdan bosh tortadi | Avval [Secure Boot ni o'chiring](#turn-off-secure-boot). |
