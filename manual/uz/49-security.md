# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu _Haqiqiy Dunyoda_ _Haqiqiy Ish_ qilish uchun ishlata oladigan operatsion tizim bo'lishi kerak, bu yerda noutbukni yo'qotish xavfsizlik bo'yicha favqulodda holatga olib kelmasligi kerak. Hech narsani sozlashingizga hojat qoldirmay, qutidan chiqishi bilanoq:

- **Joriy Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U Linuxning standart disk shifrlashi bo'lgan LUKSdan foydalanadi. Agar kompyuteringiz yo'qolsa yoki o'g'irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o'rnatishlar shifrlashsiz sozlangan bo'lishi mumkin.
- **Firewall yoqilgan.** Barcha kiruvchi trafik bloklanadi, uy tarmog'iga kerak bo'lgan kichik istisnolardan tashqari. Qarang: [firewall](#the-firewall).
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Omarchy asoslangan Arch distributivi rolling distributivdir, shuning uchun har qanday zaiflik uchun tuzatish paketlanishi bilanoq mavjud bo'ladi. `omarchy update` ni ishga tushiring va u sizda bo'ladi.
- **Dasturiy ta'minotingiz qisqa manbalar ro'yxatidan keladi.** Qarang: [dasturiy ta'minotingiz qayerdan keladi](#where-your-software-comes-from).

Ushbu bobning qolgan qismi siz o'zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so'rashi, mashinani boshqaga topshirish va Secure Boot. Barmoq izi va FIDO2 yordamida kirish uchun qarang: [apparat orqali autentifikatsiya](38-hardware-authentication.md).

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda ikkita parol bor: biri yuklanishda drayvni ochadi, ikkinchisi kirish va `sudo` uchun. Sozlash ularni bir xil qiladi va Omarchy menyusidagi (`Super + Space`) _Update > Password_ ikkalasini birgalikda o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi. U joriy drayv parolini, keyin yangi parolni so'raydi, drayv parolini o'zgartiradi va keyin kirish parolingizni unga mos qilib o'rnatadi.

- Drayv shifrlashi bo'lmagan mashinada u faqat kirish parolingizni o'zgartiradi.
- Agar o'zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring. U hozir drayvni ochadigan parolni so'raydi, o'zgartirishni tugatadi va kirish parolingizni unga o'rnatadi.
- Boshqa shifrlangan drayvning parolini o'zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba'zan `sudo` ning so'rashdan to'xtashini xohlaysiz, ko'pincha AI agenti siz uchun tizim ishining uzoq qismini bajarayotganda. _Setup > Security > Passwordless Sudo_ buni yoqadi va u siz o'chirmaguningizcha, qayta yuklanishlarda ham yoqilgan holicha qoladi. Butun vaqt davomida yuqori paneldagi boshqa indikatorlar yonida, aksariyat mavzularda qizil rangda bo'ladigan ogohlantirish belgisi turadi. Parolsiz sudoni o'chirish uchun uni bosing yoki buyruqni yana ishga tushiring. Terminaldan bu `omarchy security passwordless sudo`.

Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz sudo o'chirilganini anglatmaydi.

Bunga ochiq ko'z bilan qarang: u yoqilgan vaqtda, foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Aynan shuning uchun u kerak, va aynan xavf ham shunda.

## Disk qulfi

TPM 2.0 xavfsizlik chipiga ega kompyuterda _Setup > Security > Disk Lock_ shifrlangan diskingizni ushbu kompyuterga bog'laydi. Siz hali ham ishga tushirishda o'sha disk parolini kiritasiz, lekin u faqat chip bilan birgalikda ishlaydi, shuning uchun diskni chiqarib olgan yoki undan nusxa ko'chirgan kishi uni faqat parol bilan ocha olmaydi. Yangi o'rnatish odatda kompyuter qo'llab-quvvatlaganda buni o'zi yoqadi, lekin siz o'zingiz tayyorlagan shifrlangan diskda uni o'chiq qoldiradi.

Uni yoqish sizga tiklash kalitini beradi, diskda allaqachon bittasi bo'lmasa. Uni parol menejeringizda saqlang: agar chip qachonlardir qayta o'rnatilsa yoki almashtirilsa, u diskni ochadi. Uni o'chirish uchun Disk Lock ni yana tanlang, diskni boshqa kompyuterga ko'chirishdan yoki anakartni almashtirishdan oldin shunday qilishingiz kerak. Terminalda `omarchy security tpm` xuddi shuni qiladi.

## Parolsiz kirish

Ba'zi mashinalar disk parolini kiritadigan hech kim bo'lmagan holda ishga tushishi kerak: uzoqdagi mashina, uy serveri yoki agentga topshirgan mashina. _Setup > Security > Passwordless Login_ diskni ochadigan kalitni yuklash tasviriga joylashtiradi, shuning uchun mashina to'g'ridan-to'g'ri ish stolingizga yuklanadi. Uyqudan uyg'onish yoki bo'sh ekran ham parolingizni so'rashdan to'xtaydi, shuning uchun sizdan faqat ekranni o'zingiz qulflaganingizda so'raladi. U siz shu belgini bosmaguningizcha yoki uni o'chirish uchun yana ishga tushirmaguningizcha yuqori paneldagi ogohlantirish belgisi bilan yoqilgan holicha qoladi, bu kalitni diskdan olib tashlaydi.

U yoqilgan vaqtda, shifrlash endi mashinani uni olib ketgan kishidan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtdagina yoqing. (Bunday mashinalarni qo'lsiz o'rnatish uchun qarang: [kuzatuvsiz o'rnatishlar](06-unattended-installs.md).)

## SSH kalitlari

TPM, 2016 yildan beri aksariyat noutbuklarga o'rnatilgan xavfsizlik chipiga ega har bir kompyuterning o'sha chipga bog'langan o'z SSH kaliti bo'lishi mumkin. Hech qanday maxfiy narsa kompyuterlaringiz orasida hech qachon ko'chirilmaydi va noutbukni yo'qotish bitta kalitni olib tashlashni anglatadi. Ushbu kompyuterning ochiq kalitini ko'rish uchun `omarchy security ssh key` ni ishga tushiring. Birinchi marta u bittasini yaratadi.

Kalit parol iborasisiz yoki so'rovsiz ishlaydi va uning fayli boshqa har qanday mashinada foydasiz, shuning uchun uni ko'chirib olib, boshqa joyda ishlatib bo'lmaydi. Ushbu kompyuterda siz sifatida ishlaydigan dastur u ishlayotgan vaqtda undan hali ham foydalana oladi. TPM kalitlari Ed25519 emas, ECDSA bo'lib, GitHub ham, OpenSSH ham buni qabul qiladi.

Apple Silicon Mac kabi TPM bo'lmagan kompyuter Omarchydan kalit olmaydi. O'zingiznikini parol iborasi bilan olib keling.

Kalitni kompyuterlaringiz orasida ishlatish uchun SSH menyusida Publish va Revoke ni ko'rsatish maqsadida `gh auth login` bilan kiring.

1. Har bir kompyuterda _Setup > Security > SSH > Publish Key to GitHub_ ni tanlang yoki `omarchy security ssh publish` ni ishga tushiring. Agar hali kalit bo'lmasa, u bittasini yaratadi, undan nusxa ko'chiradi va uni qo'shish uchun GitHub sahifasini ochadi. Uni kompyuter nomi bilan sarlavhalang, shunda ularni bir-biridan ajrata olasiz. Shuningdek, shu narsa sizga SSH orqali `git push` qilish imkonini beradi.
2. Kirishni xohlagan kompyuteringizda _Setup > Security > SSH > Allow Logins_ ni tanlang va kalitlaringizni GitHubdan olishni tanlang.
3. Kompyuter qo'shganingizda yoki uni iste'foga chiqarganingizda, kiradigan kompyuterlarda _Setup > Security > SSH > Sync Keys from GitHub_ ni tanlang (yoki `omarchy security ssh sync` ni ishga tushiring). U shu vaqtdan beri chop etilgan kalitlarni qo'shadi va GitHubdan o'chirganlaringizni olib tashlaydi. Qo'lda qo'shgan kalitlaringizga tegilmaydi. Har bir hisob uning GitHub hisob ID siga biriktirilgan, shuning uchun agar boshqa birov qachonlardir foydalanuvchi nomingizni egallab olsa, sinxronlash ularning kalitlarini kiritgandan ko'ra rad etadi. O'z hisobingiz nomini o'zgartirgandan keyin yangi nomni sinxronlang.

Kompyuterni iste'foga chiqarish yoki yo'qotganingizning aloqasini uzish uchun _Setup > Security > SSH > Revoke Key on GitHub_ ni tanlang (yoki `omarchy security ssh revoke` ni ishga tushiring). U GitHubdagi kalitlaringiz sahifasini ochadi va ushbu kompyuterning barmoq izini ko'rsatadi, shunda siz to'g'risini o'chirishingiz mumkin, keyin 3-bosqichdagidek sinxronlang. Agar GitHub hisobingizdagi oxirgi kalitni o'chirib tashlasangiz, sinxronlash sizni tashqarida qoldirgandan ko'ra rad etadi, shuning uchun `~/.ssh/authorized_keys` dan uning `github:` qatorini qo'lda olib tashlang.

Agar sinxronlangan hisobdagi har bir kalit allaqachon mahalliy SSH cheklovlariga ega bo'lsa, sinxronlash uning GitHub hisob ID sini `~/.ssh/authorized_keys` dagi `# omarchy-ssh-sync` izohida qayd etadi. Cheklangan kalitlaringizni saqlab qolgan holda sinxronlashni to'xtatish uchun shu izohni olib tashlang.

GitHub u bilan bir yil davomida ishlatilmagan kalitlarni olib tashlaydi. Faqat boshqa kompyuterlaringizga kiradigan kompyuter shu tarzda tushib qoladi va keyingi sinxronlash uning kirishini olib tashlaydi.

## SSH agenti

TPM ga ega kompyuterda Omarchy SSH agentini qutidan chiqishi bilanoq ishga tushiradi: ushbu kompyuterning kalitini saqlaydigan TPM agenti. `ssh-add` bilan qo'shadigan boshqa kalitlaringiz uning ortidagi OpenSSHning o'z agentiga boradi, shuning uchun bitta agent ikkalasiga ham xizmat qiladi va siz kalitning parol iborasini har kirishda bir marta kiritasiz.

Agar oldin eski gcr agentini o'rnatgan bo'lsangiz, Omarchy unga tegmagan. Ko'chirish uchun _Setup > Security > SSH > Switch to TPM_ ni tanlang, keyin chiqing va qayta kiring. U ushbu kompyuterning kalitini yaratadi va agar `~/.ssh/config` ssh ni gcr ga yuborsa, u o'sha qatorni TPM agentiga yo'naltiradi va eski faylni `~/.ssh/config.bak` sifatida saqlaydi. gcr kalitlar halqangizdan ochadigan kalitni ochish uchun har kirishdan keyin `ssh-add path/to/private-key` ni ishga tushiring.

Agar SSH uchun 1Passworddan foydalansangiz, `~/.ssh/config` dagi uning `IdentityAgent` qatori ssh ni ushbu kompyuterning kalitidan o'tkazib yuboradi va `omarchy security ssh key` shuni aytadi. TPM kalitidan foydalanish uchun o'sha qatorni olib tashlang yoki ikkalasini ham saqlang: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` TPM agentiga 1Password kalitlariga ham yetishiga qanday ruxsat berishni ko'rsatadi.

## Firewall

Firewall sukut bo'yicha yoqilgan va barcha kiruvchi trafikni bloklaydi, bir nechta istisnolardan tashqari:

| Ruxsat berilgan kiruvchi | Sababi |
| --- | --- |
| 53317-port | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (5353-port) | Tarmog'ingizdagi printerlar va boshqa qurilmalarning bir-birini topishiga imkon beradi. Shuningdek, u yerda kompyuteringiz nomini e'lon qiladi. |
| Ping, DHCP va UPnP aniqlash | UFWning standart ruxsatlari, jumladan routeringizdan manzil olish |
| Docker konteynerlaridan DNS so'rovlari | Faqat Docker ko'prigi manzilida (172.17.0.1), kompyuterning o'z resolverida, Docker o'z konteynerlariga beradigan shaxsiy manzil diapazonlaridan qabul qilinadi |

Yana ikkita narsa siz ochiq bo'lishini kutishingiz mumkin bo'lgan holatda qulflangan:

- **SSH o'chiq** bo'lib, siz uni _Setup > Security > SSH > Allow Logins_ orqali yoqmaguningizcha shunday qoladi, bu SSH kalitingizga ruxsat beradi, parol bilan kirishlarni o'chiradi va faqat shundan keyin 22-portni ochadi (brutforsga qarshi tezlik cheklangan). Xuddi shu menyudagi _Stop Logins_ uni yana o'chiradi.
- **Docker tasodifan dunyoga portlarni ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo'lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta'minotingiz qayerdan keladi

Sukut bo'yicha, Omarchy faqat Archnning o'z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARMning) va o'zining Omarchy Package Repositorysidagi paketlarga tayanadi. O'rnatilgan brauzer va muharrir o'rnatuvchilari ham ushbu repozitoriy'lardan foydalanadi. Siz hali ham _Install > AUR_ yordamida AURdan dasturiy ta'minot o'rnatishingiz mumkin.

Omarchyning tarqatish infratuzilmasi (ISOlar, Omarchy paketlari, Arch ko'zgusi) Cloudflare CDNida, uning DDoS himoyasi ortida joylashtirilgan, bu uni mavjud holda saqlaydi. Hammasi imzolangan, qarang: [imzo kalitlari](#signing-keys).

## Ishlatib bo'lingan mashinani boshqaga topshirish

Agar mashinangizni boshqa birovga topshirayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa drayv shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chirib tashlaydi, o'rnatishdan beri qilgan barcha paketlar va tizim o'zgarishlarini tashlab yuboradi hamda mashinaning identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va hammasi. Orqaga qaytadigan narsa birinchi yuklashdagi sozlash ustasi bo'lib, yangi egasining o'z nomi va parolini kiritishga tayyor, bu shuningdek, agar shifrlangan bo'lsa, drayvni ham ochadi.

Avval bilish kerak bo'lgan uchta narsa:

- U o'rnatuvchi oladigan asosiy [oniy nusxa](48-system-snapshots.md)ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISOdan o'rnatilgan mashinalarda mavjud.
- Zavod holatiga qaytarish xavfsiz o'chirish emas. Shifrlanmagan drayvda u fayllaringizni o'chiradi va shifrlanganida u mavjud narsalarni qayta shifrlamasdan parolni o'zgartiradi. Agar ma'lumotlar maxfiy bo'lgan bo'lsa, mashinani qayta o'rnatish va topshirishdan oldin drayv ishlab chiqaruvchisining xavfsiz o'chirish protsedurasidan foydalaning.
- Agar Secure Bootni yoqqan bo'lsangiz, qayta o'rnatishdan oldin [uni o'chiring](#turn-off-secure-boot). Secure Boot uchun systemd-bootga ko'chirilgan mashina o'zining asl bootloaderiga qaytadi, shuning uchun uning keyingi egasi Secure Bootni boshidan sozlaydi.

## Imzo kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun siz yuklab olgan narsangiz Omarchy chop etgan narsa ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.orgda tekshirish](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o'z ichiga oladi va kelajakdagi har qanday kalit o'zgarishi mashinangizga shu tarzda yetib keladi.

Har qanday ISO relizi uchun imzoni uning URLiga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Xitoy nashrining ISOlari o'rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringizga bootloader (Omarchyni ishga tushiradigan kichik dastur) va yadro ularni ishga tushirishdan oldin imzolanganligini tekshirishni buyuradi, shuning uchun buzilgan hech narsa yuklanishda yuklana olmaydi. U sizga kundalik foydalanish uchun kerak emas, lekin ba'zi o'yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U aksariyat Intel va AMD kompyuterlarida hamda TPM 2.0, ARM SMMU va imzolangan ARM64 yadrosi (`linux-omarchy-efi-signed`, masalan qo'llab-quvvatlanadigan Snapdragon noutbuklari) bo'lgan UEFI ARM64 mashinalarida ishlaydi. U Maclarda, Raspberry Pida, Steam Deckda yoki TPM 2.0 yoki UEFI Secure Boot kalitlarini boshqarishi bo'lmagan ARM mashinalarida mavjud emas.

Uni o'rnatishning eng oson yo'li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ bo'lib, u sizni sozlash orqali olib boradi va har bir qayta yuklashdan keyin qayta ochiladi. Agar o'sha menyu elementi u yerda bo'lmasa, Secure Boot ushbu o'rnatishda mavjud emas. Quyidagi bosqichlar xuddi shu ishni qo'lda bajarishdir. MSI platalarida, shuningdek [Secure Bootni yoqish](#turn-on-secure-boot) ning 4-bosqichidagi proshivka oldindan o'rnatilgan sozlamasini tekshiring.

Bir nechta bosqichlar UEFI sozlamalaringizda, ilgari BIOS deb atalgan proshivka sozlash ekranida amalga oshadi. `systemctl reboot --firmware-setup` to'g'ridan-to'g'ri unga qayta yuklanadi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan vaqtda gibernatsiya ishlamaydi.
- Ba'zi eski oniy nusxalarni tiklab bo'lmaydi.

Keyin bularning har birini tekshiring:

- **BitLockerli Windowsmi?** UEFI sozlamalaringizda biror narsani o'zgartirishdan oldin [BitLockerni to'xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va u sizdan so'rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi bo'lgan **TPM 2.0** ni (ko'pincha Intel PTT yoki AMD fTPM deb ataladi) va qurilmalar xotirada nimaga yeta olishini to'sib qo'yadigan **IOMMU** ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz sizga bunga ruxsat berishi kerak. Ko'plab Razer Bladelar kabi ba'zi noutbuklar bunga ruxsat bermaydi va hali Secure Bootdan foydalana olmaydi.
- **Hali MBR diskli Liminedamisiz?** Omarchy Secure Boot uchun systemd-bootga o'tishidan oldin, EFI tizim bo'limingizni saqlaydigan disk GPTdan foydalanishi kerak. Agar u MBR (`dos`) ni topsa, o'tish o'zgarishlar qilishdan oldin to'xtaydi.
- **Qaysi bootloader?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, quyidagi bosqichlar o'rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Bootga kerak bo'lgan bootloader bo'lgan systemd-bootga ko'chiradi. Bu ikkita qayta yuklashni oladi va uni bekor qilib bo'lmaydi. Ko'chirish eski oniy nusxalaringizni o'chiradi va Windows yuklash menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z yuklash menyusi Windowsni ishga tushira olishiga ishonch hosil qiling.

### Secure Bootni yoqish

1. Kompyuteringiz tayyormi yoki yo'qligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chop etmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating (qarang: [Muammolarni bartaraf etish](#troubleshooting)) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Bootni o'rnatgan va uning kalitlarini saqlagan bo'lsangiz yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-bosqichga o'ting. Agar siz boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to'xtang va o'sha kalitlarni boshqaradigan kishi bilan tekshiring. Ularni o'zgartirish boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va Setup Modega kirish uchun quyidagi proshivkangiz uchun bosqichlarni bajaring. Yakuniy o'zgarishlaringizni saqlang va Omarchyni yuklang.

3. Omarchyga qaytgach, Secure Boot kalitlarini ro'yxatga oling:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da `systemctl reboot --firmware-setup` bilan to'g'ridan-to'g'ri UEFI sozlamalariga qayta yuklang va Omarchyni yuklashdan oldin **Secure Boot** ni **Enabled** ga o'rnating. **Clear All Secure Boot Keys** dan darhol keyingi birinchi yuklashda HP proshivkasi yangi ro'yxatga olingan kalitlarni bir marta o'chirib tashlashi mumkin (hatto to'g'ridan-to'g'ri UEFIga kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko'rsatsa, saqlamasdan chiqing, yana bir marta ro'yxatga oling, keyin UEFIda **Secure Boot** ni yoqing. Boshqa modellarda oddiy tarzda qayta yuklang.

4. Aksariyat kompyuterlar shundan keyin Secure Bootni o'zlari yoqadilar. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida, shuningdek **OS Type** ni **Windows UEFI Mode** ga o'rnating.

   MSI platalarida, agar UEFI sozlamalaringizda **Secure Boot Preset** opsiyasi bo'lsa, Secure Boot avtomatik yoqilgan bo'lsa ham, uning **Maximum Security** ga o'rnatilganligiga ishonch hosil qiling. Agar BitLockerni to'xtatib turgan bo'lsangiz, buni uni davom ettirishdan oldin bajaring. **Hardware/OS Compatibility** oldindan o'rnatilgan sozlamasi imzo tekshiruvlaridan o'ta olmaydigan yuklash komponentlariga ruxsat berishi mumkin.

5. U ishlayotganini tekshiring. Har bir qatorda `PASS` deyilishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLockerni to'xtatib turgan bo'lsangiz, Windowsga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

Setup Modega kirish uchun proshivkangiz uchun bosqichlardan foydalaning. Boshqa brendlarda **barcha** Secure Boot kalitlarini tozalaydigan opsiyani tanlang. **Restore Factory Keys** ni faqat o'sha bosqichlar talab qilganda tanlang. **Reset All Keys** va **Reset BIOS Defaults** dan saqlaning. Menyu nomlari modellar orasida farq qiladi, shuning uchun agar opsiyani topa olmasangiz, kompyuteringiz qo'llanmasini tekshiring.

| Brend | Qayerdan topiladi |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. InsydeH2O _Security_ menyusi bo'lgan modellarda (masalan, XPS 13 DX13260), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga o'rnating, keyin _Expert Key Management_ ostida **Custom Mode** ni yoqing va **Delete all Keys** ni **YES** ga o'rnating; qayta yuklashda ko'rsatilgan har qanday tasdiqlash kodini qabul qiling. Qarang: [Muammolarni bartaraf etish](#troubleshooting). Agar shundan keyin grafik kartali ish stolida ishga tushirishda ekran qora bo'lib qolsa, monitorni o'rniga anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, **Provision Factory Default Keys** ni o'chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBookda _Boot Options_): **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > PK Options_: faqat **Platform Key (PK)** ni o'chiring. PK ni o'chirayotganda **Enforce Secure Boot** ni o'sha holicha qoldiring. Ta'sirlangan proshivkada Secure Boot holatini Linuxdan yashirishi mumkin bo'lgan **Erase all Secure Boot Settings** dan saqlaning. Agar siz allaqachon kalitlarni o'chirib tashlagan bo'lsangiz, **Enforce Secure Boot** ni o'chiring, **Restore Secure Boot to Factory Settings** ni tanlang, keyin saqlang va Omarchyni bir marta yuklang. PK ni o'chirish uchun proshivkaga qayting va Omarchy o'z kalitlarini ro'yxatga olmaguncha **Enforce Secure Boot** ni o'chiq qoldiring. Ro'yxatga olish va qayta yuklashdan keyin, agar Secure Boot o'chiq qolsa, UEFIda **Enforce Secure Boot** ni qayta yoqing. |

### Windows va BitLocker

BitLocker Windowsning disk shifrlashi bo'lib, yuklash sozlamasi o'zgarganda u tiklash kalitini talab qilishi mumkin. Shuning uchun agar siz shuningdek BitLockerli Windowsdan foydalansangiz, Secure Bootni sozlayotganingizda uni to'xtatib turing. (Bu yerda to'xtatib turish yetarli. Omarchyni Windows yoniga o'rnatish boshqacha: buning uchun BitLocker [butunlay o'chirilgan](04-dual-boot-install.md#bitlocker) bo'lishi kerak.)

Avval, 48 xonali tiklash kalitingizni ushbu kompyuterdan boshqa joyda saqlang. Keyin, har qanday UEFI sozlamalarini o'zgartirishdan oldin, Windowsda administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLockerni qayta yoqishga tayyor bo'lganingizda, Windowsni kompyuteringizning o'z yuklash menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootni o'chirish

1. Agar BitLockerli Windowsdan foydalansangiz, avval [uni to'xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot** ni **Disabled** ga o'rnating.
3. Omarchyga qaytgach, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLockerni to'xtatib turgan bo'lsangiz, Windowsga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Yechim |
|---|---|
| Tekshiruv DKMS modullarini tilga oladi | DKMS modullari kompyuteringiz o'zi qurgan drayverlar bo'lib, Secure Boot ularni yuklay olmaydi. U nomlagan `-dkms` paketini va `/var/lib/dkms` dagi uning qoldiq papkasini olib tashlang yoki uni Omarchyning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlar `linux-omarchy` sizning yagona yadrongiz bo'lishini va yangilanishlardan ushlab qolinmasligini talab qiladi. |
| TPM 2.0 yo'q | UEFI sozlamalaringizda **TPM 2.0** ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Ro'yxatga olish paytida `immutable` kalit xatosi | Mavjud proshivka kaliti ro'yxatga olishni bloklayotgan bo'lishi mumkin. Agar yangi kalitlar bilan o'rnatayotgan bo'lsangiz, Setup Modega kirish uchun [proshivkangiz uchun ko'rsatmalarga](#clearing-secure-boot-keys) amal qiling. |
| Sozlash sizdan kalitlarni tozalashni so'rashda davom etadi yoki UEFI faqat **Audit Mode** ni taklif qiladi | Ta'sirlangan Dell proshivkasida barcha Secure Boot kalitlarini tozalang va UEFIda **Audit Mode** ni tanlang. XPS 13 DX13260 InsydeH2O proshivkasida (_Security_ yorlig'i), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga o'rnating, keyin _Expert Key Management_ ostida **Custom Mode** ni **Enabled** ga va **Delete all Keys** ni **YES** ga o'rnating va qayta yuklashda ko'rsatilgan tasdiqlash kodini qabul qiling. Proshivka Audit Modeda bo'lgan vaqtda Secure Bootni majburlash o'chiq qoladi. Omarchyni yuklang va _Setup > Security > Secure Boot_ ni oching. Agar taklif qilinsa **Re-enroll Secure Boot keys** ni tanlang, keyin **Enable Secure Boot now?** ni tasdiqlang va ustaning qayta yuklash ko'rsatmalariga amal qiling. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida, shuningdek **OS Type** ni **Windows UEFI Mode** ga o'rnating. |
| `extra signature` xatosi | `sbctl sign` kabi boshqa vosita Omarchyning yuklash fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o'tilgan har bir yo'l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato yadroni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u loaderni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Zavod holatiga qaytarish yoki oniy nusxani tiklash bajarilishdan bosh tortadi | Avval [Secure Bootni o'chiring](#turn-off-secure-boot). |
