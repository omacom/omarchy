# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu — noutbukni yo‘qotish xavfsizlik bo‘yicha favqulodda holatga olib kelmasligi kerak bo‘lgan, _Real Dunyoda_ _Real Ish_ qilish uchun ishlata oladigan operatsion tizim bo‘lishi uchun mo‘ljallangan. Hech narsani sozlashingiz shart bo‘lmagan holda, qutidan chiqishi bilanoq:

- **Hozirgi Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U standart Linux disk shifrlashi bo‘lgan LUKS dan foydalanadi. Kompyuteringiz yo‘qolsa yoki o‘g‘irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o‘rnatmalar shifrlashsiz sozlangan bo‘lishi mumkin.
- **Fayrvol yoqilgan.** Uy tarmog‘iga kerak bo‘lgan ozgina narsadan tashqari, barcha kiruvchi trafik bloklanadi. Qarang: [fayrvol](#the-firewall).
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Omarchy asoslangan distributiv bo‘lgan Arch — rolling distributiv, shuning uchun har qanday zaiflik uchun tuzatish paketlanishi bilanoq mavjud bo‘ladi. `omarchy update` ni ishga tushiring va u sizda bo‘ladi.
- **Dasturiy ta’minotingiz qisqa manbalar ro‘yxatidan keladi.** Qarang: [dasturiy ta’minotingiz qayerdan keladi](#where-your-software-comes-from).

Ushbu bobning qolgan qismi siz o‘zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so‘rashi, mashinani qanday topshirish va Secure Boot. Barmoq izi va FIDO2 bilan kirish uchun qarang: [apparat autentifikatsiyasi](38-hardware-authentication.md).

## Parollaringizni o‘zgartirish

Shifrlangan o‘rnatmada ikkita parol bor: biri yuklanishda diskni qulfdan chiqaradi, ikkinchisi kirish va `sudo` uchun. Sozlash ularni bir xil qiladi, va Omarchy menyusidagi (`Super + Space`) _Update > Password_ ikkalasini birgalikda o‘zgartiradi, shuning uchun ular bir xil bo‘lib qoladi. U joriy disk parolini, keyin yangisini so‘raydi, disk parolini o‘zgartiradi, so‘ngra kirish parolingizni shunga mos qilib belgilaydi.

- Disk shifrlashi bo‘lmagan mashinada u faqat kirish parolingizni o‘zgartiradi.
- Agar o‘zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring. U hozir diskni qulfdan chiqaradigan parolni so‘raydi, o‘zgartirishni yakunlaydi va kirish parolingizni shunga belgilaydi.
- Boshqa shifrlangan disk parolini o‘zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba’zan `sudo` so‘rashdan to‘xtashini xohlaysiz, ko‘pincha AI agent siz uchun uzoq davom etadigan tizim ishini bajarayotganda. _Setup > Security > Passwordless Sudo_ ruxsatni qancha vaqtga berishni so‘raydi: **15 minutes**, **1 Hour**, **1 Day**, yoki **Permanently**. Ruxsat faol bo‘lgan vaqtda yuqori paneldagi boshqa indikatorlar yonida qizil ogohlantirish belgisi paydo bo‘ladi. Ruxsatni o‘chirish uchun uni bosing yoki buyruqni yana ishga tushiring. Shuningdek, `omarchy security passwordless sudo 30` bilan daqiqalarning o‘zingizga kerakli sonini (1 dan 1440 gacha) berishingiz, yoki `omarchy security passwordless sudo permanent` dan foydalanishingiz mumkin.

Vaqtli ruxsat muddati avtomatik tugaydi, shu jumladan muddatdan o‘tib ketgan uyqudan qayta tiklangandan so‘ng darhol. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy ruxsat qayta yuklanishlardan keyin ham saqlanib qoladi va siz o‘chirguningizcha yoqilgan holda qoladi.

Omarchy yangilanishi vaqtli ruxsatni erta tugatishi mumkin. Va agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz ruxsat o‘chirilganini anglatmaydi.

Bunga ochiq ko‘z bilan qarang: u yoqilgan vaqtda, foydalanuvchingiz sifatida ishlayotgan har qanday narsa so‘ralmasdan root sifatida har qanday ishni qila oladi. Ma’no ham to‘liq shunda, xavf ham to‘liq shunda.

## Parolsiz kirish

Ba’zi mashinalar disk parolini yozadigan hech kim bo‘lmagan holda ishga tushishi kerak: masofaviy mashina, uy serveri yoki agentga topshirgan mashinangiz. _Setup > Security > Passwordless Login_ diskni qulfdan chiqaradigan kalitni yuklanish tasviriga joylashtiradi, shuning uchun mashina to‘g‘ridan-to‘g‘ri ish stolingizga yuklanadi, **Next boot**, **Next 3 boots**, yoki **Always** uchun. Uyqudan uyg‘onish ham parolingizni so‘rashdan to‘xtaydi. Uni o‘chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqilgan vaqtda, shifrlash mashinani uni olib ketgan odamdan endi himoya qilmaydi: kalit u bilan birga harakatlanadi. Uni faqat kerak bo‘lgan vaqtga yoqing. (Bunday mashinalarni qo‘lsiz o‘rnatish uchun qarang: [qarovsiz o‘rnatmalar](06-unattended-installs.md).)

## SSH kalitlari

TPM — 2016 yildan beri aksariyat noutbuklarga o‘rnatilgan xavfsizlik chipi — bo‘lgan har bir kompyuter o‘zining o‘sha chipga bog‘langan SSH kalitiga ega bo‘lishi mumkin. Hech qanday maxfiy narsa kompyuterlaringiz orasida hech qachon nusxalanmaydi, va noutbukni yo‘qotish bitta kalitni olib tashlashni anglatadi. Ushbu kompyuterning ochiq kalitini ko‘rish uchun `omarchy security ssh key` ni ishga tushiring. Birinchi marta u bittasini yaratadi.

Kalit parol iborasisiz yoki so‘rovsiz ishlaydi, va uning fayli boshqa har qanday mashinada foydasiz, shuning uchun uni nusxalab olib, boshqa joyda ishlatib bo‘lmaydi. Ushbu kompyuterda siz sifatida ishlayotgan dastur u ishlayotgan vaqtda undan hali ham foydalana oladi. TPM kalitlari Ed25519 emas, ECDSA bo‘ladi, GitHub va OpenSSH ikkalasi ham buni qabul qiladi.

TPM bo‘lmagan kompyuter, masalan Apple Silicon Mac, Omarchy dan kalit olmaydi. Parol iborasi bilan o‘zingiznikini olib keling.

Kalitni kompyuterlaringiz orasida ishlatish uchun SSH menyusida Publish va Revoke ni ko‘rsatish maqsadida `gh auth login` bilan kiring.

1. Har bir kompyuterda _Setup > Security > SSH > Publish SSH Key to GitHub_ ni tanlang, yoki `omarchy security ssh publish` ni ishga tushiring. Agar hali kalit bo‘lmasa, u kalitni yaratadi, uni nusxalaydi va uni qo‘shish uchun GitHub sahifasini ochadi. Ularni bir-biridan ajrata olishingiz uchun unga kompyuter nomi bilan sarlavha bering. Bu shuningdek sizga SSH orqali `git push` qilish imkonini beradi.
2. Kirmoqchi bo‘lgan kompyuteringizda _Setup > Security > SSH > Allow SSH Logins_ ni tanlang va kalitlaringizni GitHub dan olishni tanlang.
3. Kompyuter qo‘shganingizda yoki uni iste’foga chiqarganda, kiradigan kompyuterlaringizda _Setup > Security > SSH > Sync SSH Keys from GitHub_ ni tanlang (yoki `omarchy security ssh sync` ni ishga tushiring). U o‘shandan beri e’lon qilingan kalitlarni qo‘shadi va GitHub dan o‘chirgan kalitlaringizni olib tashlaydi. Qo‘lda qo‘shgan kalitlaringizga tegilmaydi. Har bir akkaunt o‘zining GitHub account ID siga mahkamlangan, shuning uchun boshqa birov foydalanuvchi nomingizni egallab olsa, sinxronlash ularning kalitlarini kiritishdan ko‘ra rad etadi. O‘z akkauntingizni qayta nomlagandan so‘ng, yangi nomni sinxronlang.

Kompyuterni iste’foga chiqarish, yoki yo‘qotgan kompyuteringizga kirishni uzish uchun _Setup > Security > SSH > Revoke SSH Key on GitHub_ ni tanlang (yoki `omarchy security ssh revoke` ni ishga tushiring). U kalitlaringizning GitHub sahifasini ochadi va ushbu kompyuterning barmoq izini ko‘rsatadi, shuning uchun to‘g‘risini o‘chirib, keyin 3-qadamdagidek sinxronlashingiz mumkin. Agar GitHub akkauntingizdagi oxirgi kalitni o‘chirsangiz, sinxronlash sizni tashqarida qoldirishdan ko‘ra rad etadi, shuning uchun uning `github:` qatorini `~/.ssh/authorized_keys` dan qo‘lda olib tashlang.

Agar sinxronlangan akkauntdagi har bir kalitda allaqachon mahalliy SSH cheklovlari bo‘lsa, sinxronlash uning GitHub account ID sini `~/.ssh/authorized_keys` dagi `# omarchy-ssh-sync` izohida yozib qo‘yadi. Cheklangan kalitlaringizni saqlab qolgan holda sinxronlashni to‘xtatish uchun o‘sha izohni olib tashlang.

GitHub bir yil davomida u bilan ishlatilmagan kalitlarni olib tashlaydi. Faqat boshqa kompyuterlaringizga kiradigan kompyuter shu tarzda tushib qoladi, va keyingi sinxronlash uning ruxsatini olib tashlaydi.

## SSH agenti

TPM bo‘lgan kompyuterda Omarchy qutidan chiqishi bilanoq SSH agentini ishga tushiradi: ushbu kompyuter kalitini saqlaydigan TPM agenti. `ssh-add` bilan qo‘shgan boshqa kalitlaringiz uning orqasidagi OpenSSH ning o‘z agentiga boradi, shuning uchun bitta agent ikkalasiga ham xizmat qiladi, va siz kalitning parol iborasini har bir kirishda bir marta yozasiz.

Agar avval eski gcr agentini sozlagan bo‘lsangiz, Omarchy uni o‘z holiga qoldirgan. O‘tish uchun _Setup > Security > SSH > Switch SSH to TPM_ ni tanlang, so‘ngra chiqib, qayta kiring. U ushbu kompyuter kalitini yaratadi, va agar `~/.ssh/config` ssh ni gcr ga yuborsa, u o‘sha qatorni TPM agentiga yo‘naltiradi va eski faylni `~/.ssh/config.bak` sifatida saqlaydi. gcr kalitlar halqangizdan qulfdan chiqarib kelgan kalitni qulfdan chiqarish uchun har bir kirishdan keyin `ssh-add path/to/private-key` ni ishga tushiring.

Agar SSH uchun 1Password dan foydalansangiz, uning `~/.ssh/config` dagi `IdentityAgent` qatori ssh ni ushbu kompyuter kalitidan o‘tkazib yuboradi, va `omarchy security ssh key` shuni aytadi. TPM kalitini ishlatish uchun o‘sha qatorni olib tashlang, yoki ikkalasini ham saqlang: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` TPM agentiga 1Password kalitlariga ham yetishiga qanday ruxsat berishni ko‘rsatadi.

## Fayrvol

Fayrvol sukut bo‘yicha yoqilgan va bir nechta istisnolardan tashqari barcha kiruvchi trafikni bloklaydi:

| Kirishga ruxsat berilgan | Nima uchun |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (port 5353) | Tarmog‘ingizdagi printerlar va boshqa qurilmalarga bir-birini topish imkonini beradi. U shuningdek u yerda kompyuteringiz nomini e’lon qiladi. |
| Ping, DHCP, va UPnP discovery | UFW ning standart ruxsatlari, shu jumladan routeringizdan manzil olish |
| Docker konteynerlaridan DNS so‘rovlari | Faqat Docker bridge manzilida (172.17.0.1), kompyuterning o‘z resolverida, Docker o‘z konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi |

Ochiq bo‘lishini kutishingiz mumkin bo‘lgan yana ikkita narsa yopib qo‘yilgan:

- Siz uni _Setup > Security > SSH > Allow SSH Logins_ orqali yoqmaguningizcha **SSH o‘chirilgan**, u SSH kalitingizni avtorizatsiya qiladi, parol bilan kirishlarni o‘chiradi va shundan keyingina 22-portni ochadi (brute force ga qarshi tezlik cheklangan). Xuddi shu menyudagi _Stop SSH Logins_ uni yana o‘chiradi.
- **Docker tasodifan dunyoga portlarni ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo‘lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta’minotingiz qayerdan keladi

Sukut bo‘yicha Omarchy faqat Arch ning o‘z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM niki) va o‘zining Omarchy Package Repository dagi paketlarga tayanadi. Siz AUR dan dasturiy ta’minot o‘rnatishingiz mumkin, lekin asosiy o‘rnatma buni qilmaydi. Faqat bir nechta ixtiyoriy o‘rnatmalar, masalan uchinchi tomon brauzerlari, AUR dan oladi.

Omarchy ning tarqatish infratuzilmasi (ISO lar, Omarchy paketlari, Arch mirrori) Cloudflare ning CDN ida, uning DDoS himoyasi ortida joylashgan, bu uni mavjud holda saqlaydi. Hamma narsa imzolangan, qarang: [imzolash kalitlari](#signing-keys).

## Allaqachon ishlatgan mashinangizni topshirish

Agar mashinangizni boshqa birovga topshirayotgan bo‘lsangiz, uni qayta o‘rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` ni yozing, so‘ralsa disk shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi akkauntini va `/home` dagi hamma narsani o‘chirib tashlaydi, o‘rnatgandan beri qilgan barcha paketlaringiz va tizim o‘zgartirishlaringizni tashlab yuboradi, va mashina identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va barchasini. Qayta ishga tushadigan narsa birinchi yuklanishdagi sozlash ustasi bo‘lib, yangi egasi o‘z ismini va parolini kiritishga tayyor, u shuningdek disk shifrlangan bo‘lsa uni qulfdan chiqaradi.

Avval bilish kerak bo‘lgan uchta narsa:

- U o‘rnatuvchi oladigan asosiy [snapshot](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO dan o‘rnatilgan mashinalarda mavjud.
- Factory reset xavfsiz o‘chirish emas. Shifrlanmagan diskda u fayllaringizni o‘chiradi, shifrlanganida esa u yerda bo‘lgan narsani qayta shifrlamasdan parolni o‘zgartiradi. Agar ma’lumotlar maxfiy bo‘lgan bo‘lsa, qayta o‘rnatish va mashinani topshirishdan oldin disk ishlab chiqaruvchisining secure erase protsedurasidan foydalaning.
- Agar Secure Boot ni yoqqan bo‘lsangiz, reset dan oldin [uni o‘chiring](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga ko‘chirilgan mashina asl bootloader iga qaytadi, shuning uchun uning keyingi egasi Secure Boot ni boshidan sozlaydi.

## Imzolash kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun yuklab olgan narsangiz Omarchy e’lon qilgan narsa ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o‘z ichiga oladi, va kelajakdagi har qanday kalit o‘zgarishi mashinangizga shu orqali yetib keladi.

Har qanday ISO relizi uchun imzoni uning URL iga `.sig` qo‘shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China edition ISO lari buning o‘rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringiz bootloader (Omarchy ni ishga tushiradigan kichik dastur) va kernel ishga tushirilishidan oldin imzolanganini tekshirishga majbur qiladi, shuning uchun yuklanishda buzilgan hech narsa yuklana olmaydi. U sizga kundalik foydalanish uchun kerak emas, lekin ba’zi o‘yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U aksariyat Intel va AMD PC larida, va TPM 2.0, ARM SMMU va imzolangan ARM64 kernel (`linux-omarchy-efi-signed`, masalan qo‘llab-quvvatlanadigan Snapdragon noutbuklari) bo‘lgan UEFI ARM64 mashinalarida ishlaydi. U Mac larda, Raspberry Pi da, Steam Deck da, HP ZBook Ultra G3a 16 da, yoki TPM 2.0 yoki UEFI Secure Boot kalit boshqaruvi bo‘lmagan ARM mashinalarida mavjud emas. ZBook Secure Boot bilan ziddiyatga kirishadigan uyqu uchun vaqtinchalik yechimga muhtoj.

Uni sozlashning eng oson yo‘li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ bo‘lib, u sizni sozlash bo‘ylab yo‘naltiradi va har bir qayta yuklanishdan keyin qayta ochiladi. Agar o‘sha menyu elementi u yerda bo‘lmasa, Secure Boot ushbu o‘rnatmada mavjud emas. Quyidagi qadamlar xuddi shu narsani qo‘lda qilishdir. MSI platalarida, shuningdek [Secure Boot ni yoqing](#turn-on-secure-boot) ning 4-qadamidagi firmware preset ni tekshiring.

Bir nechta qadam UEFI sozlamalaringizda — avval BIOS deb atalgan firmware sozlash ekranida — sodir bo‘ladi. `systemctl reboot --firmware-setup` to‘g‘ridan-to‘g‘ri unga qayta ishga tushiradi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan vaqtda Hibernation ishlamaydi.
- Ba’zi eski snapshot larni tiklab bo‘lmaydi.

So‘ngra bularning har birini tekshiring:

- **BitLocker li Windows?** UEFI sozlamalaringizda biror narsani o‘zgartirishdan oldin [BitLocker ni to‘xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va so‘rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi bo‘lgan **TPM 2.0** ni (ko‘pincha Intel PTT yoki AMD fTPM deb ataladi) va qurilmalar xotirada nimalarga yeta olishini to‘sib qo‘yadigan **IOMMU** ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz bunga ruxsat berishi kerak. Ba’zi noutbuklar, masalan ko‘plab Razer Blades, bunga ruxsat bermaydi va hali Secure Boot dan foydalana olmaydi.
- **Hali MBR disk bilan Limine damisiz?** Omarchy Secure Boot uchun systemd-boot ga o‘tishidan oldin, EFI tizim bo‘limingiz joylashgan disk GPT dan foydalanishi kerak. Agar u MBR (`dos`) ni topsa, almashtirish o‘zgartirishlar qilishdan oldin to‘xtaydi.
- **Qaysi bootloader?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlar o‘rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Boot ga kerak bo‘lgan bootloader — systemd-boot ga ko‘chiradi. Bu ikkita qayta yuklanishni talab qiladi va uni bekor qilib bo‘lmaydi. Ko‘chirish eski snapshot laringizni o‘chiradi, va Windows boot menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o‘z boot menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqing

1. Kompyuteringiz tayyorligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating (qarang: [Muammolarni bartaraf etish](#troubleshooting)) va tekshiruvni yana ishga tushiring.

2. Agar Omarchy Secure Boot ni allaqachon sozlagan va uning kalitlarini saqlab qolgan bo‘lsangiz, yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o‘ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to‘xtang va o‘sha kalitlarni boshqaradigan odam bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to‘xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklaning, quyidagi jadvalda ko‘rsatilganidek barcha Secure Boot kalitlarini tozalang, so‘ngra saqlang va chiqing.

3. Omarchy ga qaytib, Secure Boot kalitlarini ro‘yxatga oling:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da `systemctl reboot --firmware-setup` bilan to‘g‘ridan-to‘g‘ri UEFI sozlamalariga qayta yuklaning va Omarchy ni yuklashdan oldin **Secure Boot** ni **Enabled** qilib belgilang. **Clear All Secure Boot Keys** dan keyingi darhol birinchi yuklanishda HP firmware yangi ro‘yxatga olingan kalitlarni bir marta o‘chirib tashlashi mumkin (hatto UEFI ga to‘g‘ridan-to‘g‘ri kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko‘rsatsa, saqlamasdan chiqing, yana bir marta ro‘yxatga oling, so‘ngra UEFI da **Secure Boot** ni yoqing. Boshqa modellarda odatdagidek qayta yuklang.

4. Aksariyat kompyuterlar bundan keyin Secure Boot ni o‘zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida, shuningdek **OS Type** ni **Windows UEFI Mode** qilib belgilang.

   MSI platalarida, agar UEFI sozlamalaringizda **Secure Boot Preset** opsiyasi bo‘lsa, Secure Boot avtomatik yoqilgan bo‘lsa ham, u **Maximum Security** qilib belgilanganiga ishonch hosil qiling. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, uni qayta ishga tushirishdan oldin buni qiling. **Hardware/OS Compatibility** preset imzo tekshiruvlaridan o‘ta olmaydigan boot komponentlariga ruxsat berishi mumkin.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, Windows ga yuklaning va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**Barcha** kalitlarni tozalaydigan opsiyani tanlang. **Restore Factory Keys**, **Reset All Keys**, yoki **Reset BIOS Defaults** ni tanlamang. Menyu nomlari modellar orasida farq qiladi, shuning uchun uni topa olmasangiz kompyuteringiz qo‘llanmasini tekshiring.

| Brend | Uni qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, so‘ngra **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. InsydeH2O _Security_ menyusi bo‘lgan modellarda (masalan XPS 13 DX13260), **Secure Boot** ni **Enabled** qilib, **Select Secure Mode** ni **Audit Mode** qilib belgilang, so‘ngra _Expert Key Management_ ostida **Custom Mode** ni yoqing va **Delete all Keys** ni **YES** qilib belgilang; qayta yuklanishda ko‘rsatilgan har qanday tasdiqlash kodini qabul qiling. Qarang: [Muammolarni bartaraf etish](#troubleshooting). Agar grafik kartali desktop da ishga tushishda ekran keyin qora bo‘lib qolsa, buning o‘rniga monitorni motherboard ga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba’zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, so‘ngra _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, **Provision Factory Default Keys** ni o‘chiring, so‘ngra _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, so‘ngra _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo‘q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, so‘ngra _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBook da _Boot Options_): **Clear All Secure Boot Keys**, so‘ngra qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoqilgan holda qoldiring. |

### Windows va BitLocker

BitLocker — Windows ning disk shifrlashi, va boot sozlamasi o‘zgarganda u recovery kalitini talab qilishi mumkin. Shuning uchun agar siz ham BitLocker li Windows dan foydalansangiz, Secure Boot ni sozlayotganingizda uni to‘xtatib turing. (Bu yerda to‘xtatib turish yetarli. Omarchy ni Windows yoniga o‘rnatish boshqacha: buning uchun BitLocker [to‘liq o‘chirilgan](04-dual-boot-install.md#bitlocker) bo‘lishi kerak.)

Avval 48 xonali recovery kalitingizni ushbu kompyuterdan boshqa joyda saqlang. So‘ngra, har qanday UEFI sozlamalarini o‘zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo‘lganingizda, Windows ni kompyuteringizning o‘z boot menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o‘chiring

1. Agar BitLocker li Windows dan foydalansangiz, avval [uni to‘xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklaning va **Secure Boot** ni **Disabled** qilib belgilang.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to‘xtatib turgan bo‘lsangiz, Windows ga yuklaning va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Tuzatish |
|---|---|
| Tekshiruv DKMS modullarini tilga oladi | DKMS modullari — kompyuteringiz o‘zi qurgan drayverlar, va Secure Boot ularni yuklay olmaydi. U nomlagan `-dkms` paketini va uning `/var/lib/dkms` dagi qolgan papkasini olib tashlang, yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlar `linux-omarchy` sizning yagona kernelingiz bo‘lishini va yangilanishlardan ushlab qolinmasligini talab qiladi. |
| TPM 2.0 yo‘q | UEFI sozlamalaringizda **TPM 2.0** (Intel PTT yoki AMD fTPM) ni yoqing. Agar PCR bank sozlamasi bo‘lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Ro‘yxatga olish vaqtida `immutable` kalit xatosi | Firmware ingiz faqat bitta kalitni tozalagan bo‘lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo‘lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan opsiyadan foydalaning. |
| Sozlash kalitlarni tozalashingizni so‘rashda davom etadi, yoki UEFI faqat **Audit Mode** ni taklif qiladi | Ta’sirlangan Dell firmware ida barcha Secure Boot kalitlarini tozalang va UEFI da **Audit Mode** ni tanlang. XPS 13 DX13260 InsydeH2O firmware ida (_Security_ yorlig‘i), **Secure Boot** ni **Enabled** qilib, **Select Secure Mode** ni **Audit Mode** qilib belgilang, so‘ngra _Expert Key Management_ ostida **Custom Mode** ni **Enabled** qilib va **Delete all Keys** ni **YES** qilib belgilang, va qayta yuklanishda ko‘rsatilgan tasdiqlash kodini qabul qiling. Firmware Audit Mode da bo‘lgan vaqtda Secure Boot majburlashi o‘chirilgan holda qoladi. Omarchy ni yuklang va _Setup > Security > Secure Boot_ ni oching. Agar taklif qilinsa **Re-enroll Secure Boot keys** ni tanlang, so‘ngra **Enable Secure Boot now?** ni tasdiqlang va ustaning qayta yuklash ko‘rsatmalariga amal qiling. |
| Qayta yuklangandan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida, shuningdek **OS Type** ni **Windows UEFI Mode** qilib belgilang. |
| `extra signature` xatosi | Boshqa vosita, masalan `sbctl sign`, Omarchy ning boot fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o‘tilgan har bir yo‘l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernel ni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o‘rnating. Agar u loader ni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. So‘ngra `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Factory reset yoki snapshot ni tiklash ishga tushishdan bosh tortadi | Avval [Secure Boot ni o‘chiring](#turn-off-secure-boot). |
