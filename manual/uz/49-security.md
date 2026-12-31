# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu _Real Work_ ni _Real World_ da bajarish uchun ishlata oladigan operatsion tizim bo'lishi kerak, bunda noutbukni yo'qotish xavfsizlik favqulodda holatiga olib kelmasligi lozim. Tayyor holatda, siz hech narsa sozlashingiz shart bo'lmagan holda:

- **Joriy Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U Linux disk shifrlashining standarti bo'lgan LUKS dan foydalanadi. Kompyuteringiz yo'qolsa yoki o'g'irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o'rnatmalar shifrlashsiz sozlangan bo'lishi mumkin.
- **Firewall yoqilgan.** Uy tarmog'iga kerak bo'lgan ozgina narsadan tashqari barcha kiruvchi trafik bloklanadi. [Firewall](#the-firewall) ga qarang.
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Omarchy asoslangan distributiv bo'lgan Arch rolling distributivdir, shuning uchun har qanday zaiflik uchun tuzatish paketlangan zahoti mavjud bo'ladi. `omarchy update` ni ishga tushiring va u sizda bo'ladi.
- **Dasturiy ta'minotingiz qisqa manbalar ro'yxatidan keladi.** [Dasturiy ta'minotingiz qayerdan kelishi](#where-your-software-comes-from) ga qarang.

Ushbu bobning qolgan qismi siz o'zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so'rashi, mashinani qanday topshirish va Secure Boot. Barmoq izi va FIDO2 bilan kirish uchun [apparat autentifikatsiyasi](38-hardware-authentication.md) ga qarang.

## Parollaringizni o'zgartirish

Shifrlangan o'rnatmada ikkita parol bor: biri yuklanishda diskni ochadi, ikkinchisi kirish va `sudo` uchun. O'rnatish ularni bir xil qiladi, Omarchy menyusidagi (`Super + Space`) _Update > Password_ esa ikkalasini birgalikda o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi. U avval joriy disk parolini, keyin yangisini so'raydi, disk parolini o'zgartiradi, so'ng kirish parolingizni shunga mos qilib belgilaydi.

- Disk shifrlanmagan mashinada u faqat kirish parolingizni o'zgartiradi.
- Agar o'zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring. U hozir diskni ochadigan parolni so'raydi, o'zgartirishni yakunlaydi va kirish parolingizni shunga belgilaydi.
- Boshqa shifrlangan disk parolini o'zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Kompyuterni baham ko'rish

_Setup > Users > Add_ boshqa birovga kompyuteringizda hisob beradi. Har kim o'z parolini tanlaydi va kimligingizni aytish uchun shu parolning o'zi kifoya qiladi: kompyuter ishga tushganda o'zingiznikini kiritsangiz, ish stolingiz ochiladi, ularningkini kiritsangiz, ularningki ochiladi. Kirish ekrani ham xuddi shunday ishlaydi.

Odamni almashtirish uchun ekranni qulflang va ularga o'z parolini kiritishga ruxsat bering. Ish stolingiz ularningki ortida ochiq qoladi va ularningkini qulflab, o'zingiznikini kiritganingizda, uni qoldirgan holatingizda qaytadi. Yuqori panelning o'ng chetidagi odamlar belgisi kim kirganini va har kimning fayllari qancha joy egallashini ko'rsatadi; u yerda kimnidir tanlash ekranni siz uchun qulflaydi. O'chirish yoki qayta ishga tushirish boshqa birov hali kirib turgan bo'lsa, sizni ogohlantiradi.

- **Administratorlar** tizimni o'zgartira oladi va odamlarni qo'sha yoki o'chira oladi. **Standard** foydalanuvchilar buni qila olmaydi.
- Har bir parol boshqalarningkidan farq qilishi kerak. Administrator _Setup > Users_ ostida har kim uchun yangisini belgilay oladi. Standard foydalanuvchilar o'zinikini _Update > Password_ ostida o'zgartiradi, kompyuter shifrlangan hollar bundan mustasno, unda buni administrator qiladi.
- Shifrlangan kompyuterda har bir odamning paroli diskni ochadi, shuning uchun disk faqat ularning eng zaifiganchalik xavfsizdir. Hisoblar kundalik foydalanishda odamlarni bir-birining fayllaridan uzoq tutadi, lekin diskni ocha oladigan va qanday qilishni biladigan odam undagi hamma narsani o'qiy oladi, shuning uchun kompyuterni o'zingiz ishongan odamlar bilan baham ko'ring.
- Disk qulfi (quyida) bir kishi uchun ishlaydi. Ikkinchisini qo'shish uni, tiklash kaliti bilan birga, o'chiradi.
- Kimnidir o'chirganingizda, uning paroli diskni ochmay qo'yadi. Uning fayllarini saqlab qolishingiz mumkin, ular keyin sizniki bo'ladi.

## Parolsiz sudo

Ba'zida `sudo` so'ramay qo'yishini xohlaysiz, ko'pincha AI agent siz uchun uzoq tizim ishini bajarayotganda. _Setup > Security > Passwordless Sudo_ buni yoqadi va siz o'chirmaguningizcha u yoqilganicha qoladi, qayta yuklashlarda ham. Ogohlantirish belgisi, ko'pchilik mavzularda qizil, butun vaqt davomida yuqori paneldagi boshqa ko'rsatkichlar yonida turadi. Parolsiz sudo ni o'chirish uchun uni bosing yoki buyruqni yana ishga tushiring. Terminaldan bu `omarchy security passwordless sudo`.

Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz sudo o'chirilganini anglatmaydi.

Bunga ochiq ko'z bilan qarang: u yoqilgan paytda, sizning foydalanuvchingiz sifatida ishlayotgan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Maqsad ham shu, xavf ham shu.

## Disk qulfi

TPM 2.0 xavfsizlik chipiga ega kompyuterda _Setup > Security > Disk Lock_ shifrlangan diskingizni ushbu kompyuterga bog'laydi. Siz hali ham ishga tushishda o'sha disk parolini kiritasiz, lekin u faqat chip bilan birgalikda ishlaydi, shuning uchun kimdir diskni chiqarib olsa yoki nusxalasa, uni faqat parol bilan ocha olmaydi. Yangi o'rnatma odatda kompyuter qo'llab-quvvatlaganda buni o'zi yoqadi, lekin o'zingiz tayyorlagan shifrlangan diskda uni o'chirilgan holda qoldiradi.

Uni yoqish sizga tiklash kalitini beradi, diskda allaqachon bittasi bo'lgan hollar bundan mustasno. Uni parol menejeringizda saqlang: chip hech qachon qayta o'rnatilsa yoki almashtirilsa, u diskni ochadi. Uni o'chirish uchun Disk Lock ni yana tanlang, buni diskni boshqa kompyuterga ko'chirishdan yoki anakartni almashtirishdan oldin qilishingiz kerak. Terminalda `omarchy security tpm` ham xuddi shuni qiladi.

## Parolsiz kirish

Ba'zi mashinalar disk parolini kiritadigan hech kim bo'lmagan holda ishga tushishi kerak: uzoqdagi mashina, uy serveri yoki agentga topshirganingiz. _Setup > Security > Passwordless Login_ diskni ochadigan kalitni yuklash obraziga joylashtiradi, shuning uchun mashina to'g'ridan-to'g'ri ish stolingizga yuklanadi. Uyqudan yoki bo'sh turgan ekrandan uyg'onish ham parolingizni so'ramay qo'yadi, shuning uchun sizdan faqat ekranni o'zingiz qulflaganingizda so'raladi. U yuqori panelda ogohlantirish belgisi bilan, siz shu belgini bosmaguningizcha yoki uni o'chirish uchun yana ishga tushirmaguningizcha yoqilganicha qoladi, bu kalitni diskdan olib tashlaydi.

U yoqilgan paytda, shifrlash mashinani uni olib ketgan odamdan endi himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing. (Bunday mashinalarni qo'lsiz o'rnatish uchun [qarovsiz o'rnatishlar](06-unattended-installs.md) ga qarang.)

## SSH kalitlari

2016 yildan beri ko'pchilik noutbuklarga o'rnatilgan xavfsizlik chipi bo'lgan TPM ga ega har bir kompyuter o'z SSH kalitiga ega bo'lishi mumkin, shu chipga bog'langan. Hech qachon hech qanday sir kompyuterlaringiz orasida nusxalanmaydi va noutbukni yo'qotish bitta kalitni olib tashlashni anglatadi. Ushbu kompyuterning ochiq kalitini ko'rish uchun `omarchy security ssh key` ni ishga tushiring. Birinchi marta u bittasini yaratadi.

Kalit parol iborasisiz yoki so'rovsiz ishlaydi va uning fayli boshqa har qanday mashinada foydasizdir, shuning uchun uni nusxalab olib, boshqa joyda ishlatib bo'lmaydi. Ushbu kompyuterda siz sifatida ishlayotgan dastur u ishlayotgan paytda hali ham undan foydalana oladi. TPM kalitlari Ed25519 emas, ECDSA dir, GitHub ham, OpenSSH ham buni qabul qiladi.

Apple Silicon Mac kabi TPM siz kompyuter Omarchy dan kalit olmaydi. Parol iborasi bilan o'zingiznikini olib keling.

Kalitni kompyuterlaringiz orasida ishlatish uchun SSH menyusida Publish va Revoke ni ko'rsatish uchun `gh auth login` bilan kiring.

1. Har bir kompyuterda _Setup > Security > SSH > Publish Key to GitHub_ ni tanlang yoki `omarchy security ssh publish` ni ishga tushiring. Agar hali kalit bo'lmasa, u kalit yaratadi, uni nusxalaydi va uni qo'shish uchun GitHub sahifasini ochadi. Uni kompyuter nomi bilan sarlavhalang, shunda ularni bir-biridan ajrata olasiz. Bu sizga SSH orqali `git push` qilish imkonini ham beradi.
2. Kirmoqchi bo'lgan kompyuterda _Setup > Security > SSH > Allow Logins_ ni tanlang va kalitlaringizni GitHub dan olishni tanlang.
3. Kompyuter qo'shganingizda yoki uni iste'foga chiqarganingizda, kiradiganlaringizda _Setup > Security > SSH > Sync Keys from GitHub_ ni tanlang (yoki `omarchy security ssh sync` ni ishga tushiring). U o'shandan beri e'lon qilingan kalitlarni qo'shadi va GitHub dan o'chirganlaringizni olib tashlaydi. Qo'lda qo'shgan kalitlaringiz tegilmay qoldiriladi. Har bir hisob o'z GitHub hisob ID siga biriktirilgan, shuning uchun boshqa birov hech qachon foydalanuvchi nomingizni egallab olsa, sinxronlash ularning kalitlarini kiritishdan ko'ra rad etadi. O'z hisobingiz nomini o'zgartirgandan keyin yangi nomni sinxronlang.

Kompyuterni iste'foga chiqarish yoki yo'qotganingizni uzish uchun _Setup > Security > SSH > Revoke Key on GitHub_ ni tanlang (yoki `omarchy security ssh revoke` ni ishga tushiring). U GitHub dagi kalitlaringiz sahifasini ochadi va ushbu kompyuterning barmoq izini ko'rsatadi, shunda to'g'risini o'chirishingiz mumkin, keyin 3-qadamdagidek sinxronlang. Agar GitHub hisobingizdagi oxirgi kalitni o'chirsangiz, sinxronlash sizni tashqarida qoldirishdan ko'ra rad etadi, shuning uchun uning `github:` qatorini `~/.ssh/authorized_keys` dan qo'lda olib tashlang.

Agar sinxronlangan hisobdagi har bir kalitda allaqachon mahalliy SSH cheklovlari bo'lsa, sinxronlash uning GitHub hisob ID sini `~/.ssh/authorized_keys` dagi `# omarchy-ssh-sync` izohida qayd etadi. Cheklangan kalitlaringizni saqlab qolib, sinxronlashni to'xtatish uchun shu izohni olib tashlang.

GitHub bir yil davomida u bilan ishlatilmagan kalitlarni olib tashlaydi. Faqat boshqa kompyuterlaringizga kiradigan kompyuter shu tarzda tushib qoladi va keyingi sinxronlash uning kirishini olib tashlaydi.

## SSH agent

TPM ga ega kompyuterda Omarchy tayyor holatda SSH agentni ishga tushiradi: ushbu kompyuterning kalitini saqlaydigan TPM agent. `ssh-add` bilan qo'shadigan boshqa kalitlaringiz uning ortidagi OpenSSH ning o'z agentiga boradi, shuning uchun bitta agent ikkalasiga ham xizmat qiladi va siz kalitning parol iborasini har bir kirishda bir marta kiritasiz.

Agar oldin eski gcr agentni sozlagan bo'lsangiz, Omarchy uni tegmay qoldirdi. Ko'chish uchun _Setup > Security > SSH > Switch to TPM_ ni tanlang, keyin chiqib, qayta kiring. U ushbu kompyuterning kalitini yaratadi va agar `~/.ssh/config` ssh ni gcr ga yuborsa, u shu qatorni TPM agentga yo'naltiradi va eski faylni `~/.ssh/config.bak` sifatida saqlaydi. gcr kalit halqangizdan ochadigan kalitni ochish uchun har bir kirishdan keyin `ssh-add path/to/private-key` ni ishga tushiring.

Agar SSH uchun 1Password dan foydalansangiz, uning `~/.ssh/config` dagi `IdentityAgent` qatori ssh ni ushbu kompyuterning kalitidan o'tkazib yuboradi va `omarchy security ssh key` shuni aytadi. TPM kalitidan foydalanish uchun shu qatorni olib tashlang yoki ikkalasini ham saqlang: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` TPM agentga 1Password kalitlariga ham yetishiga qanday ruxsat berishni ko'rsatadi.

## Firewall

Firewall sukut bo'yicha yoqilgan va bir nechta istisnolardan tashqari barcha kiruvchi trafikni bloklaydi:

| Ruxsat berilgan kiruvchi | Sababi |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (port 5353) | Printerlar va tarmog'ingizdagi boshqa qurilmalarga bir-birini topish imkonini beradi. U yerda kompyuteringiz nomini ham e'lon qiladi. |
| Ping, DHCP va UPnP aniqlash | UFW ning standart ruxsatlari, jumladan routeringizdan manzil olish |
| Docker konteynerlaridan DNS so'rovlari | Faqat Docker bridge manzilida (172.17.0.1), kompyuterning o'z resolverida, Docker konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi |

Ochiq bo'lishini kutishingiz mumkin bo'lgan yana ikkita narsa qulflangan:

- **SSH o'chirilgan**, siz uni _Setup > Security > SSH > Allow Logins_ orqali yoqmaguningizcha, bu SSH kalitingizga ruxsat beradi, parol bilan kirishni o'chiradi va shundan keyingina 22-portni ochadi (brute force ga qarshi tezlik cheklangan). Xuddi shu menyudagi _Stop Logins_ uni yana o'chiradi.
- **Docker tasodifan portlarni dunyoga ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo'lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta'minotingiz qayerdan keladi

Sukut bo'yicha Omarchy faqat Arch ning o'z core/extra/multilib repository laridagi (ARM mashinalarida Arch Linux ARM ning) va o'zining Omarchy Package Repository sidagi paketlarga tayanadi. O'rnatilgan brauzer va muharrir o'rnatuvchilari ham ushbu repository lardan foydalanadi. Siz hali ham _Install > AUR_ yordamida AUR dan dasturiy ta'minot o'rnatishingiz mumkin.

Omarchy ning tarqatish infratuzilmasi (ISO lar, Omarchy paketlari, Arch mirror i) Cloudflare CDN ida, uning DDoS himoyasi ortida joylashtirilgan, bu uni mavjud holda saqlaydi. Hammasi imzolangan, [imzolash kalitlari](#signing-keys) ga qarang.

## Ishlatib bo'lgan mashinani topshirish

Agar mashinangizni boshqa birovga topshirayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa disk shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chiradi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgarishlaringizni tashlab yuboradi va mashina identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va hammasi. Qaytib keladigan narsa birinchi yuklashdagi sozlash ustasi bo'lib, yangi egasi o'z nomi va parolini kiritishga tayyor, bu shifrlangan bo'lsa diskni ham ochadi.

Avval bilish kerak bo'lgan uchta narsa:

- U o'rnatuvchi oladigan asosiy [snapshot](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO sidan o'rnatilgan mashinalarda mavjud.
- Factory reset xavfsiz o'chirish emas. Shifrlanmagan diskda u fayllaringizni o'chiradi, shifrlanganida esa u yerda bo'lganini qayta shifrlamasdan parolni o'zgartiradi. Agar ma'lumotlar nozik bo'lgan bo'lsa, qayta o'rnatish va mashinani topshirishdan oldin disk ishlab chiqaruvchisining xavfsiz o'chirish tartibidan foydalaning.
- Agar Secure Boot ni yoqqan bo'lsangiz, reset dan oldin [uni o'chiring](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga ko'chirilgan mashina asl bootloader iga qaytadi, shuning uchun uning keyingi egasi Secure Boot ni boshidan sozlaydi.

## Imzolash kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun yuklab olganingiz Omarchy e'lon qilgani ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o'z ichiga oladi va kelajakdagi har qanday kalit o'zgarishi mashinangizga shu tarzda yetib keladi.

Har qanday ISO relizi uchun imzoni uning URL iga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China edition ISO lari buning o'rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringizga bootloader (Omarchy ni ishga tushiradigan kichik dastur) va kernel ularni ishga tushirishdan oldin imzolanganini tekshirishga majbur qiladi, shuning uchun buzilgan hech narsa yuklanishda yuklana olmaydi. Kundalik foydalanish uchun sizga u kerak emas, lekin ba'zi o'yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U ko'pchilik Intel va AMD PC larida va TPM 2.0, ARM SMMU va imzolangan ARM64 kernel (`linux-omarchy-efi-signed`, masalan qo'llab-quvvatlanadigan Snapdragon noutbuklari) ga ega UEFI ARM64 mashinalarida ishlaydi. U Mac larda, Raspberry Pi da, Steam Deck da yoki TPM 2.0 yoki UEFI Secure Boot kalit boshqaruvisiz ARM mashinalarida mavjud emas.

Uni sozlashning eng oson yo'li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ bo'lib, u sizni sozlash bo'ylab yo'naltiradi va har bir qayta yuklashdan keyin qayta ochiladi. Agar shu menyu elementi u yerda bo'lmasa, Secure Boot ushbu o'rnatmada mavjud emas. Quyidagi qadamlar qo'lda qilingan o'sha ishdir. MSI platalarida [Secure Boot ni yoqish](#turn-on-secure-boot) ning 4-qadamidagi firmware preset ini ham tekshiring.

Bir nechta qadam UEFI sozlamalaringizda, avval BIOS deb atalgan firmware sozlash ekranida sodir bo'ladi. `systemctl reboot --firmware-setup` to'g'ridan-to'g'ri unga qayta yuklanadi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan paytda Hibernation ishlamaydi.
- Ba'zi eski snapshot larni tiklab bo'lmaydi.

Keyin ularning har birini tekshiring:

- **BitLocker li Windows?** UEFI sozlamalaringizda biror narsani o'zgartirishdan oldin [BitLocker ni to'xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va u so'rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi bo'lgan **TPM 2.0** ni (ko'pincha Intel PTT yoki AMD fTPM deb ataladi) va qurilmalar xotirada nimalarga yeta olishini to'sib qo'yadigan **IOMMU** ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz sizga ruxsat berishi kerak. Ba'zi noutbuklar, masalan ko'p Razer Blades, ruxsat bermaydi va hali Secure Boot dan foydalana olmaydi.
- **Hali ham MBR diskli Limine damisiz?** Omarchy Secure Boot uchun systemd-boot ga o'tishidan oldin, EFI tizim bo'limingizni saqlaydigan disk GPT dan foydalanishi kerak. Agar u MBR (`dos`) ni topsa, o'tish o'zgarishlar qilishdan oldin to'xtaydi.
- **Qaysi bootloader?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlar o'rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Boot ga kerak bo'lgan bootloader bo'lgan systemd-boot ga ko'chiradi. Bu ikki marta qayta yuklashni talab qiladi va uni bekor qilib bo'lmaydi. Ko'chirish eski snapshot laringizni o'chiradi va Windows yuklash menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z yuklash menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyorligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chop etmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating ([Muammolarni bartaraf etish](#troubleshooting) ga qarang) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Boot ni sozlagan va uning kalitlarini saqlagan bo'lsangiz yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o'ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to'xtang va shu kalitlarni boshqaradigan odam bilan tekshiring. Ularni o'zgartirish boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklaning va Setup Mode ga kirish uchun quyidagi firmware ingiz uchun qadamlarni bajaring. Yakuniy o'zgarishlaringizni saqlang va Omarchy ni yuklang.

3. Omarchy ga qaytib, Secure Boot kalitlarini yozdiring:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da `systemctl reboot --firmware-setup` bilan to'g'ridan-to'g'ri UEFI sozlamalariga qayta yuklaning va Omarchy ni yuklashdan oldin **Secure Boot** ni **Enabled** qilib belgilang. **Clear All Secure Boot Keys** dan keyingi birinchi yuklashda HP firmware yangi yozdirilgan kalitlarni bir marta o'chirib yuborishi mumkin (hatto UEFI ga to'g'ridan-to'g'ri kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko'rsatsa, saqlamasdan chiqing, yana bir marta yozdiring, keyin UEFI da **Secure Boot** ni yoqing. Boshqa modellarda odatdagidek qayta yuklang.

4. Ko'pchilik kompyuterlar shundan keyin Secure Boot ni o'zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** qilib belgilang.

   MSI platalarida, agar UEFI sozlamalaringizda **Secure Boot Preset** opsiyasi bo'lsa, Secure Boot avtomatik yoqilgan bo'lsa ham, uning **Maximum Security** qilib belgilanganiga ishonch hosil qiling. Agar BitLocker ni to'xtatib turgan bo'lsangiz, buni uni davom ettirishdan oldin qiling. **Hardware/OS Compatibility** preset i imzo tekshiruvlaridan o'ta olmaydigan yuklash komponentlariga ruxsat berishi mumkin.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklaning va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

Setup Mode ga kirish uchun firmware ingiz uchun qadamlarni ishlating. Boshqa brendlarda **all** Secure Boot kalitlarini tozalaydigan opsiyani tanlang. **Restore Factory Keys** ni faqat shu qadamlar uni talab qilganda tanlang. **Reset All Keys** va **Reset BIOS Defaults** dan qoching. Menyu nomlari modellar orasida farq qiladi, shuning uchun opsiyani topa olmasangiz kompyuteringiz qo'llanmasini tekshiring.

| Brend | Qayerdan topiladi |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. InsydeH2O _Security_ menyusiga ega modellarda (masalan XPS 13 DX13260), **Secure Boot** ni **Enabled** qilib, **Select Secure Mode** ni **Audit Mode** qilib belgilang, keyin _Expert Key Management_ ostida **Custom Mode** ni yoqing va **Delete all Keys** ni **YES** qilib belgilang; qayta yuklashda ko'rsatilgan har qanday tasdiqlash kodini qabul qiling. [Muammolarni bartaraf etish](#troubleshooting) ga qarang. Agar shundan keyin ishga tushishda grafik kartali desktop da ekran qora bo'lib qolsa, monitorni buning o'rniga anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, **Provision Factory Default Keys** ni o'chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** qilib belgilang, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBook da _Boot Options_): **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > PK Options_: faqat **Platform Key (PK)** ni o'chiring. PK ni o'chirish paytida **Enforce Secure Boot** ni qanday bo'lsa shunday qoldiring. Ta'sirlangan firmware da Secure Boot holatini Linux dan yashirishi mumkin bo'lgan **Erase all Secure Boot Settings** dan qoching. Agar kalitlarni allaqachon o'chirib yuborgan bo'lsangiz, **Enforce Secure Boot** ni o'chiring, **Restore Secure Boot to Factory Settings** ni tanlang, keyin saqlang va Omarchy ni bir marta yuklang. PK ni o'chirish uchun firmware ga qayting va Omarchy kalitlarini yozdirmagunicha **Enforce Secure Boot** ni o'chirilgan holda qoldiring. Yozdirish va qayta yuklashdan keyin, agar Secure Boot o'chirilgan holda qolsa, UEFI da **Enforce Secure Boot** ni qayta yoqing. |

### Windows va BitLocker

BitLocker Windows ning disk shifrlashi bo'lib, yuklash sozlamasi o'zgarganda u tiklash kalitini talab qilishi mumkin. Shuning uchun agar siz Windows ni BitLocker bilan ham ishlatsangiz, Secure Boot ni sozlash paytida uni to'xtatib turing. (Bu yerda to'xtatib turish kifoya qiladi. Omarchy ni Windows yoniga o'rnatish boshqacha: buning uchun BitLocker [butunlay o'chirilishi](04-dual-boot-install.md#bitlocker) kerak.)

Avval 48 xonali tiklash kalitingizni ushbu kompyuterdan boshqa joyda saqlang. Keyin har qanday UEFI sozlamalarini o'zgartirishdan oldin Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo'lganingizda, Windows ni kompyuteringizning o'z yuklash menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o'chirish

1. Agar Windows ni BitLocker bilan ishlatsangiz, avval [uni to'xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklaning va **Secure Boot** ni **Disabled** qilib belgilang.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklaning va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Tuzatish |
|---|---|
| Tekshiruv DKMS modullarini eslatadi | DKMS modullari kompyuteringiz o'zi qurgan drayverlar bo'lib, Secure Boot ularni yuklay olmaydi. U nomlaydigan `-dkms` paketini va uning `/var/lib/dkms` dagi qolgan papkasini olib tashlang yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlar `linux-omarchy` sizning yagona kernel ingiz bo'lishini va yangilanishlardan ushlab qolinmasligini talab qiladi. |
| TPM 2.0 yetishmayapti | UEFI sozlamalaringizda **TPM 2.0** ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Yozdirish paytida `immutable` kalit xatosi | Mavjud firmware kaliti yozdirishni bloklayotgan bo'lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo'lsangiz, Setup Mode ga kirish uchun [firmware ingiz uchun ko'rsatmalar](#clearing-secure-boot-keys) ga amal qiling. |
| Sozlash sizdan kalitlarni tozalashni so'rashda davom etadi yoki UEFI faqat **Audit Mode** ni taklif qiladi | Ta'sirlangan Dell firmware ida barcha Secure Boot kalitlarini tozalang va UEFI da **Audit Mode** ni tanlang. XPS 13 DX13260 InsydeH2O firmware ida (_Security_ yorlig'i), **Secure Boot** ni **Enabled** qilib, **Select Secure Mode** ni **Audit Mode** qilib belgilang, keyin _Expert Key Management_ ostida **Custom Mode** ni **Enabled** qilib va **Delete all Keys** ni **YES** qilib belgilang va qayta yuklashda ko'rsatilgan tasdiqlash kodini qabul qiling. Firmware Audit Mode da bo'lgan paytda Secure Boot majburlashi o'chirilgan holda qoladi. Omarchy ni yuklang va _Setup > Security > Secure Boot_ ni oching. Agar taklif qilinsa **Re-enroll Secure Boot keys** ni tanlang, keyin **Enable Secure Boot now?** ni tasdiqlang va ustaning qayta yuklash ko'rsatmalariga amal qiling. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** qilib belgilang. |
| `extra signature` xatosi | Boshqa vosita, masalan `sbctl sign`, Omarchy ning yuklash fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o'tilgan har bir yo'l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernel ni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u loader ni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Factory reset yoki snapshot tiklash ishga tushishni rad etadi | Avval [Secure Boot ni o'chiring](#turn-off-secure-boot). |
