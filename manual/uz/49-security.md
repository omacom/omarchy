# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy qaraydi. Bu _Haqiqiy dunyo_da _Haqiqiy ish_ qilish uchun ishlata oladigan operatsion tizim bo'lishi uchun mo'ljallangan, bunda noutbukni yo'qotish xavfsizlik bo'yicha favqulodda holatga olib kelmasligi kerak. Tayyor holatda, siz hech narsa sozlashingiz shart bo'lmasdan:

- **Joriy Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U standart Linux disk shifrlashi bo'lgan LUKS dan foydalanadi. Kompyuter yo'qolsa yoki o'g'irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o'rnatishlar shifrlashsiz sozlangan bo'lishi mumkin.
- **Firewall yoqilgan.** Uy tarmog'iga kerak bo'lgan ozgina narsadan tashqari, kiruvchi trafikning hammasi bloklanadi. [Firewall](#the-firewall) ga qarang.
- **Xavfsizlik tuzatishlari tez keladi.** Omarchy asoslangan distributiv bo'lgan Arch rolling distributivdir, shuning uchun har qanday zaiflik uchun tuzatish paketlangan zahoti mavjud bo'ladi. `omarchy update` ni ishga tushiring va u sizda bo'ladi.
- **Dasturiy ta'minotingiz manbalarning qisqa ro'yxatidan keladi.** [Dasturiy ta'minotingiz qayerdan kelishi](#where-your-software-comes-from) ga qarang.

Ushbu bobning qolgan qismi siz o'zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so'rashi, mashinani boshqaga berish usuli va Secure Boot. Barmoq izi va FIDO2 bilan kirish uchun [hardware authentication](38-hardware-authentication.md) ga qarang.

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda ikkita parol bor: bittasi yuklanishda diskni ochadi, boshqasi kirish va `sudo` uchun. Sozlash ularni bir xil qiladi va Omarchy menyusidagi (`Super + Space`) _Update > Password_ ikkalasini birga o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi. U joriy disk parolini, keyin yangi parolni so'raydi, disk parolini o'zgartiradi, keyin esa kirish parolingizni shunga mos qilib belgilaydi.

- Disk shifrlashi bo'lmagan mashinada u faqat kirish parolingizni o'zgartiradi.
- Agar o'zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring. U hozir diskni ochadigan parolni so'raydi, o'zgartirishni tugatadi va kirish parolingizni shunga belgilaydi.
- Boshqa shifrlangan diskning parolini o'zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba'zan siz `sudo` so'rashdan to'xtashini xohlaysiz, ko'pincha AI agent siz uchun uzoq davom etadigan tizim ishini bajarayotganda. _Setup > Security > Passwordless Sudo_ buni yoqadi va u qayta yuklashlarda ham, siz o'chirmaguningizcha yoniq qoladi. Ogohlantirish belgisi, aksariyat mavzularda qizil rangda, butun vaqt davomida yuqori paneldagi boshqa ko'rsatkichlar yonida turadi. Parolsiz sudo ni o'chirish uchun uni bosing yoki buyruqni yana ishga tushiring. Terminaldan bu `omarchy security passwordless sudo`.

Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz sudo o'chirilganini anglatmaydi.

Bu borada ko'zingiz ochiq bo'lsin: u yoniq turganda, sizning foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Maqsadning o'zi ham shu, xavfning o'zi ham shu.

## Disk qulfi

TPM 2.0 xavfsizlik chipiga ega kompyuterda _Setup > Security > Disk Lock_ shifrlangan diskingizni ushbu kompyuterga bog'laydi. Siz ishga tushirishda hali ham o'sha disk parolini kiritasiz, lekin u faqat chip bilan birga ishlaydi, shuning uchun diskni chiqarib olgan yoki undan nusxa ko'chirgan odam uni faqat parol bilan ocha olmaydi. Yangi o'rnatish odatda kompyuter qo'llab-quvvatlasa buni o'zi yoqadi, lekin siz o'zingiz tayyorlagan shifrlangan diskda uni o'chirilgan holda qoldiradi.

Uni yoqish sizga tiklash kalitini beradi, diskda allaqachon bittasi bo'lmasa. Uni parol menejeringizda saqlang: chip hech qachon qayta tiklansa yoki almashtirilsa, u diskni ochadi. Uni o'chirish uchun Disk Lock ni yana tanlang, diskni boshqa kompyuterga ko'chirishdan yoki anakartni almashtirishdan oldin shunday qilishingiz kerak. Terminalda `omarchy security tpm` ham xuddi shuni qiladi.

## Parolsiz kirish

Ba'zi mashinalar disk parolini kiritadigan hech kim bo'lmasdan ishga tushishi kerak: uzoqdagi mashina, uy serveri yoki siz agentga topshirgan mashina. _Setup > Security > Passwordless Login_ diskni ochadigan kalitni yuklash tasviriga joylashtiradi, shuning uchun mashina to'g'ridan-to'g'ri ish stolingizga yuklanadi. Uyqudan uyg'onish ham parolingizni so'rashdan to'xtaydi. U yuqori panelda ogohlantirish belgisi bilan, siz o'sha belgini bosmaguningizcha yoki uni o'chirish uchun yana ishga tushirmaguningizcha yoniq qoladi, o'chirish kalitni diskdan olib tashlaydi.

U yoniq turganda, shifrlash endi mashinani uni olib ketgan odamdan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing. (Bunday mashinalarni qo'lsiz o'rnatish uchun [unattended installs](06-unattended-installs.md) ga qarang.)

## SSH kalitlari

TPM ga, 2016-yildan beri aksariyat noutbuklarga o'rnatilgan xavfsizlik chipiga ega har bir kompyuter o'sha chipga bog'langan o'z SSH kalitiga ega bo'lishi mumkin. Hech qanday maxfiy narsa kompyuterlaringiz orasida hech qachon nusxalanmaydi va noutbukni yo'qotish bitta kalitni olib tashlashni anglatadi. Ushbu kompyuterning ochiq kalitini ko'rish uchun `omarchy security ssh key` ni ishga tushiring. Birinchi marta u bittasini yaratadi.

Kalit parol iborasisiz yoki so'rovsiz ishlaydi va uning fayli boshqa har qanday mashinada foydasiz, shuning uchun uni nusxalab olib, boshqa joyda ishlatib bo'lmaydi. Ushbu kompyuterda siz sifatida ishlaydigan dastur u ishlayotgan vaqtda hali ham undan foydalana oladi. TPM kalitlari Ed25519 emas, ECDSA bo'lib, GitHub ham, OpenSSH ham buni qabul qiladi.

Apple Silicon Mac kabi TPM siz kompyuter Omarchy dan kalit olmaydi. Parol iborasi bilan o'zingiznikini olib keling.

Kalitni kompyuterlaringiz orasida ishlatish uchun SSH menyusida Publish va Revoke ni ko'rsatish uchun `gh auth login` bilan kiring.

1. Har bir kompyuterda _Setup > Security > SSH > Publish Key to GitHub_ ni tanlang yoki `omarchy security ssh publish` ni ishga tushiring. Agar hali kalit bo'lmasa, u bittasini yaratadi, undan nusxa ko'chiradi va uni qo'shish uchun GitHub sahifasini ochadi. Ularni bir-biridan ajrata olishingiz uchun unga kompyuter nomi bilan sarlavha bering. Bu shuningdek SSH orqali `git push` qilish imkonini beradi.
2. Siz kirmoqchi bo'lgan kompyuterda _Setup > Security > SSH > Allow Logins_ ni tanlang va kalitlaringizni GitHub dan olishni tanlang.
3. Kompyuter qo'shsangiz yoki uni iste'foga chiqarsangiz, siz kiradigan kompyuterlarda _Setup > Security > SSH > Sync Keys from GitHub_ ni tanlang (yoki `omarchy security ssh sync` ni ishga tushiring). U o'shandan beri e'lon qilingan kalitlarni qo'shadi va GitHub dan o'chirgan kalitlaringizni olib tashlaydi. Qo'lda qo'shgan kalitlaringiz tegilmasdan qoladi. Har bir hisob uning GitHub account ID siga mahkamlangan, shuning uchun boshqa birov hech qachon foydalanuvchi nomingizni egallab olsa, sinxronlash ularning kalitlarini kiritishdan ko'ra rad etadi. O'z hisobingiz nomini o'zgartirgandan keyin yangi nomni sinxronlang.

Kompyuterni iste'foga chiqarish yoki yo'qotgan kompyuteringizni uzib qo'yish uchun _Setup > Security > SSH > Revoke Key on GitHub_ ni tanlang (yoki `omarchy security ssh revoke` ni ishga tushiring). U GitHub dagi kalitlaringiz sahifasini ochadi va ushbu kompyuterning barmoq izini ko'rsatadi, shuning uchun siz to'g'risini o'chirishingiz, keyin esa 3-bosqichdagidek sinxronlashingiz mumkin. Agar GitHub hisobingizdagi oxirgi kalitni o'chirsangiz, sinxronlash sizni tashqarida qoldirishdan ko'ra rad etadi, shuning uchun uning `github:` qatorini `~/.ssh/authorized_keys` dan qo'lda olib tashlang.

Agar sinxronlangan hisobdagi har bir kalitda allaqachon mahalliy SSH cheklovlari bo'lsa, sinxronlash uning GitHub account ID sini `~/.ssh/authorized_keys` dagi `# omarchy-ssh-sync` izohida yozib qo'yadi. Cheklangan kalitlaringizni saqlab qolib, sinxronlashni to'xtatish uchun o'sha izohni olib tashlang.

GitHub u bilan bir yil davomida ishlatilmagan kalitlarni olib tashlaydi. Faqat boshqa kompyuterlaringizga kiradigan kompyuter shu tarzda tushib qoladi va keyingi sinxronlash uning kirishini olib tashlaydi.

## SSH agent

TPM ga ega kompyuterda Omarchy tayyor holatda SSH agentni ishga tushiradi: ushbu kompyuterning kalitini saqlaydigan TPM agent. `ssh-add` bilan qo'shgan boshqa kalitlaringiz uning orqasidagi OpenSSH ning o'z agentiga boradi, shuning uchun bitta agent ikkalasiga ham xizmat qiladi va siz kalitning parol iborasini har bir kirishda bir marta kiritasiz.

Agar siz oldinroq eski gcr agentni sozlagan bo'lsangiz, Omarchy uni tegmasdan qoldirdi. O'tish uchun _Setup > Security > SSH > Switch to TPM_ ni tanlang, keyin chiqib, qayta kiring. U ushbu kompyuterning kalitini yaratadi va agar `~/.ssh/config` ssh ni gcr ga yuborsa, u o'sha qatorni TPM agentga yo'naltiradi va eski faylni `~/.ssh/config.bak` sifatida saqlaydi. gcr kalit halqangizdan ochadigan kalitni ochish uchun har bir kirishdan keyin `ssh-add path/to/private-key` ni ishga tushiring.

Agar siz SSH uchun 1Password dan foydalansangiz, uning `~/.ssh/config` dagi `IdentityAgent` qatori ssh ni ushbu kompyuterning kalitidan o'tkazib yuboradi va `omarchy security ssh key` shuni aytadi. TPM kalitidan foydalanish uchun o'sha qatorni olib tashlang yoki ikkalasini ham saqlang: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` TPM agentga 1Password kalitlariga ham yetishiga qanday ruxsat berishni ko'rsatadi.

## Firewall

Firewall sukut bo'yicha yoniq va bir nechta istisnolardan tashqari, kiruvchi trafikning hammasini bloklaydi:

| Kirishga ruxsat berilgan | Nima uchun |
| --- | --- |
| 53317-port | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (5353-port) | Printerlar va tarmog'ingizdagi boshqa qurilmalarga bir-birini topish imkonini beradi. U shuningdek kompyuteringiz nomini o'sha yerda e'lon qiladi. |
| Ping, DHCP va UPnP discovery | UFW ning standart ruxsatlari, jumladan routeringizdan manzil olish |
| Docker konteynerlaridan DNS so'rovlari | Faqat Docker bridge manzilida (172.17.0.1), kompyuterning o'z resolverida, Docker konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi |

Ochiq bo'lishini kutishingiz mumkin bo'lgan yana ikkita narsa yopilgan:

- **SSH o'chirilgan**, siz uni _Setup > Security > SSH > Allow Logins_ orqali yoqmaguningizcha, u sizning SSH kalitingizga ruxsat beradi, parol bilan kirishlarni o'chiradi va shundan keyingina 22-portni ochadi (qo'pol kuch hujumiga qarshi tezlik cheklangan). Xuddi shu menyudagi _Stop Logins_ uni yana o'chiradi.
- **Docker tasodifan portlarni dunyoga ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo'lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta'minotingiz qayerdan keladi

Sukut bo'yicha Omarchy faqat Arch ning o'z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM ning) va o'zining Omarchy Package Repository dagi paketlarga tayanadi. O'rnatilgan brauzer va muharrir o'rnatuvchilari ham ushbu repozitoriy'lardan foydalanadi. Siz hali ham _Install > AUR_ yordamida AUR dan dasturiy ta'minot o'rnatishingiz mumkin.

Omarchy ning tarqatish infratuzilmasi (ISO lar, Omarchy paketlari, Arch mirror) Cloudflare ning CDN ida, uning DDoS himoyasi ortida joylashgan bo'lib, uni mavjud holda saqlaydi. Hammasi imzolangan, [signing keys](#signing-keys) ga qarang.

## Ishlatgan mashinangizni boshqaga berish

Agar mashinangizni boshqa birovga topshirayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa disk shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chiradi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgarishlaringizni tashlab yuboradi va mashinaning identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va hammasi. Qayta ochiladigan narsa birinchi yuklashdagi sozlash ustasi bo'lib, uning yangi egasi o'z nomi va parolini kiritishga tayyor, bu shuningdek disk shifrlangan bo'lsa uni ochadi.

Avval bilish kerak bo'lgan uchta narsa:

- U o'rnatuvchi oladigan asosiy [snapshot](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO dan o'rnatilgan mashinalarda mavjud.
- Factory reset xavfsiz o'chirish emas. Shifrlanmagan diskda u fayllaringizni o'chiradi, shifrlanganida esa u yerda bo'lgan narsani qayta shifrlamasdan parolni o'zgartiradi. Agar ma'lumotlar nozik bo'lgan bo'lsa, qayta o'rnatish va mashinani topshirishdan oldin disk ishlab chiqaruvchisining xavfsiz o'chirish tartibidan foydalaning.
- Agar siz Secure Boot ni yoqqan bo'lsangiz, qayta tiklashdan oldin [turn it off](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga ko'chirilgan mashina asl bootloader iga qaytadi, shuning uchun uning keyingi egasi Secure Boot ni boshidan sozlaydi.

## Imzolash kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun siz yuklab olgan narsangiz Omarchy e'lon qilgan narsa ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o'z ichiga oladi va kelajakdagi har qanday kalit o'zgarishi mashinangizga shu tarzda yetib keladi.

Siz har qanday ISO relizi uchun imzoni uning URL iga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Xitoy nashrining ISO lari buning o'rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringizni bootloader (Omarchy ni ishga tushiradigan kichik dastur) va kernel ularni ishga tushirishdan oldin imzolanganini tekshirishga majbur qiladi, shuning uchun buzilgan hech narsa yuklanishda yuklana olmaydi. Sizga u kundalik foydalanish uchun kerak emas, lekin ba'zi o'yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U aksariyat Intel va AMD PC larida va TPM 2.0, ARM SMMU va imzolangan ARM64 kernel (`linux-omarchy-efi-signed`, masalan qo'llab-quvvatlanadigan Snapdragon noutbuklari) ga ega UEFI ARM64 mashinalarida ishlaydi. U Mac larda, Raspberry Pi da, Steam Deck da yoki TPM 2.0 yoki UEFI Secure Boot kalitlarini boshqarish bo'lmagan ARM mashinalarida mavjud emas.

Uni sozlashning eng oson yo'li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ bo'lib, u sizni sozlash bo'ylab yo'naltiradi va har bir qayta yuklashdan keyin qayta ochiladi. Agar o'sha menyu elementi u yerda bo'lmasa, Secure Boot ushbu o'rnatishda mavjud emas. Quyidagi qadamlar qo'lda qilingan xuddi shu narsa. MSI platalarida [Turn on Secure Boot](#turn-on-secure-boot) ning 4-bosqichidagi firmware preset ini ham tekshiring.

Bir nechta qadamlar sizning UEFI sozlamalaringizda, ilgari BIOS deb atalgan firmware sozlash ekranida sodir bo'ladi. `systemctl reboot --firmware-setup` to'g'ridan-to'g'ri unga qayta yuklaydi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoniq turganda hibernatsiya ishlamaydi.
- Ba'zi eski snapshot larni tiklab bo'lmaydi.

Keyin bularning har birini tekshiring:

- **BitLocker li Windows bormi?** UEFI sozlamalaringizda biror narsani o'zgartirishdan oldin [Suspend BitLocker](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va u so'rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoniqmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi bo'lgan **TPM 2.0** ni (ko'pincha Intel PTT yoki AMD fTPM deb ataladi) va qurilmalar xotirada nimaga yetishini to'sib qo'yadigan **IOMMU** ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz sizga bunga ruxsat berishi kerak. Ba'zi noutbuklar, masalan ko'plab Razer Blade lar, bermaydi va hali Secure Boot dan foydalana olmaydi.
- **Hali MBR diskli Limine damisiz?** Omarchy Secure Boot uchun systemd-boot ga o'tishidan oldin, EFI tizim bo'limingizni saqlaydigan disk GPT dan foydalanishi kerak. Agar u MBR (`dos`) ni topsa, o'tish o'zgarishlar qilishdan oldin to'xtaydi.
- **Qaysi bootloader?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, siz quyidagi qadamlar o'rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Boot ga kerak bo'lgan bootloader bo'lgan systemd-boot ga ko'chiradi. Bu ikkita qayta yuklashni oladi va uni bekor qilib bo'lmaydi. Ko'chirish eski snapshot laringizni o'chiradi va Windows yuklash menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z yuklash menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyorligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating ([Troubleshooting](#troubleshooting) ga qarang) va tekshiruvni yana ishga tushiring.

2. Agar siz Omarchy Secure Boot ni allaqachon sozlagan va uning kalitlarini saqlagan bo'lsangiz yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-bosqichga o'ting. Agar siz boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to'xtang va o'sha kalitlarni boshqaradigan odam bilan tekshiring. Ularni o'zgartirish boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va Setup Mode ga kirish uchun quyidagi firmware ingiz uchun qadamlarni bajaring. Yakuniy o'zgarishlaringizni saqlang va Omarchy ni yuklang.

3. Omarchy ga qaytib, Secure Boot kalitlarini ro'yxatdan o'tkazing:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da `systemctl reboot --firmware-setup` bilan to'g'ridan-to'g'ri UEFI sozlamalariga qayta yuklang va Omarchy ni yuklashdan oldin **Secure Boot** ni **Enabled** ga belgilang. **Clear All Secure Boot Keys** dan keyingi birinchi yuklashda HP firmware yangi ro'yxatdan o'tkazilgan kalitlarni bir marta o'chirib yuborishi mumkin (hatto to'g'ridan-to'g'ri UEFI ga kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko'rsatsa, saqlamasdan chiqing, yana bir marta ro'yxatdan o'tkazing, keyin UEFI da **Secure Boot** ni yoqing. Boshqa modellarda odatdagidek qayta yuklang.

4. Aksariyat kompyuterlar bundan keyin Secure Boot ni o'zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga belgilang.

   MSI platalarida, agar UEFI sozlamalaringizda **Secure Boot Preset** opsiyasi bo'lsa, Secure Boot avtomatik yoqilgan bo'lsa ham, uning **Maximum Security** ga belgilanganiga ishonch hosil qiling. Agar BitLocker ni to'xtatgan bo'lsangiz, uni davom ettirishdan oldin shuni qiling. **Hardware/OS Compatibility** preset i imzo tekshiruvlaridan o'ta olmaydigan yuklash komponentlariga ruxsat berishi mumkin.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to'xtatgan bo'lsangiz, Windows ga yuklang va [turn it back on](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

Setup Mode ga kirish uchun firmware ingiz uchun qadamlarni ishlating. Boshqa brendlarda **all** Secure Boot kalitlarini tozalaydigan opsiyani tanlang. **Restore Factory Keys** ni faqat o'sha qadamlar shuni talab qilganda tanlang. **Reset All Keys** va **Reset BIOS Defaults** dan qoching. Menyu nomlari modellar orasida farq qiladi, shuning uchun opsiyani topa olmasangiz kompyuteringiz qo'llanmasini tekshiring.

| Brend | Qayerdan topiladi |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoniq qoldiring. InsydeH2O _Security_ menyusiga ega modellarda (masalan XPS 13 DX13260), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga belgilang, keyin _Expert Key Management_ ostida **Custom Mode** ni yoqing va **Delete all Keys** ni **YES** ga belgilang; qayta yuklashda ko'rsatilgan har qanday tasdiqlash kodini qabul qiling. [Troubleshooting](#troubleshooting) ga qarang. Agar undan keyin grafik kartali ish stolida ishga tushirishda ekran qora bo'lib qolsa, monitorni buning o'rniga anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga belgilang, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga belgilang, **Provision Factory Default Keys** ni o'chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga belgilang, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga belgilang, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBook da _Boot Options_): **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > PK Options_: faqat **Platform Key (PK)** ni o'chiring. PK ni o'chirishda **Enforce Secure Boot** ni boricha qoldiring. Ta'sirlangan firmware da Secure Boot holatini Linux dan yashirishi mumkin bo'lgan **Erase all Secure Boot Settings** dan qoching. Agar siz kalitlarni allaqachon o'chirgan bo'lsangiz, **Enforce Secure Boot** ni o'chiring, **Restore Secure Boot to Factory Settings** ni tanlang, keyin saqlang va Omarchy ni bir marta yuklang. PK ni o'chirish uchun firmware ga qayting va Omarchy kalitlarini ro'yxatdan o'tkazmaguncha **Enforce Secure Boot** ni o'chirilgan holda qoldiring. Ro'yxatdan o'tkazish va qayta yuklashdan keyin, agar Secure Boot o'chirilgan holda qolsa, UEFI da **Enforce Secure Boot** ni qayta yoqing. |

### Windows va BitLocker

BitLocker Windows ning disk shifrlashi bo'lib, yuklash sozlamasi o'zgarganda u tiklash kalitini talab qilishi mumkin. Shuning uchun agar siz BitLocker li Windows dan ham foydalansangiz, Secure Boot ni sozlashda uni to'xtating. (Bu yerda to'xtatish yetarli. Omarchy ni Windows yoniga o'rnatish boshqacha: buning uchun BitLocker [turned off completely](04-dual-boot-install.md#bitlocker) bo'lishi kerak.)

Avval 48 xonali tiklash kalitingizni ushbu kompyuterdan boshqa joyda saqlang. Keyin, har qanday UEFI sozlamalarini o'zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo'lganingizda, Windows ni kompyuteringizning o'z yuklash menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o'chirish

1. Agar siz BitLocker li Windows dan foydalansangiz, avval [suspend it](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot** ni **Disabled** ga belgilang.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to'xtatgan bo'lsangiz, Windows ga yuklang va [turn it back on](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Yechim |
|---|---|
| Tekshiruv DKMS modullarini eslatadi | DKMS modullari kompyuteringiz o'zi qurgan drayverlar bo'lib, Secure Boot ularni yuklay olmaydi. U nomlaydigan `-dkms` paketini va `/var/lib/dkms` dagi uning qolgan papkasini olib tashlang yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlarga `linux-omarchy` sizning yagona kernelingiz bo'lishi va yangilanishlardan ushlab qolinmasligi kerak. |
| TPM 2.0 yo'q | UEFI sozlamalaringizda **TPM 2.0** ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Ro'yxatdan o'tkazishda `immutable` kalit xatosi | Mavjud firmware kaliti ro'yxatdan o'tkazishni bloklayotgan bo'lishi mumkin. Agar siz yangi kalitlar bilan sozlayotgan bo'lsangiz, Setup Mode ga kirish uchun [instructions for your firmware](#clearing-secure-boot-keys) ga amal qiling. |
| Sozlash sizdan kalitlarni tozalashni so'rashda davom etadi yoki UEFI faqat **Audit Mode** ni taklif qiladi | Ta'sirlangan Dell firmware ida barcha Secure Boot kalitlarini tozalang va UEFI da **Audit Mode** ni tanlang. XPS 13 DX13260 InsydeH2O firmware ida (_Security_ yorlig'i), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga belgilang, keyin _Expert Key Management_ ostida **Custom Mode** ni **Enabled** ga va **Delete all Keys** ni **YES** ga belgilang va qayta yuklashda ko'rsatilgan tasdiqlash kodini qabul qiling. Firmware Audit Mode da turganda Secure Boot qo'llanilishi o'chirilgan holda qoladi. Omarchy ni yuklang va _Setup > Security > Secure Boot_ ni oching. Agar taklif qilinsa **Re-enroll Secure Boot keys** ni tanlang, keyin **Enable Secure Boot now?** ni tasdiqlang va ustaning qayta yuklash ko'rsatmalariga amal qiling. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga belgilang. |
| `extra signature` xatosi | `sbctl sign` kabi boshqa vosita Omarchy ning yuklash fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o'tilgan har bir yo'l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernel ni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u loader ni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Factory reset yoki snapshot tiklash ishlashdan bosh tortadi | Avval [Turn off Secure Boot](#turn-off-secure-boot). |
