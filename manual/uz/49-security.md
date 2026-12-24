# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu siz _Real World_ da _Real Work_ qilish uchun ishlata oladigan operatsion tizim bo'lishi uchun mo'ljallangan, bunda noutbukni yo'qotish xavfsizlik favqulodda holatiga olib kelmasligi kerak. Qutidan chiqqan holatda, siz hech narsa sozlashingiz shart bo'lmasdan:

- **Joriy Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U Linux disk shifrlashining standarti bo'lgan LUKS dan foydalanadi. Kompyuteringiz yo'qolsa yoki o'g'irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o'rnatishlar shifrlashsiz sozlangan bo'lishi mumkin.
- **Firewall yoqilgan.** Kiruvchi barcha trafik bloklanadi, uy tarmog'iga kerak bo'lgan ozgina narsalar bundan mustasno. [Firewall](#the-firewall) bo'limiga qarang.
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Omarchy qurilgan distributiv bo'lgan Arch — rolling distributiv, shuning uchun har qanday zaiflik uchun tuzatish paketlangan zahoti mavjud bo'ladi. `omarchy update` ni ishga tushiring va u sizda bo'ladi.
- **Dasturiy ta'minotingiz qisqa manbalar ro'yxatidan keladi.** [Dasturiy ta'minotingiz qayerdan kelishi](#where-your-software-comes-from) bo'limiga qarang.

Ushbu bobning qolgan qismi siz o'zgartira oladigan narsalar haqida: parollaringiz, mashina ularni qachon so'rashi, mashinani boshqasiga qanday topshirish va Secure Boot. Barmoq izi va FIDO2 orqali kirish haqida [apparat autentifikatsiyasi](38-hardware-authentication.md) bo'limiga qarang.

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda ikkita parol bo'ladi: biri yuklanishda diskni ochadi, ikkinchisi kirish va `sudo` uchun. Sozlash ularni bir xil qiladi, Omarchy menyusidagi (`Super + Space`) _Update > Password_ esa ikkalasini birga o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi. U joriy disk parolini, keyin yangi parolni so'raydi, disk parolini o'zgartiradi, keyin esa kirish parolingizni shunga moslab qo'yadi.

- Disk shifrlashi bo'lmagan mashinada u faqat kirish parolingizni o'zgartiradi.
- Agar o'zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring. U hozir diskni ochadigan parolni so'raydi, o'zgartirishni tugatadi va kirish parolingizni shunga qo'yadi.
- Boshqa shifrlangan disk parolini o'zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba'zan `sudo` so'rashni to'xtatishini xohlaysiz, ko'pincha AI agent siz uchun uzoq davom etadigan tizim ishini qilayotganda. _Setup > Security > Passwordless Sudo_ buni yoqadi va u qayta yuklanishlarda ham siz o'chirmaguningizcha yoniq qoladi. Butun vaqt davomida yuqori paneldagi boshqa ko'rsatkichlar yonida qizil ogohlantirish belgisi turadi. Parolsiz sudo ni o'chirish uchun uni bosing yoki buyruqni yana ishga tushiring. Terminaldan bu `omarchy security passwordless sudo` dir.

Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz sudo o'chirilganini anglatmaydi.

Bu borada ko'zingiz ochiq bo'lsin: u yoniq bo'lganda, sizning foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Maqsad ham shunda, xavf ham shunda.

## Parolsiz kirish

Ba'zi mashinalar disk parolini teradigan hech kim bo'lmagan holatda ishga tushishi kerak: masofaviy mashina, uy serveri yoki agentga topshirgan mashinangiz. _Setup > Security > Passwordless Login_ diskni ochadigan kalitni yuklash obraziga qo'yadi, shuning uchun mashina to'g'ridan-to'g'ri ish stolingizga yuklanadi. Uyqudan uyg'onish ham parolingizni so'rashni to'xtatadi. U yuqori panelda qizil ogohlantirish belgisi bilan siz o'sha belgini bosmaguningizcha yoki uni o'chirish uchun yana ishga tushirmaguningizcha yoniq qoladi, bu kalitni diskdan olib tashlaydi.

U yoniq bo'lganda, shifrlash mashinani uni olib ketgan odamdan endi himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing. (Bunday mashinalarni qarovsiz o'rnatish haqida [qarovsiz o'rnatishlar](06-unattended-installs.md) bo'limiga qarang.)

## SSH kalitlari

TPM, ya'ni 2016-yildan beri ko'pchilik noutbuklarga o'rnatilgan xavfsizlik chipi bo'lgan har bir kompyuter, o'sha chipga bog'langan o'z SSH kalitiga ega bo'lishi mumkin. Hech qanday maxfiy narsa kompyuterlaringiz orasida hech qachon ko'chirilmaydi, noutbukni yo'qotish esa bitta kalitni olib tashlashni anglatadi. Ushbu kompyuterning ochiq kalitini ko'rish uchun `omarchy security ssh key` ni ishga tushiring. Birinchi marta u bitta kalit yaratadi.

Kalit parol iborasisiz yoki so'rovsiz ishlaydi, uning fayli esa boshqa har qanday mashinada foydasiz, shuning uchun uni ko'chirib olib boshqa joyda ishlatib bo'lmaydi. Ushbu kompyuterda siz sifatida ishlaydigan dastur u ishlab turganda hali ham undan foydalanishi mumkin. TPM kalitlari Ed25519 emas, ECDSA dir, GitHub ham, OpenSSH ham buni qabul qiladi.

Apple Silicon Mac kabi TPM bo'lmagan kompyuter Omarchy dan kalit olmaydi. Parol iborasi bilan o'zingiznikini olib keling.

Kalitni kompyuterlaringiz orasida ishlatish uchun SSH menyusida Publish va Revoke chiqishi uchun `gh auth login` bilan kiring.

1. Har bir kompyuterda _Setup > Security > SSH > Publish SSH Key to GitHub_ ni tanlang yoki `omarchy security ssh publish` ni ishga tushiring. Agar kalit hali bo'lmasa, u uni yaratadi, nusxa ko'chiradi va uni qo'shish uchun GitHub sahifasini ochadi. Ularni bir-biridan ajrata olishingiz uchun unga kompyuter nomi bilan sarlavha qo'ying. SSH orqali `git push` qila olishingizni ham shu ta'minlaydi.
2. Kirmoqchi bo'lgan kompyuterda _Setup > Security > SSH > Allow SSH Logins_ ni tanlang va kalitlaringizni GitHub dan olishni tanlang.
3. Kompyuter qo'shsangiz yoki uni iste'foga chiqarsangiz, kirmoqchi bo'lgan kompyuterlarda _Setup > Security > SSH > Sync SSH Keys from GitHub_ ni tanlang (yoki `omarchy security ssh sync` ni ishga tushiring). U shu vaqtdan beri e'lon qilingan kalitlarni qo'shadi va GitHub dan o'chirgan kalitlaringizni olib tashlaydi. Qo'lda qo'shgan kalitlaringizga tegilmaydi. Har bir hisob uning GitHub hisob ID siga biriktirilgan, shuning uchun boshqa birov foydalanuvchi nomingizni egallab olsa, sinxronlash ularning kalitlarini kiritishdan ko'ra rad etadi. O'z hisobingiz nomini o'zgartirgandan keyin yangi nomni sinxronlang.

Kompyuterni iste'foga chiqarish yoki yo'qotgan kompyuteringizni uzib qo'yish uchun _Setup > Security > SSH > Revoke SSH Key on GitHub_ ni tanlang (yoki `omarchy security ssh revoke` ni ishga tushiring). U kalitlaringizning GitHub sahifasini ochadi va ushbu kompyuterning barmoq izini ko'rsatadi, shuning uchun to'g'ri kalitni o'chirishingiz mumkin, keyin 3-qadamdagidek sinxronlang. Agar GitHub hisobingizdagi oxirgi kalitni o'chirsangiz, sinxronlash sizni tashqarida qoldirishdan ko'ra rad etadi, shuning uchun uning `github:` qatorini `~/.ssh/authorized_keys` dan qo'lda olib tashlang.

Agar sinxronlangan hisobdagi har bir kalitda allaqachon mahalliy SSH cheklovlari bo'lsa, sinxronlash uning GitHub hisob ID sini `~/.ssh/authorized_keys` dagi `# omarchy-ssh-sync` izohida yozib qo'yadi. Cheklangan kalitlaringizni saqlab qolgan holda sinxronlashni to'xtatish uchun o'sha izohni olib tashlang.

GitHub u bilan bir yil davomida ishlatilmagan kalitlarni olib tashlaydi. Faqat boshqa kompyuterlaringizga kiradigan kompyuter shu tarzda tushib qoladi, keyingi sinxronlash esa uning kirishini olib tashlaydi.

## SSH agent

TPM bo'lgan kompyuterda Omarchy qutidan chiqqan holatda SSH agentni ishga tushiradi: ushbu kompyuter kalitini saqlaydigan TPM agent. `ssh-add` bilan qo'shgan boshqa kalitlaringiz uning orqasidagi OpenSSH ning o'z agentiga o'tadi, shuning uchun bitta agent ikkalasiga ham xizmat qiladi va siz kalit parol iborasini har bir kirishda bir marta terasiz.

Agar oldin eski gcr agentni sozlagan bo'lsangiz, Omarchy uni o'z holicha qoldirdi. Ko'chish uchun _Setup > Security > SSH > Switch SSH to TPM_ ni tanlang, keyin chiqing va qayta kiring. U ushbu kompyuter kalitini yaratadi, agar `~/.ssh/config` ssh ni gcr ga yuborsa, u o'sha qatorni TPM agentga yo'naltiradi va eski faylni `~/.ssh/config.bak` sifatida saqlaydi. gcr kalit halqangizdan ochadigan kalitni ochish uchun har bir kirishdan keyin `ssh-add path/to/private-key` ni ishga tushiring.

Agar SSH uchun 1Password dan foydalansangiz, uning `~/.ssh/config` dagi `IdentityAgent` qatori ssh ni ushbu kompyuter kalitidan o'tkazib yuboradi, `omarchy security ssh key` ham shuni aytadi. TPM kalitidan foydalanish uchun o'sha qatorni olib tashlang yoki ikkalasini ham saqlang: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` TPM agent 1Password kalitlariga ham qanday yetishi mumkinligini ko'rsatadi.

## Firewall

Firewall sukut bo'yicha yoqilgan va kiruvchi barcha trafikni bloklaydi, bir nechta istisnolar bilan:

| Kirishga ruxsat berilgan | Nima uchun |
| --- | --- |
| 53317-port | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (5353-port) | Printerlar va tarmog'ingizdagi boshqa qurilmalarga bir-birini topishga imkon beradi. U o'sha yerda kompyuteringiz nomini ham e'lon qiladi. |
| Ping, DHCP va UPnP discovery | UFW ning standart ruxsatlari, jumladan routeringizdan manzil olish |
| Docker konteynerlaridan DNS so'rovlari | Faqat Docker bridge manzilida (172.17.0.1), kompyuterning o'z resolverida, Docker konteynerlariga beradigan shaxsiy manzil diapazonlaridan qabul qilinadi |

Yana ikkita narsa ochiq bo'lishini kutishingiz mumkin bo'lsa-da, yopiq holatda:

- **SSH o'chirilgan** — uni _Setup > Security > SSH > Allow SSH Logins_ orqali yoqmaguningizcha, bu sizning SSH kalitingizga ruxsat beradi, parol bilan kirishlarni o'chiradi va shundan keyingina 22-portni ochadi (brute force ga qarshi tezlik cheklangan). Xuddi shu menyudagi _Stop SSH Logins_ uni yana o'chiradi.
- **Docker tasodifan dunyoga portlarni ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo'lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta'minotingiz qayerdan keladi

Sukut bo'yicha Omarchy faqat Arch ning o'z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM nikidagi) paketlarga va o'zining Omarchy Package Repository ga tayanadi. Siz AUR dan dasturiy ta'minot o'rnatishingiz mumkin, lekin asosiy o'rnatish buni qilmaydi. Faqat uchinchi tomon brauzerlari kabi bir nechta ixtiyoriy o'rnatishlar AUR dan oladi.

Omarchy tarqatish infratuzilmasi (ISO lar, Omarchy paketlari, Arch mirror) Cloudflare CDN da, uning DDoS himoyasi ortida joylashtirilgan, bu uni mavjud holda saqlaydi. Hammasi imzolangan, [imzolash kalitlari](#signing-keys) bo'limiga qarang.

## O'zingiz ishlatgan mashinani boshqasiga berish

Agar mashinangizni boshqa birovga topshirayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb tering, so'ralsa disk shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chirib tashlaydi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgartirishlaringizni tashlab yuboradi va mashina identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va hammasi. Qayta ishga tushadigan narsa birinchi yuklashdagi sozlash ustasi bo'lib, yangi egasi o'z nomi va parolini kiritishga tayyor, bu shifrlangan bo'lsa diskni ham ochadi.

Avval bilishingiz kerak bo'lgan uchta narsa:

- U o'rnatuvchi oladigan asosiy [snapshot](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO dan o'rnatilgan mashinalarda mavjud.
- Factory reset xavfsiz o'chirish emas. Shifrlanmagan diskda u fayllaringizni o'chiradi, shifrlangan diskda esa u yerda bo'lgan narsani qayta shifrlamasdan parolni o'zgartiradi. Agar ma'lumotlar nozik bo'lgan bo'lsa, mashinani qayta o'rnatish va topshirishdan oldin disk ishlab chiqaruvchisining xavfsiz o'chirish tartibidan foydalaning.
- Agar Secure Boot ni yoqqan bo'lsangiz, reset dan oldin [uni o'chiring](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga ko'chirilgan mashina asl bootloader iga qaytadi, shuning uchun uning keyingi egasi Secure Boot ni boshidan sozlaydi.

## Imzolash kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun yuklab olgan narsangiz Omarchy e'lon qilgan narsa ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o'z ichiga oladi va kelajakdagi har qanday kalit o'zgarishi mashinangizga shu orqali yetib keladi.

Har qanday ISO relizi uchun imzoni uning URL iga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China nashri ISO lari buning o'rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringizni bootloader (Omarchy ni ishga tushiradigan kichik dastur) va kernel ishga tushishidan oldin imzolanganini tekshirishga majbur qiladi, shuning uchun buzilgan hech narsa yuklanishda yuklana olmaydi. Sizga u kundalik foydalanish uchun kerak emas, lekin ba'zi o'yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite) ga.

U ko'pchilik Intel va AMD PC larda va TPM 2.0, ARM SMMU va imzolangan ARM64 kernel (`linux-omarchy-efi-signed`, masalan qo'llab-quvvatlanadigan Snapdragon noutbuklari) bo'lgan UEFI ARM64 mashinalarida ishlaydi. U Mac larda, Raspberry Pi da, Steam Deck da, HP ZBook Ultra G3a 16 da yoki TPM 2.0 yoki UEFI Secure Boot kalitlarini boshqarishi bo'lmagan ARM mashinalarida mavjud emas. ZBook ga Secure Boot bilan zid keladigan uyqu uchun aylanma yechim kerak.

Uni sozlashning eng oson yo'li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ bo'lib, u sozlash bo'yicha sizga yo'l ko'rsatadi va har bir qayta yuklashdan keyin qayta ochiladi. Agar o'sha menyu bandi u yerda bo'lmasa, Secure Boot ushbu o'rnatishda mavjud emas. Quyidagi qadamlar xuddi shu narsani qo'lda qilingani. MSI platalarida [Secure Boot ni yoqish](#turn-on-secure-boot) ning 4-qadamidagi firmware preset ini ham tekshiring.

Bir nechta qadamlar UEFI sozlamalaringizda, ilgari BIOS deb atalgan firmware sozlash ekranida sodir bo'ladi. `systemctl reboot --firmware-setup` to'g'ridan-to'g'ri unga qayta yuklaydi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoniq bo'lganda hibernation ishlamaydi.
- Ba'zi eski snapshot larni tiklab bo'lmaydi.

Keyin ularning har birini tekshiring:

- **BitLocker li Windows bormi?** UEFI sozlamalaringizda biror narsani o'zgartirishdan oldin [BitLocker ni to'xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va u so'rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi bo'lgan **TPM 2.0** ni (ko'pincha Intel PTT yoki AMD fTPM deb ataladi) va qurilmalar xotirada nimalarga yetishi mumkinligini to'sib qo'yadigan **IOMMU** ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz sizga bunga ruxsat berishi kerak. Ko'plab Razer Blades kabi ba'zi noutbuklar bunga ruxsat bermaydi va hali Secure Boot dan foydalana olmaydi.
- **Hali MBR diskli Limine damisiz?** Omarchy Secure Boot uchun systemd-boot ga o'tishidan oldin, EFI tizim bo'limingiz joylashgan disk GPT dan foydalanishi kerak. Agar u MBR (`dos`) ni topsa, o'tish o'zgartirishlar qilishdan oldin to'xtaydi.
- **Qaysi bootloader?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlar o'rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Boot ga kerak bo'lgan bootloader bo'lgan systemd-boot ga ko'chiradi. Bu ikki marta qayta yuklashni oladi va uni bekor qilib bo'lmaydi. Ko'chirish eski snapshot laringizni o'chiradi, Windows esa yuklash menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z yuklash menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyormi yoki yo'qligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating ([Muammolarni bartaraf etish](#troubleshooting) bo'limiga qarang) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Boot ni sozlagan va uning kalitlarini saqlab qolgan bo'lsangiz yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o'ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to'xtang va o'sha kalitlarni boshqaradigan odam bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko'rsatilganidek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchy ga qaytib, Secure Boot kalitlarini yozing:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da `systemctl reboot --firmware-setup` bilan to'g'ridan-to'g'ri UEFI sozlamalariga qayta yuklang va Omarchy ni yuklashdan oldin **Secure Boot** ni **Enabled** ga qo'ying. **Clear All Secure Boot Keys** dan keyin darhol birinchi yuklashda HP firmware yangi yozilgan kalitlarni bir marta o'chirib tashlashi mumkin (hatto UEFI ga to'g'ridan-to'g'ri kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko'rsatsa, saqlamasdan chiqing, yana bir marta yozing, keyin UEFI da **Secure Boot** ni yoqing. Boshqa modellarda oddiy tarzda qayta yuklang.

4. Ko'pchilik kompyuterlar bundan keyin Secure Boot ni o'zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga qo'ying.

   MSI platalarida, agar UEFI sozlamalaringizda **Secure Boot Preset** varianti bo'lsa, Secure Boot avtomatik yoqilgan bo'lsa ham, u **Maximum Security** ga qo'yilganiga ishonch hosil qiling. Agar BitLocker ni to'xtatib turgan bo'lsangiz, buni uni davom ettirishdan oldin qiling. **Hardware/OS Compatibility** preset i imzo tekshiruvlaridan o'ta olmaydigan yuklash komponentlariga ruxsat berishi mumkin.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**Barcha** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys** yoki **Reset BIOS Defaults** ni tanlamang. Menyu nomlari modellar orasida farq qiladi, shuning uchun uni topa olmasangiz kompyuteringiz qo'llanmasini tekshiring.

| Brend | Qayerdan topiladi |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoniq qoldiring. InsydeH2O _Security_ menyusi bo'lgan modellarda (masalan XPS 13 DX13260), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga qo'ying, keyin _Expert Key Management_ ostida **Custom Mode** ni yoqing va **Delete all Keys** ni **YES** ga qo'ying; qayta yuklashda ko'rsatilgan har qanday tasdiqlash kodini qabul qiling. [Muammolarni bartaraf etish](#troubleshooting) bo'limiga qarang. Agar bundan keyin ish stolida graphics card bilan ishga tushishda ekran qora bo'lib qolsa, monitorni buning o'rniga motherboard ga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga qo'ying, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga qo'ying, **Provision Factory Default Keys** ni o'chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga qo'ying, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga qo'ying, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBook da _Boot Options_): **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoniq qoldiring. |

### Windows va BitLocker

BitLocker — Windows ning disk shifrlashi va yuklash sozlamasi o'zgarganda u recovery kalitini talab qilishi mumkin. Shuning uchun agar siz BitLocker li Windows dan ham foydalansangiz, Secure Boot ni sozlayotganingizda uni to'xtatib turing. (Bu yerda to'xtatib turish yetarli. Omarchy ni Windows yoniga o'rnatish boshqacha: buning uchun BitLocker [butunlay o'chirilgan](04-dual-boot-install.md#bitlocker) bo'lishi kerak.)

Birinchidan, 48 xonali recovery kalitingizni ushbu kompyuterdan boshqa joyda saqlang. Keyin, har qanday UEFI sozlamalarini o'zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo'lganingizda, Windows ni kompyuteringizning o'z yuklash menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o'chirish

1. Agar BitLocker li Windows dan foydalansangiz, avval [uni to'xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot** ni **Disabled** ga qo'ying.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Yechim |
|---|---|
| Tekshiruv DKMS modullarini eslatadi | DKMS modullari kompyuteringiz o'zi qurgan driver lardir va Secure Boot ularni yuklay olmaydi. U nomlagan `-dkms` paketini va uning `/var/lib/dkms` dagi qolgan papkasini olib tashlang yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan driver larga `linux-omarchy` sizning yagona kernel ingiz bo'lishi va yangilanishlardan ushlab qolinmasligi kerak. |
| TPM 2.0 yo'q | UEFI sozlamalaringizda **TPM 2.0** ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Yozish paytida `immutable` kalit xatosi | Firmware ingiz faqat bitta kalitni tozalagan bo'lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo'lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| Sozlash sizdan kalitlarni tozalashni so'rashda davom etadi yoki UEFI faqat **Audit Mode** ni taklif qiladi | Ta'sirlangan Dell firmware ida barcha Secure Boot kalitlarini tozalang va UEFI da **Audit Mode** ni tanlang. XPS 13 DX13260 InsydeH2O firmware ida (_Security_ yorlig'i), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga qo'ying, keyin _Expert Key Management_ ostida **Custom Mode** ni **Enabled** ga va **Delete all Keys** ni **YES** ga qo'ying va qayta yuklashda ko'rsatilgan tasdiqlash kodini qabul qiling. Firmware Audit Mode da bo'lganda Secure Boot majburlashi o'chiq qoladi. Omarchy ni yuklang va _Setup > Security > Secure Boot_ ni oching. Agar taklif qilinsa **Re-enroll Secure Boot keys** ni tanlang, keyin **Enable Secure Boot now?** ni tasdiqlang va ustaning qayta yuklash ko'rsatmalariga amal qiling. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida **OS Type** ni ham **Windows UEFI Mode** ga qo'ying. |
| `extra signature` xatosi | `sbctl sign` kabi boshqa vosita Omarchy yuklash fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o'tilgan har bir yo'l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernel ni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u loader ni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Factory reset yoki snapshot tiklash ishga tushishdan bosh tortadi | Avval [Secure Boot ni o'chiring](#turn-off-secure-boot). |
