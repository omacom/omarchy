# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu siz _Haqiqiy Ish_ni _Haqiqiy Dunyo_da bajarish uchun ishlata oladigan operatsion tizim bo'lishi uchun mo'ljallangan, bunda noutbukni yo'qotish xavfsizlik bo'yicha favqulodda holatga olib kelishi mumkin emas. Qutidan chiqqan holatidayoq, siz hech narsa sozlashingizga hojat yo'q:

- **Joriy Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U standart Linux disk shifrlashi bo'lgan LUKSdan foydalanadi. Agar kompyuteringiz yo'qolsa yoki o'g'irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o'rnatishlar shifrlashsiz sozlangan bo'lishi mumkin.
- **Xavfsizlik devori yoqilgan.** Uy tarmog'iga kerak bo'lgan ozgina narsadan tashqari barcha kiruvchi trafik bloklangan. [Xavfsizlik devori](#the-firewall)ga qarang.
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Omarchy asoslangan distributiv bo'lgan Arch rolling distributivdir, shuning uchun har qanday zaiflik uchun tuzatish paketlangan zahoti mavjud bo'ladi. `omarchy update`ni ishga tushiring va u sizda bo'ladi.
- **Dasturiy ta'minotingiz qisqa manbalar ro'yxatidan keladi.** [Dasturiy ta'minotingiz qayerdan kelishi](#where-your-software-comes-from)ga qarang.

Ushbu bobning qolgan qismi siz o'zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so'rashi, mashinani qanday topshirish va Secure Boot. Barmoq izi va FIDO2 orqali kirish uchun [apparat autentifikatsiyasi](38-hardware-authentication.md)ga qarang.

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda ikkita parol bor: biri yuklanishda drayvni qulfdan chiqaradi, ikkinchisi kirish va `sudo` uchun. Sozlash ularni bir xil qiladi va Omarchy menyusidagi (`Super + Space`) _Yangilash > Parol_ ikkalasini ham birgalikda o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi. U joriy drayv parolini, keyin yangisini so'raydi, drayv parolini o'zgartiradi, so'ngra kirish parolingizni unga mos qilib o'rnatadi.

- Drayv shifrlashi bo'lmagan mashinada u faqat kirish parolingizni o'zgartiradi.
- Agar o'zgartirish uzilib qolsa, _Yangilash > Parol_ni yana ishga tushiring. U hozir drayvni qulfdan chiqaradigan parolni so'raydi, o'zgartirishni yakunlaydi va kirish parolingizni unga o'rnatadi.
- Boshqa shifrlangan drayv parolini o'zgartirish uchun terminalda `omarchy drive password`ni ishga tushiring.

## Parolsiz sudo

Ba'zan siz `sudo` so'rashni to'xtatishini xohlaysiz, ko'pincha AI agenti siz uchun uzoq muddatli tizim ishini bajarayotganda. _Sozlash > Xavfsizlik > Parolsiz Sudo_ buni yoqadi va u yoqilgan holda qoladi, qayta yuklashlarda ham, siz uni o'chirmaguningizcha. Ogohlantirish belgisi, aksariyat mavzularda qizil rangda, butun vaqt davomida yuqori paneldagi boshqa ko'rsatkichlar yonida turadi. Uni bosing yoki parolsiz sudoni o'chirish uchun buyruqni yana ishga tushiring. Terminaldan bu `omarchy security passwordless sudo`.

Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz sudo o'chirilganini anglatmaydi.

Bu borada ko'zingiz ochiq bo'lsin: u yoqilgan paytda, sizning foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Aynan maqsad ham shu, xavf ham aynan shu.

## Disk qulfi

TPM 2.0 xavfsizlik chipiga ega kompyuterda _Sozlash > Xavfsizlik > Disk qulfi_ shifrlangan diskingizni ushbu kompyuterga bog'laydi. Siz hali ham ishga tushirishda o'sha disk parolini kiritasiz, lekin u faqat chip bilan birgalikda ishlaydi, shuning uchun diskni olib chiqqan yoki undan nusxa ko'chirgan kishi uni faqat parol bilan ocha olmaydi. Yangi o'rnatish odatda kompyuter qo'llab-quvvatlaganda buni o'zi yoqadi, lekin siz o'zingiz tayyorlagan shifrlangan diskda uni o'chirilgan holda qoldiradi.

Uni yoqish sizga tiklash kalitini beradi, agar diskda allaqachon bittasi bo'lmasa. Uni parol menejeringizda saqlang: chip hech qachon qayta o'rnatilsa yoki almashtirilsa, u diskni ochadi. Uni o'chirish uchun Disk qulfini yana tanlang, diskni boshqa kompyuterga ko'chirishdan yoki anakartni almashtirishdan oldin buni qilishingiz kerak. Terminalda `omarchy security tpm` xuddi shuni qiladi.

## Parolsiz kirish

Ba'zi mashinalar disk parolini kiritadigan hech kim bo'lmagan holda ishga tushishi kerak: masofaviy mashina, uy serveri yoki siz agentga topshirgan mashina. _Sozlash > Xavfsizlik > Parolsiz kirish_ diskni qulfdan chiqaradigan kalitni yuklash tasviriga joylaydi, shuning uchun mashina to'g'ridan-to'g'ri ish stolingizga yuklanadi. Uyqudan uyg'onish ham parolingizni so'rashni to'xtatadi. U yuqori panelda ogohlantirish belgisi bilan yoqilgan holda qoladi, siz o'sha belgini bosmaguningizcha yoki uni o'chirish uchun yana ishga tushirmaguningizcha, bu kalitni diskdan olib tashlaydi.

U yoqilgan paytda, shifrlash endi mashinani uni olib ketgan kishidan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing. (Bunday mashinalarni qo'lsiz o'rnatish uchun [qarovsiz o'rnatishlar](06-unattended-installs.md)ga qarang.)

## SSH kalitlari

TPM, 2016-yildan beri aksariyat noutbuklarga o'rnatilgan xavfsizlik chipiga ega har bir kompyuter, o'sha chipga bog'langan o'z SSH kalitiga ega bo'lishi mumkin. Hech qanday maxfiy narsa kompyuterlaringiz o'rtasida hech qachon nusxalanmaydi va noutbukni yo'qotish bitta kalitni olib tashlashni anglatadi. Ushbu kompyuterning ochiq kalitini ko'rish uchun `omarchy security ssh key`ni ishga tushiring. Birinchi marta u bittasini yaratadi.

Kalit parol iborasisiz yoki so'rovsiz ishlaydi va uning fayli boshqa har qanday mashinada foydasiz, shuning uchun uni nusxalab boshqa joyda ishlatib bo'lmaydi. Ushbu kompyuterda siz sifatida ishlaydigan dastur u ishlayotgan paytda hali ham undan foydalanishi mumkin. TPM kalitlari Ed25519 emas, ECDSA bo'lib, GitHub ham, OpenSSH ham buni qabul qiladi.

TPM bo'lmagan kompyuter, masalan Apple Silicon Mac, Omarchydan kalit olmaydi. Parol iborasi bilan o'zingiznikini olib keling.

Kalitni kompyuterlaringiz o'rtasida ishlatish uchun SSH menyusida Publish va Revokeni ko'rsatish uchun `gh auth login` bilan kiring.

1. Har bir kompyuterda _Sozlash > Xavfsizlik > SSH > Kalitni GitHubga e'lon qilish_ni tanlang yoki `omarchy security ssh publish`ni ishga tushiring. Agar hali bittasi bo'lmasa, u kalitni yaratadi, undan nusxa ko'chiradi va uni qo'shish uchun GitHub sahifasini ochadi. Uni kompyuter nomi bilan sarlavhalang, shunda ularni bir-biridan ajrata olasiz. Bu sizga SSH orqali `git push` qilish imkonini ham beradi.
2. Kirishni xohlagan kompyuteringizda _Sozlash > Xavfsizlik > SSH > Kirishlarga ruxsat berish_ni tanlang va kalitlaringizni GitHubdan olishni tanlang.
3. Kompyuter qo'shsangiz yoki uni iste'foga chiqarsangiz, kiradigan kompyuterlarda _Sozlash > Xavfsizlik > SSH > Kalitlarni GitHubdan sinxronlash_ni tanlang (yoki `omarchy security ssh sync`ni ishga tushiring). U o'shandan beri e'lon qilingan kalitlarni qo'shadi va GitHubdan o'chirgan kalitlaringizni olib tashlaydi. Qo'lda qo'shgan kalitlaringiz tegilmasdan qoladi. Har bir hisob uning GitHub hisob IDsiga biriktirilgan, shuning uchun boshqa birov hech qachon foydalanuvchi nomingizni egallab olsa, sinxronlash ularning kalitlarini kiritishdan ko'ra rad etadi. O'z hisobingiz nomini o'zgartirgandan so'ng, yangi nomni sinxronlang.

Kompyuterni iste'foga chiqarish yoki yo'qotganingizni uzib qo'yish uchun _Sozlash > Xavfsizlik > SSH > GitHubda kalitni bekor qilish_ni tanlang (yoki `omarchy security ssh revoke`ni ishga tushiring). U GitHubdagi kalitlaringiz sahifasini ochadi va ushbu kompyuterning barmoq izini ko'rsatadi, shunda siz to'g'ri kelganini o'chirishingiz mumkin, keyin 3-qadamdagidek sinxronlang. Agar GitHub hisobingizdagi oxirgi kalitni o'chirsangiz, sinxronlash sizni tashqarida qoldirishdan ko'ra rad etadi, shuning uchun uning `github:` qatorini `~/.ssh/authorized_keys`dan qo'lda olib tashlang.

Agar sinxronlangan hisobdagi har bir kalitda allaqachon mahalliy SSH cheklovlari bo'lsa, sinxronlash uning GitHub hisob IDsini `~/.ssh/authorized_keys`dagi `# omarchy-ssh-sync` izohida qayd etadi. Cheklangan kalitlaringizni saqlab qolgan holda sinxronlashni to'xtatish uchun o'sha izohni olib tashlang.

GitHub u bilan bir yil davomida ishlatilmagan kalitlarni olib tashlaydi. Faqat boshqa kompyuterlaringizga kiradigan kompyuter shu tarzda tushib qoladi va keyingi sinxronlash uning kirishini olib tashlaydi.

## SSH agenti

TPM bo'lgan kompyuterda Omarchy qutidan chiqqan holatdayoq SSH agentini ishga tushiradi: ushbu kompyuter kalitini saqlaydigan TPM agenti. `ssh-add` bilan qo'shadigan boshqa kalitlaringiz uning ortidagi OpenSSHning o'z agentiga boradi, shuning uchun bitta agent ikkalasiga ham xizmat qiladi va siz har bir kirishda kalitning parol iborasini bir marta kiritasiz.

Agar siz avval eski gcr agentini sozlagan bo'lsangiz, Omarchy uni tegilmasdan qoldirdi. Ko'chish uchun _Sozlash > Xavfsizlik > SSH > TPMga o'tish_ni tanlang, keyin chiqing va qayta kiring. U ushbu kompyuterning kalitini yaratadi va agar `~/.ssh/config` sshni gcrga yuborsa, u o'sha qatorni TPM agentiga yo'naltiradi va eski faylni `~/.ssh/config.bak` sifatida saqlaydi. gcr kalitlar halqangizdan qulfdan chiqaradigan kalitni qulfdan chiqarish uchun har bir kirishdan keyin `ssh-add path/to/private-key`ni ishga tushiring.

Agar siz SSH uchun 1Passworddan foydalansangiz, uning `~/.ssh/config`dagi `IdentityAgent` qatori sshni ushbu kompyuter kalitidan o'tkazib yuboradi va `omarchy security ssh key` shuni aytadi. TPM kalitidan foydalanish uchun o'sha qatorni olib tashlang yoki ikkalasini ham saqlang: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` TPM agentiga 1Password kalitlariga ham yetish imkonini qanday berishni ko'rsatadi.

## Xavfsizlik devori

Xavfsizlik devori odatiy bo'yicha yoqilgan va bir nechta istisnolardan tashqari barcha kiruvchi trafikni bloklaydi:

| Kirishga ruxsat berilgan | Sababi |
| --- | --- |
| 53317-port | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (5353-port) | Printerlar va tarmog'ingizdagi boshqa qurilmalarga bir-birini topish imkonini beradi. U u yerda kompyuteringiz nomini ham e'lon qiladi. |
| Ping, DHCP va UPnP discovery | UFWning standart ruxsatlari, jumladan routeringizdan manzil olish |
| Docker konteynerlaridan DNS so'rovlari | Faqat Docker ko'prigi manzilida (172.17.0.1), kompyuterning o'z resolverida, Docker o'z konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi |

Ochiq bo'lishini kutishingiz mumkin bo'lgan yana ikkita narsa qulflangan:

- **SSH o'chirilgan**, siz uni _Sozlash > Xavfsizlik > SSH > Kirishlarga ruxsat berish_ orqali yoqmaguningizcha, bu sizning SSH kalitingizga ruxsat beradi, parol orqali kirishlarni o'chiradi va faqat shundan keyingina 22-portni ochadi (brute forcega qarshi tezlik cheklangan). Xuddi shu menyudagi _Kirishlarni to'xtatish_ uni yana o'chiradi.
- **Docker tasodifan dunyoga portlarni ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo'lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta'minotingiz qayerdan keladi

Odatiy bo'yicha, Omarchy faqat Archning o'z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARMnikidagi) paketlarga va o'zining Omarchy Package Repositorysiga tayanadi. Siz AURdan dasturiy ta'minot o'rnatishingiz mumkin, lekin asosiy o'rnatish buni qilmaydi. Faqat bir nechta ixtiyoriy o'rnatishlar, masalan uchinchi tomon brauzerlari, AURdan oladi.

Omarchyning tarqatish infratuzilmasi (ISOlar, Omarchy paketlari, Arch ko'zgusi) Cloudflarenning CDNida, uning DDoS himoyasi ortida joylashtirilgan bo'lib, bu uni mavjud holda saqlaydi. Hamma narsa imzolangan, [imzolash kalitlari](#signing-keys)ga qarang.

## Siz allaqachon ishlatgan mashinani topshirish

Agar mashinangizni boshqa birovga topshirayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _O'chirish > Zavod holatiga qaytarish_ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa drayv shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home`dagi hamma narsani o'chirib tashlaydi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgarishlaringizni tashlab yuboradi va mashina identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va hammasi. Qayta ishga tushgan narsa birinchi yuklashdagi sozlash ustasi bo'lib, yangi egasi o'z ismini va parolini kiritishga tayyor, bu parol agar drayv shifrlangan bo'lsa, uni ham qulfdan chiqaradi.

Avval bilish kerak bo'lgan uch narsa:

- U o'rnatuvchi oladigan asosiy [surat](48-system-snapshots.md)ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISOdan o'rnatilgan mashinalarda mavjud.
- Zavod holatiga qaytarish xavfsiz o'chirish emas. Shifrlanmagan drayvda u fayllaringizni o'chiradi, shifrlanganida esa u yerda bo'lgan narsani qayta shifrlamasdan parolni o'zgartiradi. Agar ma'lumotlar nozik bo'lgan bo'lsa, qayta o'rnatishdan va mashinani topshirishdan oldin drayv ishlab chiqaruvchisining xavfsiz o'chirish tartibidan foydalaning.
- Agar Secure Bootni yoqqan bo'lsangiz, qaytarishdan oldin [uni o'chiring](#turn-off-secure-boot). Secure Boot uchun systemd-bootga ko'chirilgan mashina asl yuklagichiga qaytadi, shuning uchun uning keyingi egasi Secure Bootni boshidan sozlaydi.

## Imzolash kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun siz yuklab olganingiz Omarchy e'lon qilgan narsa ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.orgda tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o'z ichiga oladi va kelajakdagi har qanday kalit o'zgarishi mashinangizga shu tarzda yetib keladi.

Har qanday ISO relizi uchun imzoni uning URLsiga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Xitoy nashrining ISOlari uning o'rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringiz yuklagich (Omarchyni ishga tushiradigan kichik dastur) va kernel ularni ishga tushirishidan oldin imzolanganini tekshirishiga majbur qiladi, shuning uchun buzilgan hech narsa yuklanishda yuklana olmaydi. Sizga u kundalik foydalanish uchun kerak emas, lekin ba'zi o'yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U aksariyat Intel va AMD PClarda va TPM 2.0, ARM SMMU va imzolangan ARM64 kerneliga (`linux-omarchy-efi-signed`, masalan qo'llab-quvvatlanadigan Snapdragon noutbuklari) ega UEFI ARM64 mashinalarida ishlaydi. U Maclarda, Raspberry Pida, Steam Deckda yoki TPM 2.0 yoki UEFI Secure Boot kalitlarini boshqarishi bo'lmagan ARM mashinalarida mavjud emas.

Uni sozlashning eng oson yo'li Omarchy menyusidagi (`Super + Space`) _Sozlash > Xavfsizlik > Secure Boot_ bo'lib, u sizni sozlash bo'ylab yo'naltiradi va har bir qayta yuklashdan keyin qayta ochiladi. Agar o'sha menyu elementi u yerda bo'lmasa, Secure Boot ushbu o'rnatishda mavjud emas. Quyidagi qadamlar qo'lda qilingan o'sha narsadir. MSI platalarida [Secure Bootni yoqish](#turn-on-secure-boot)ning 4-qadamidagi mikrodastur oldindan o'rnatilgan sozlamasini ham tekshiring.

Bir nechta qadam UEFI sozlamalaringizda, avval BIOS deb atalgan mikrodastur sozlash ekranida sodir bo'ladi. `systemctl reboot --firmware-setup` to'g'ridan-to'g'ri unga qayta yuklanadi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan paytda gibernatsiya ishlamaydi.
- Ba'zi eski suratlarni tiklab bo'lmaydi.

Keyin bularning har birini tekshiring:

- **BitLocker bilan Windows?** UEFI sozlamalaringizda biror narsani o'zgartirishdan oldin [BitLockerni to'xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update`ni ishga tushiring va u so'rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi bo'lgan **TPM 2.0**ni (ko'pincha Intel PTT yoki AMD fTPM deb ataladi) va qurilmalar xotirada nimaga yeta olishini cheklaydigan **IOMMU**ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz bunga ruxsat berishi kerak. Ba'zi noutbuklar, masalan ko'plab Razer Bladelar, bunga ruxsat bermaydi va hali Secure Bootdan foydalana olmaydi.
- **Hali ham MBR disk bilan Liminedamisiz?** Omarchy Secure Boot uchun systemd-bootga o'tishidan oldin, EFI tizim bo'limingizni saqlaydigan disk GPTdan foydalanishi kerak. Agar u MBR (`dos`)ni topsa, o'tish o'zgarishlar qilishdan oldin to'xtaydi.
- **Qaysi yuklagich?** `omarchy boot backend`ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlar o'rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Boot kerak bo'lgan yuklagich bo'lgan systemd-bootga ko'chiradi. Bu ikki marta qayta yuklashni talab qiladi va uni bekor qilib bo'lmaydi. Ko'chirish eski suratlaringizni o'chiradi va Windows yuklash menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z yuklash menyusi Windowsni ishga tushira olishiga ishonch hosil qiling.

### Secure Bootni yoqish

1. Kompyuteringiz tayyorligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating ([Muammolarni bartaraf etish](#troubleshooting)ga qarang) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Bootni sozlagan va uning kalitlarini saqlagan bo'lsangiz yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o'ting. Agar siz boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to'xtang va o'sha kalitlarni boshqaradigan kishi bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko'rsatilganidek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchyga qaytgach, Secure Boot kalitlarini ro'yxatga oling:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14da `systemctl reboot --firmware-setup` bilan to'g'ridan-to'g'ri UEFI sozlamalariga qayta yuklang va Omarchyni yuklashdan oldin **Secure Boot**ni **Enabled**ga o'rnating. **Clear All Secure Boot Keys**dan keyingi birinchi yuklashda HP mikrodasturi yangi ro'yxatga olingan kalitlarni bir marta o'chirib tashlashi mumkin (hatto to'g'ridan-to'g'ri UEFIga kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled**ni ko'rsatsa, saqlamasdan chiqing, yana bir marta ro'yxatga oling, keyin UEFIda **Secure Boot**ni yoqing. Boshqa modellarda odatdagidek qayta yuklang.

4. Aksariyat kompyuterlar bundan keyin Secure Bootni o'zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida **OS Type**ni ham **Windows UEFI Mode**ga o'rnating.

   MSI platalarida, agar UEFI sozlamalaringizda **Secure Boot Preset** varianti bo'lsa, Secure Boot avtomatik yoqilgan bo'lsa ham, u **Maximum Security**ga o'rnatilganiga ishonch hosil qiling. Agar BitLockerni to'xtatib turgan bo'lsangiz, uni davom ettirishdan oldin buni qiling. **Hardware/OS Compatibility** oldindan o'rnatilgan sozlamasi imzo tekshiruvlaridan o'ta olmaydigan yuklash komponentlariga ruxsat berishi mumkin.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLockerni to'xtatib turgan bo'lsangiz, Windowsga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**Barcha** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys** yoki **Reset BIOS Defaults**ni tanlamang. Menyu nomlari modellar o'rtasida farq qiladi, shuning uchun uni topa olmasangiz kompyuteringiz qo'llanmasini tekshiring.

| Brend | Uni qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**ni yoqing, keyin **Delete All Keys**. Custom Modeni yoqilgan holda qoldiring. InsydeH2O _Security_ menyusiga ega modellarda (masalan XPS 13 DX13260), **Secure Boot**ni **Enabled**ga, **Select Secure Mode**ni **Audit Mode**ga o'rnating, keyin _Expert Key Management_ ostida **Custom Mode**ni yoqing va **Delete all Keys**ni **YES**ga o'rnating; qayta yuklashda ko'rsatilgan har qanday tasdiqlash kodini qabul qiling. [Muammolarni bartaraf etish](#troubleshooting)ga qarang. Agar shundan keyin grafik kartaga ega ish stoli kompyuterida ishga tushirishda ekran qora bo'lib qolsa, monitorni uning o'rniga anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**ni **Custom**ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**ni **Custom**ga o'rnating, **Provision Factory Default Keys**ni o'chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**ni **Custom**ga o'rnating, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving**ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**ni **Custom**ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBookda _Boot Options_): **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**ni yoqilgan holda qoldiring. |

### Windows va BitLocker

BitLocker Windowsning disk shifrlashi bo'lib, yuklash sozlamasi o'zgarganda u tiklash kalitini talab qilishi mumkin. Shuning uchun agar siz Windowsni BitLocker bilan ham ishlatsangiz, Secure Bootni sozlayotganingizda uni to'xtatib turing. (Bu yerda to'xtatib turish yetarli. Omarchyni Windows yoniga o'rnatish boshqacha: buning uchun BitLocker [butunlay o'chirilishi](04-dual-boot-install.md#bitlocker) kerak.)

Avval 48 xonali tiklash kalitingizni ushbu kompyuterdan boshqa joyda saqlang. Keyin, har qanday UEFI sozlamalarini o'zgartirishdan oldin, Windowsda administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLockerni qayta yoqishga tayyor bo'lganingizda, Windowsni kompyuteringizning o'z yuklash menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootni o'chirish

1. Agar siz Windowsni BitLocker bilan ishlatsangiz, avval [uni to'xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot**ni **Disabled**ga o'rnating.
3. Omarchyga qaytgach, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLockerni to'xtatib turgan bo'lsangiz, Windowsga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Tuzatish |
|---|---|
| Tekshiruv DKMS modullarini tilga oladi | DKMS modullari kompyuteringiz o'zi yaratgan drayverlar bo'lib, Secure Boot ularni yuklay olmaydi. U nomlagan `-dkms` paketini va uning `/var/lib/dkms`dagi qolgan papkasini olib tashlang yoki uni Omarchyning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers`ni ishga tushiring. Imzolangan drayverlar `linux-omarchy` sizning yagona kernelingiz bo'lishini va yangilanishlardan ushlab qolinmasligini talab qiladi. |
| TPM 2.0 yetishmayapti | UEFI sozlamalaringizda **TPM 2.0** (Intel PTT yoki AMD fTPM)ni yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256**ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi**ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild`ni ishga tushiring va qayta yuklang. |
| Ro'yxatga olish paytida `immutable` kalit xatosi | Mikrodasturingiz faqat bitta kalitni tozalagan bo'lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo'lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| Sozlash sizdan kalitlarni tozalashni so'rashda davom etadi yoki UEFI faqat **Audit Mode**ni taklif qiladi | Ta'sirlangan Dell mikrodasturida barcha Secure Boot kalitlarini tozalang va UEFIda **Audit Mode**ni tanlang. XPS 13 DX13260 InsydeH2O mikrodasturida (_Security_ yorlig'i), **Secure Boot**ni **Enabled**ga, **Select Secure Mode**ni **Audit Mode**ga o'rnating, keyin _Expert Key Management_ ostida **Custom Mode**ni **Enabled**ga va **Delete all Keys**ni **YES**ga o'rnating va qayta yuklashda ko'rsatilgan tasdiqlash kodini qabul qiling. Mikrodastur Audit Modeda bo'lgan paytda Secure Bootni majburlash o'chirilgan holda qoladi. Omarchyni yuklang va _Sozlash > Xavfsizlik > Secure Boot_ni oching. Agar taklif qilinsa **Re-enroll Secure Boot keys**ni tanlang, keyin **Enable Secure Boot now?**ni tasdiqlang va ustaning qayta yuklash ko'rsatmalariga amal qiling. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot**ni yoqing. ASUS platalarida **OS Type**ni ham **Windows UEFI Mode**ga o'rnating. |
| `extra signature` xatosi | Boshqa vosita, masalan `sbctl sign`, Omarchyning yuklash fayllarini qayta imzolagan. `sudo omarchy boot secure status`ni ishga tushiring va `sbctl tracking` qatorida sanab o'tilgan har bir yo'l uchun `sudo sbctl remove-file <path>`dan foydalaning. Agar xato kernelni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u yuklagichni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed`ni ishga tushiring. Keyin `sudo omarchy boot rebuild`ni ishga tushiring. Omarchy fayllarida `sbctl sign`dan foydalanmang. |
| Zavod holatiga qaytarish yoki suratni tiklash ishlashdan bosh tortadi | Avval [Secure Bootni o'chiring](#turn-off-secure-boot). |
