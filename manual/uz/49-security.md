# Xavfsizlik

Omarchy xavfsizlikka juda jiddiy yondashadi. Bu _Real Work_ ni _Real World_ da bajarish uchun ishlatishingiz mumkin bo'lgan operatsion tizim bo'lishi mo'ljallangan, bunda noutbukni yo'qotish xavfsizlik bo'yicha favqulodda holatga olib kelmasligi kerak. Qutidan chiqqan holda, siz hech narsani sozlashingiz shart emas:

- **Amaldagi Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U Linux disk shifrlashining standarti bo'lgan LUKS dan foydalanadi. Kompyuteringiz yo'qolsa yoki o'g'irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o'rnatishlar shifrlashsiz o'rnatilgan bo'lishi mumkin.
- **Firewall yoqilgan.** Uy tarmog'iga kerak bo'lgan ozgina narsadan tashqari, barcha kiruvchi trafik bloklanadi. [Firewall](#the-firewall) ga qarang.
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Omarchy qurilgan tarqatish bo'lgan Arch rolling tarqatishdir, shuning uchun har qanday zaiflik uchun tuzatish paketlangan zahoti mavjud bo'ladi. `omarchy update` ni ishga tushiring va u sizda bo'ladi.
- **Dasturiy ta'minotingiz manbalarning qisqa ro'yxatidan keladi.** [Dasturiy ta'minotingiz qayerdan kelishi](#where-your-software-comes-from) ga qarang.

Ushbu bobning qolgan qismi siz o'zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so'rashi, mashinani qanday topshirish va Secure Boot. Barmoq izi va FIDO2 orqali kirish uchun [apparat autentifikatsiyasi](38-hardware-authentication.md) ga qarang.

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda ikkita parol bor: biri yuklanishda diskni ochadi, ikkinchisi kirish va `sudo` uchun. O'rnatish ularni bir xil qiladi, va Omarchy menyusidagi (`Super + Space`) _Yangilash > Parol_ ikkalasini birga o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi. U joriy disk parolini, keyin yangi parolni so'raydi, disk parolini o'zgartiradi, so'ngra kirish parolingizni unga mos qilib o'rnatadi.

- Disk shifrlashi bo'lmagan mashinada u faqat kirish parolingizni o'zgartiradi.
- Agar o'zgartirish uzilib qolsa, _Yangilash > Parol_ ni yana ishga tushiring. U hozir diskni ochadigan parolni so'raydi, o'zgartirishni tugatadi va kirish parolingizni o'shanga o'rnatadi.
- Boshqa shifrlangan diskning parolini o'zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba'zan siz `sudo` so'rashni to'xtatishini xohlaysiz, ko'pincha AI agent siz uchun uzoq tizim ishini bajarayotganda. _Sozlash > Xavfsizlik > Parolsiz Sudo_ kirishga qancha vaqt ruxsat berishni so'raydi: **15 daqiqa**, **1 soat**, **1 kun** yoki **Doimiy**. Kirish faol bo'lgan paytda yuqori paneldagi boshqa ko'rsatkichlar yonida qizil ogohlantirish belgisi paydo bo'ladi. Kirishni o'chirish uchun uni bosing yoki buyruqni yana ishga tushiring. `omarchy security passwordless sudo 30` bilan o'zingizning daqiqalar soningizni (1 dan 1440 gacha) ham berishingiz mumkin, yoki `omarchy security passwordless sudo permanent` dan foydalaning.

Vaqtli kirish avtomatik tugaydi, muddatni kesib o'tgan to'xtatib turishdan keyingi uyg'onishdan darhol keyin ham. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy kirish qayta yuklanishlardan omon qoladi va siz o'chirmaguningizcha yoqilgan bo'lib qoladi.

Omarchy yangilanishi vaqtli kirishni erta tugatishi mumkin. Va agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz kirish o'chirilganligini anglatmaydi.

Bu borada ko'zingiz ochiq bo'lsin: u yoqilgan paytda, foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Maqsad ham shu, xavf ham shu.

## Parolsiz kirish

Ba'zi mashinalar disk parolini yozadigan hech kim bo'lmagan holda ishga tushishi kerak: uzoqdagi mashina, uy serveri yoki agentga topshirgan mashinangiz. _Sozlash > Xavfsizlik > Parolsiz kirish_ diskni ochadigan kalitni yuklash obraziga joylashtiradi, shuning uchun mashina **Keyingi yuklanish**, **Keyingi 3 yuklanish** yoki **Har doim** uchun to'g'ridan-to'g'ri ish stolingizga yuklanadi. Uyqudan uyg'onish ham parolingizni so'rashni to'xtatadi. Uni o'chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqilgan paytda, shifrlash mashinani uni olib ketgan odamdan endi himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing. (Bunday mashinalarni qo'lsiz o'rnatish uchun [qarovsiz o'rnatishlar](06-unattended-installs.md) ga qarang.)

## SSH kalitlari

TPM, 2016 yildan beri ko'pchilik noutbuklarga o'rnatilgan xavfsizlik chipiga ega har bir kompyuter, o'sha chipga bog'langan o'z SSH kalitiga ega bo'lishi mumkin. Hech qanday maxfiy narsa kompyuterlaringiz orasida hech qachon ko'chirilmaydi, va noutbukni yo'qotish bitta kalitni olib tashlashni anglatadi. Bu kompyuterning ochiq kalitini ko'rish uchun `omarchy security ssh key` ni ishga tushiring. Birinchi marta u bittasini yaratadi.

Kalit parol iborasisiz yoki so'rovsiz ishlaydi, va uning fayli boshqa har qanday mashinada foydasiz, shuning uchun uni ko'chirib olib, boshqa joyda ishlatib bo'lmaydi. Bu kompyuterda siz sifatida ishlaydigan dastur u ishlayotgan paytda undan hali ham foydalanishi mumkin. TPM kalitlari Ed25519 emas, ECDSA bo'lib, GitHub va OpenSSH ikkalasi ham buni qabul qiladi.

TPM bo'lmagan kompyuter, masalan Apple Silicon Mac, Omarchy dan kalit olmaydi. O'zingiznikini parol iborasi bilan olib keling.

Kalitni kompyuterlaringiz orasida ishlatish uchun SSH menyusida Publish va Revoke ni ko'rsatish uchun `gh auth login` bilan kiring.

1. Har bir kompyuterda _Sozlash > Xavfsizlik > SSH > SSH kalitini GitHub ga e'lon qilish_ ni tanlang, yoki `omarchy security ssh publish` ni ishga tushiring. Agar hali kalit bo'lmasa, u kalit yaratadi, uni nusxalaydi va uni qo'shish uchun GitHub sahifasini ochadi. Uni kompyuter nomi bilan sarlavhalang, shuning uchun ularni bir-biridan ajrata olasiz. `git push` ni SSH orqali bajarish imkonini ham shu beradi.
2. Kirishni xohlagan kompyuteringizda _Sozlash > Xavfsizlik > SSH > SSH orqali kirishga ruxsat berish_ ni tanlang va kalitlaringizni GitHub dan olishni tanlang.
3. Kompyuter qo'shsangiz yoki uni iste'foga chiqarsangiz, kiradigan kompyuterlaringizda _Sozlash > Xavfsizlik > SSH > SSH kalitlarini GitHub dan sinxronlash_ ni tanlang (yoki `omarchy security ssh sync` ni ishga tushiring). U o'shandan beri e'lon qilingan kalitlarni qo'shadi va GitHub dan o'chirgan kalitlaringizni olib tashlaydi. Qo'lda qo'shgan kalitlaringizga tegilmaydi. Har bir hisob uning GitHub hisob ID siga biriktirilgan, shuning uchun boshqa birov foydalanuvchi nomingizni egallab olsa, sinxronlash ularning kalitlarini kiritishdan ko'ra rad etadi. O'z hisobingiz nomini o'zgartirgandan keyin, yangi nomni sinxronlang.

Kompyuterni iste'foga chiqarish yoki yo'qotgan kompyuteringizni uzish uchun _Sozlash > Xavfsizlik > SSH > GitHub da SSH kalitini bekor qilish_ ni tanlang (yoki `omarchy security ssh revoke` ni ishga tushiring). U GitHub dagi kalitlaringiz sahifasini ochadi va bu kompyuterning barmoq izini ko'rsatadi, shuning uchun to'g'ri kalitni o'chirishingiz mumkin, so'ngra 3-qadamdagidek sinxronlang. Agar GitHub hisobingizdagi oxirgi kalitni o'chirsangiz, sinxronlash sizni tashqarida qoldirishdan ko'ra rad etadi, shuning uchun uning `github:` qatorini `~/.ssh/authorized_keys` dan qo'lda olib tashlang.

Agar sinxronlangan hisobdagi har bir kalitda allaqachon mahalliy SSH cheklovlari bo'lsa, sinxronlash uning GitHub hisob ID sini `~/.ssh/authorized_keys` dagi `# omarchy-ssh-sync` izohida yozib qo'yadi. Cheklangan kalitlaringizni saqlab qolib, sinxronlashni to'xtatish uchun o'sha izohni olib tashlang.

GitHub u bilan bir yil davomida ishlatilmagan kalitlarni olib tashlaydi. Faqat boshqa kompyuterlaringizga kiradigan kompyuter shu tarzda tushib qoladi, va keyingi sinxronlash uning kirishini olib tashlaydi.

## SSH agenti

TPM bo'lgan kompyuterda Omarchy qutidan chiqqan holda SSH agentini ishga tushiradi: bu kompyuterning kalitini saqlaydigan TPM agenti. `ssh-add` bilan qo'shadigan boshqa kalitlaringiz uning orqasida OpenSSH ning o'z agentiga o'tadi, shuning uchun bitta agent ikkalasiga ham xizmat qiladi, va siz kirishda kalitning parol iborasini bir marta yozasiz.

Agar oldin eski gcr agentini o'rnatgan bo'lsangiz, Omarchy uni o'z holicha qoldirdi. O'tish uchun _Sozlash > Xavfsizlik > SSH > SSH ni TPM ga o'tkazish_ ni tanlang, so'ngra chiqing va qayta kiring. U bu kompyuterning kalitini yaratadi, va agar `~/.ssh/config` ssh ni gcr ga yuborsa, u o'sha qatorni TPM agentiga yo'naltiradi va eski faylni `~/.ssh/config.bak` sifatida saqlaydi. gcr kalit halqangizdan ochadigan kalitni ochish uchun har bir kirishdan keyin `ssh-add path/to/private-key` ni ishga tushiring.

Agar SSH uchun 1Password dan foydalansangiz, uning `~/.ssh/config` dagi `IdentityAgent` qatori ssh ni bu kompyuterning kalitidan o'tkazib yuboradi, va `omarchy security ssh key` shuni aytadi. TPM kalitini ishlatish uchun o'sha qatorni olib tashlang, yoki ikkalasini ham saqlang: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` TPM agentiga 1Password kalitlariga ham yetishiga qanday ruxsat berishni ko'rsatadi.

## Firewall

Firewall sukut bo'yicha yoqilgan va barcha kiruvchi trafikni bloklaydi, bir nechta istisnolar bilan:

| Ruxsat berilgan kirish | Sababi |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (port 5353) | Printerlar va tarmog'ingizdagi boshqa qurilmalarga bir-birini topish imkonini beradi. U o'sha yerda kompyuteringiz nomini ham e'lon qiladi. |
| Ping, DHCP va UPnP discovery | UFW ning standart ruxsatlari, jumladan routeringizdan manzil olish |
| Docker konteynerlaridan DNS so'rovlari | Faqat Docker ko'prigi manzilida (172.17.0.1), kompyuterning o'z resolverida, Docker konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi |

Yana ikkita narsa siz ochiq bo'lishini kutishingiz mumkin bo'lgan holda qulflangan:

- **SSH o'chirilgan** _Sozlash > Xavfsizlik > SSH > SSH orqali kirishga ruxsat berish_ orqali yoqmaguningizcha, u SSH kalitingizga ruxsat beradi, parol bilan kirishni o'chiradi va shundan keyingina 22-portni ochadi (brute force ga qarshi tezlik cheklangan). Xuddi shu menyudagi _SSH orqali kirishni to'xtatish_ uni yana o'chiradi.
- **Docker portlarni dunyoga tasodifan ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo'lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta'minotingiz qayerdan keladi

Sukut bo'yicha, Omarchy faqat Arch ning o'z core/extra/multilib repozitoriyalaridagi (ARM mashinalarida Arch Linux ARM ning) paketlarga va o'zining Omarchy Package Repository siga tayanadi. Siz AUR dan dasturiy ta'minot o'rnatishingiz mumkin, lekin asosiy o'rnatish buni qilmaydi. Faqat bir nechta ixtiyoriy o'rnatishlar, masalan uchinchi tomon brauzerlari, AUR dan oladi.

Omarchy ning tarqatish infratuzilmasi (ISO lar, Omarchy paketlari, Arch mirror i) Cloudflare ning CDN ida, uning DDoS himoyasi ortida joylashtirilgan, bu uni mavjud holda saqlaydi. Hamma narsa imzolangan, [imzo kalitlari](#signing-keys) ga qarang.

## Siz allaqachon ishlatgan mashinani topshirish

Agar mashinangizni boshqa birovga topshirayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _Olib tashlash > Zavod sozlamalariga qaytarish_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa disk shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chiradi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgarishlaringizni tashlab yuboradi, va mashinaning identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va hammasini. Qayta ishga tushadigan narsa birinchi yuklashdagi sozlash ustasi bo'lib, yangi egasi o'z ismini va parolini kiritishga tayyor bo'ladi, bu agar shifrlangan bo'lsa diskni ham ochadi.

Avval bilish kerak bo'lgan uchta narsa:

- U o'rnatuvchi olgan asosiy [lahzali nusxa](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO sidan o'rnatilgan mashinalarda mavjud.
- Zavod sozlamalariga qaytarish xavfsiz o'chirish emas. Shifrlanmagan diskda u fayllaringizni o'chiradi, shifrlangan diskda esa u yerda bo'lgan narsani qayta shifrlamasdan parolni o'zgartiradi. Agar ma'lumotlar nozik bo'lgan bo'lsa, qayta o'rnatish va mashinani topshirishdan oldin disk ishlab chiqaruvchisining xavfsiz o'chirish tartibidan foydalaning.
- Agar Secure Boot ni yoqgan bo'lsangiz, qaytarishdan oldin [uni o'chiring](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga o'tkazilgan mashina asl bootloader iga qaytadi, shuning uchun uning keyingi egasi Secure Boot ni boshidan o'rnatadi.

## Imzo kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun yuklab olganingiz Omarchy e'lon qilgan narsa ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o'z ichiga oladi, va kelajakdagi har qanday kalit o'zgarishi mashinangizga shu tarzda yetib keladi.

Har qanday ISO relizi uchun imzoni uning URL iga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Xitoy nashrining ISO lari o'rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringiz bootloader (Omarchy ni ishga tushiradigan kichik dastur) va kernel imzolanganini ularni ishga tushirishdan oldin tekshirishiga majbur qiladi, shuning uchun buzilgan hech narsa yuklanishda yuklana olmaydi. Sizga kundalik foydalanish uchun kerak emas, lekin ba'zi o'yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U ko'pchilik Intel va AMD PC larida, va TPM 2.0, ARM SMMU va imzolangan ARM64 kernel (`linux-omarchy-efi-signed`, masalan qo'llab-quvvatlanadigan Snapdragon noutbuklari) bo'lgan UEFI ARM64 mashinalarida ishlaydi. U Mac larda, Raspberry Pi da, Steam Deck da, HP ZBook Ultra G3a 16 da, yoki TPM 2.0 yoki UEFI Secure Boot kalit boshqaruvi bo'lmagan ARM mashinalarida mavjud emas. ZBook ga Secure Boot bilan zid keladigan uyqu uchun vaqtinchalik yechim kerak.

Uni o'rnatishning eng oson yo'li Omarchy menyusidagi (`Super + Space`) _Sozlash > Xavfsizlik > Secure Boot_ bo'lib, u sizni quyidagi hamma narsa orqali olib o'tadi va har bir qayta yuklashdan keyin qayta ochiladi. Agar o'sha menyu elementi u yerda bo'lmasa, Secure Boot bu o'rnatishda mavjud emas. Quyidagi qadamlar qo'lda qilingan xuddi shu narsa.

Bir nechta qadam UEFI sozlamalaringizda, ilgari BIOS deb atalgan firmware sozlash ekranida sodir bo'ladi. `systemctl reboot --firmware-setup` to'g'ridan-to'g'ri unga qayta ishga tushadi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan paytda gibernatsiya ishlamaydi.
- Ba'zi eski lahzali nusxalarni tiklab bo'lmaydi.

So'ngra bularning har birini tekshiring:

- **BitLocker li Windows?** UEFI sozlamalaringizda biror narsani o'zgartirishdan oldin [BitLocker ni to'xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va agar so'rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi **TPM 2.0** ni (ko'pincha Intel PTT yoki AMD fTPM deb ataladi) va qurilmalar xotirada nimaga yetishi mumkinligini to'sadigan **IOMMU** ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz bunga ruxsat berishi kerak. Ba'zi noutbuklar, masalan ko'plab Razer Blade lar, bunga ruxsat bermaydi va hali Secure Boot dan foydalana olmaydi.
- **Hali MBR diskli Limine damisiz?** Omarchy Secure Boot uchun systemd-boot ga o'tishidan oldin, EFI tizim bo'limingizni saqlaydigan disk GPT dan foydalanishi kerak. Agar u MBR (`dos`) ni topsa, o'tish o'zgarishlar qilishdan oldin to'xtaydi.
- **Qaysi bootloader?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlar o'rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Boot ga kerak bo'lgan bootloader systemd-boot ga o'tkazadi. Bu ikki marta qayta yuklashni talab qiladi va uni bekor qilib bo'lmaydi. O'tish eski lahzali nusxalaringizni o'chiradi, va Windows yuklash menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z yuklash menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyorligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, tayyorsiz. Agar u muammo haqida xabar bersa, uni hal qiling ([Muammolarni bartaraf etish](#troubleshooting) ga qarang) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Boot ni o'rnatgan va uning kalitlarini saqlagan bo'lsangiz, yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o'ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to'xtang va o'sha kalitlarni boshqaradigan odam bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko'rsatilganidek barcha Secure Boot kalitlarini tozalang, so'ngra saqlang va chiqing.

3. Omarchy ga qaytib, Secure Boot kalitlarini ro'yxatdan o'tkazing:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da `systemctl reboot --firmware-setup` bilan to'g'ridan-to'g'ri UEFI sozlamalariga qayta yuklang va Omarchy ni yuklashdan oldin **Secure Boot** ni **Enabled** ga o'rnating. **Clear All Secure Boot Keys** dan keyingi birinchi yuklashda HP firmware i yangi ro'yxatdan o'tkazilgan kalitlarni bir marta o'chirib tashlashi mumkin (hatto UEFI ga to'g'ridan-to'g'ri kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko'rsatsa, saqlamasdan chiqing, yana bir marta ro'yxatdan o'tkazing, so'ngra UEFI da **Secure Boot** ni yoqing. Boshqa modellarda oddiy tarzda qayta yuklang.

4. Ko'pchilik kompyuterlar bundan keyin Secure Boot ni o'zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga o'rnating.

5. Uning ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**Barcha** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys** yoki **Reset BIOS Defaults** ni tanlamang. Menyu nomlari modellar orasida farq qiladi, shuning uchun uni topa olmasangiz kompyuteringiz qo'llanmasini tekshiring.

| Brend | Uni qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, so'ngra **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. InsydeH2O _Security_ menyusiga ega modellarda (masalan XPS 13 DX13260), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga o'rnating, so'ngra _Expert Key Management_ ostida **Custom Mode** ni yoqing va **Delete all Keys** ni **YES** ga o'rnating; qayta yuklashda ko'rsatilgan har qanday tasdiqlash kodini qabul qiling. [Muammolarni bartaraf etish](#troubleshooting) ga qarang. Agar grafik kartali ish stolida keyin ishga tushirishda ekran qora bo'lib qolsa, monitorni o'rniga anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, so'ngra _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, **Provision Factory Default Keys** ni o'chiring, so'ngra _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, so'ngra _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, so'ngra _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBook da _Boot Options_): **Clear All Secure Boot Keys**, so'ngra qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoqilgan holda qoldiring. |

### Windows va BitLocker

BitLocker Windows ning disk shifrlashi bo'lib, yuklash sozlamalari o'zgarganda u tiklash kalitini talab qilishi mumkin. Shuning uchun agar siz BitLocker li Windows dan ham foydalansangiz, Secure Boot ni o'rnatayotganingizda uni to'xtatib turing. (Bu yerda to'xtatib turish yetarli. Omarchy ni Windows yoniga o'rnatish boshqacha: buning uchun BitLocker [butunlay o'chirilishi](04-dual-boot-install.md#bitlocker) kerak.)

Avval 48 xonali tiklash kalitingizni bu kompyuterdan boshqa joyda saqlang. So'ngra, biror UEFI sozlamasini o'zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo'lganingizda, Windows ni kompyuteringizning o'z yuklash menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o'chirish

1. Agar BitLocker li Windows dan foydalansangiz, avval [uni to'xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot** ni **Disabled** ga o'rnating.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Yechim |
|---|---|
| Tekshiruv DKMS modullarini eslatadi | DKMS modullari kompyuteringiz o'zi qurgan drayverlar bo'lib, Secure Boot ularni yuklay olmaydi. U nomlagan `-dkms` paketini va uning `/var/lib/dkms` dagi qolgan papkasini olib tashlang, yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlar `linux-omarchy` sizning yagona kernelingiz bo'lishini va yangilanishlardan ushlab qolinmasligini talab qiladi. |
| TPM 2.0 yo'q | UEFI sozlamalaringizda **TPM 2.0** ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Ro'yxatdan o'tkazish paytida `immutable` kalit xatosi | Firmware ingiz faqat bitta kalitni tozalagan bo'lishi mumkin. Agar yangi kalitlar bilan o'rnatayotgan bo'lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| O'rnatish kalitlarni tozalashingizni so'rashda davom etadi, yoki UEFI faqat **Audit Mode** ni taklif qiladi | Ta'sirlangan Dell firmware ida barcha Secure Boot kalitlarini tozalang va UEFI da **Audit Mode** ni tanlang. XPS 13 DX13260 InsydeH2O firmware ida (_Security_ yorlig'i), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga o'rnating, so'ngra _Expert Key Management_ ostida **Custom Mode** ni **Enabled** ga va **Delete all Keys** ni **YES** ga o'rnating, va qayta yuklashda ko'rsatilgan tasdiqlash kodini qabul qiling. Firmware Audit Mode da bo'lgan paytda Secure Boot ni majburlash o'chirilgan holda qoladi. Omarchy ni yuklang va _Sozlash > Xavfsizlik > Secure Boot_ ni oching. Agar taklif qilinsa **Secure Boot kalitlarini qayta ro'yxatdan o'tkazish** ni tanlang, so'ngra **Secure Boot hozir yoqilsinmi?** ni tasdiqlang va ustaning qayta yuklash ko'rsatmalariga amal qiling. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga o'rnating. |
| `extra signature` xatosi | `sbctl sign` kabi boshqa vosita Omarchy ning yuklash fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida ko'rsatilgan har bir yo'l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernel ni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u loader ni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. So'ngra `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Zavod sozlamalariga qaytarish yoki lahzali nusxani tiklash ishga tushishni rad etadi | Avval [Secure Boot ni o'chiring](#turn-off-secure-boot). |
