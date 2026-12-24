# Xavfsizlik

Omarchy xavfsizlikka juda jiddiy yondashadi. Bu siz _haqiqiy ish_ni _haqiqiy dunyo_da bajarish uchun ishlatishingiz mumkin bo'lgan operatsion tizim bo'lishi uchun mo'ljallangan, bu yerda noutbukni yo'qotish xavfsizlik favqulodda holatiga olib kela olmaydi. Qutidan chiqqan holda, siz hech narsa o'rnatishingiz shart bo'lmasdan:

- **Joriy Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U Linux disk shifrlash standarti bo'lgan LUKS dan foydalanadi. Agar kompyuteringiz yo'qolsa yoki o'g'irlansa, disk parolingiz fayllaringizni himoya qiladi. Eski o'rnatishlar shifrlashsiz o'rnatilgan bo'lishi mumkin.
- **Firewall yoqilgan.** Barcha kiruvchi trafik bloklanadi, uy tarmog'iga kerak bo'lgan ozgina narsadan tashqari. Qarang [firewall](#the-firewall).
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Arch, Omarchy asoslangan distributiv, rolling distributivdir, shuning uchun har qanday zaiflik uchun tuzatish paketlangan zahoti mavjud bo'ladi. `omarchy update` ni ishga tushiring va u sizda bo'ladi.
- **Dasturiy ta'minotingiz qisqa manbalar ro'yxatidan keladi.** Qarang [dasturiy ta'minotingiz qayerdan keladi](#where-your-software-comes-from).

Ushbu bobning qolgan qismida siz o'zgartirishingiz mumkin bo'lgan narsalar keltirilgan: parollaringiz, mashina ularni qachon so'rashi, mashinani qanday topshirish va Secure Boot. Barmoq izi va FIDO2 bilan kirish uchun qarang [apparat autentifikatsiyasi](38-hardware-authentication.md).

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda ikkita parol bor: biri yuklanishda diskni ochadi, ikkinchisi kirish va `sudo` uchun. O'rnatish ularni bir xil qiladi, va Omarchy menyusidagi (`Super + Space`) _Update > Password_ ikkalasini birga o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi. U joriy disk parolini, keyin yangisini so'raydi, disk parolini o'zgartiradi, keyin kirish parolingizni mos keladigan qilib o'rnatadi.

- Disk shifrlashi bo'lmagan mashinada u faqat kirish parolingizni o'zgartiradi.
- Agar o'zgarish uzilib qolsa, _Update > Password_ ni yana ishga tushiring. U hozir diskni ochadigan parolni so'raydi, o'zgarishni tugatadi va kirish parolingizni unga o'rnatadi.
- Boshqa shifrlangan diskning parolini o'zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba'zan siz `sudo` so'rashni to'xtatishini xohlaysiz, ko'pincha AI agent siz uchun uzoq muddatli tizim ishini bajarayotganda. _Setup > Security > Passwordless Sudo_ buni yoqadi, va u qayta yuklanishlarda ham siz o'chirmaguningizcha yoqilgan holda qoladi. Qizil ogohlantirish belgisi butun vaqt davomida yuqori paneldagi boshqa ko'rsatkichlar yonida turadi. Parolsiz sudo ni o'chirish uchun unga bosing, yoki buyruqni yana ishga tushiring. Terminaldan bu `omarchy security passwordless sudo` dir.

Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz sudo o'chirilganligini anglatmaydi.

Bunga ochiq ko'z bilan qarang: u yoqilgan paytda, foydalanuvchingiz sifatida ishlayotgan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Aynan shu maqsad, va aynan shu xavf ham.

## Disk qulfi

TPM 2.0 xavfsizlik chipiga ega kompyuterda _Setup > Security > Disk Lock_ shifrlangan diskingizni ushbu kompyuterga bog'laydi. Siz hali ham ishga tushishda o'sha disk parolini kiritasiz, lekin u faqat chip bilan birga ishlaydi, shuning uchun kimdir diskni chiqarib olsa yoki nusxalasa, uni faqat parol bilan ocha olmaydi. Yangi o'rnatish odatda kompyuter uni qo'llab-quvvatlasa uni o'zi yoqadi, lekin siz o'zingiz tayyorlagan shifrlangan diskda uni o'chiq qoldiradi.

Uni yoqish sizga tiklash kalitini beradi, diskda allaqachon bittasi bo'lmasa. Uni parol menejeringizda saqlang: agar chip hech qachon reset qilinsa yoki almashtirilsa, u diskni ochadi. Uni o'chirish uchun Disk Lock ni yana tanlang, buni diskni boshqa kompyuterga ko'chirishdan yoki anakartni almashtirishdan oldin qilishingiz kerak. Terminalda `omarchy security tpm` xuddi shu ishni qiladi.

## Parolsiz kirish

Ba'zi mashinalar disk parolini kiritadigan hech kim yo'q holda ishga tushishi kerak: uzoqdagi mashina, uy serveri yoki siz agentga topshirgan mashina. _Setup > Security > Passwordless Login_ diskni ochadigan kalitni boot image ichiga qo'yadi, shuning uchun mashina to'g'ridan-to'g'ri desktop ingizga yuklanadi. Uyqudan uyg'onish ham parolingizni so'rashni to'xtatadi. U yuqori paneldagi qizil ogohlantirish belgisi bilan siz o'sha belgiga bosmaguningizcha yoki uni o'chirish uchun yana ishga tushirmaguningizcha yoqilgan holda qoladi, bu kalitni diskdan olib tashlaydi.

U yoqilgan paytda shifrlash endi mashinani uni olib ketgan kishidan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing. (Bunday mashinalarni qo'lsiz o'rnatish uchun qarang [nazorat talab qilmaydigan o'rnatishlar](06-unattended-installs.md).)

## SSH kalitlari

TPM ga, 2016-yildan beri ko'pchilik noutbuklarga o'rnatilgan xavfsizlik chipiga ega har bir kompyuter o'sha chipga bog'langan o'zining SSH kalitiga ega bo'lishi mumkin. Hech qanday maxfiy narsa hech qachon kompyuterlaringiz orasida nusxalanmaydi, va noutbukni yo'qotish bitta kalitni olib tashlashni anglatadi. Ushbu kompyuterning ochiq kalitini ko'rish uchun `omarchy security ssh key` ni ishga tushiring. Birinchi marta u bittasini yaratadi.

Kalit passphrase yoki so'rovsiz ishlaydi, va uning fayli boshqa har qanday mashinada foydasizdir, shuning uchun uni nusxalab boshqa joyda ishlatib bo'lmaydi. Siz sifatida ushbu kompyuterda ishlayotgan dastur u ishlayotgan paytda hali ham undan foydalanishi mumkin. TPM kalitlari Ed25519 emas, ECDSA dir, GitHub va OpenSSH ikkalasi ham buni qabul qiladi.

TPM siz kompyuter, masalan Apple Silicon Mac, Omarchy dan kalit olmaydi. O'zingiznikini olib keling, passphrase bilan.

Kalitni kompyuterlaringiz orasida ishlatish uchun SSH menyusida Publish va Revoke ni ko'rsatish uchun `gh auth login` bilan kiring.

1. Har bir kompyuterda _Setup > Security > SSH > Publish Key to GitHub_ ni tanlang, yoki `omarchy security ssh publish` ni ishga tushiring. Agar hali bittasi bo'lmasa, u kalitni yaratadi, uni nusxalaydi va uni qo'shish uchun GitHub sahifasini ochadi. Uni kompyuter nomi bilan sarlavhalang, shuning uchun ularni bir-biridan ajrata olasiz. Aynan shu sizga SSH orqali `git push` qilish imkonini ham beradi.
2. Kirmoqchi bo'lgan kompyuterda _Setup > Security > SSH > Allow Logins_ ni tanlang va kalitlaringizni GitHub dan olishni tanlang.
3. Kompyuter qo'shsangiz yoki uni iste'foga chiqarsangiz, kiradigan kompyuterlarda _Setup > Security > SSH > Sync Keys from GitHub_ ni tanlang (yoki `omarchy security ssh sync` ni ishga tushiring). U o'shandan beri nashr etilgan kalitlarni qo'shadi va GitHub dan o'chirgan kalitlaringizni olib tashlaydi. Qo'lda qo'shgan kalitlaringizga tegilmaydi. Har bir hisob uning GitHub account ID siga mahkamlangan, shuning uchun boshqa birov hech qachon foydalanuvchi nomingizni egallab olsa, sync ularning kalitlarini kiritishdan ko'ra rad etadi. O'z hisobingiz nomini o'zgartirgandan so'ng, yangi nomni sinxronlang.

Kompyuterni iste'foga chiqarish, yoki yo'qotganingizni uzish uchun _Setup > Security > SSH > Revoke Key on GitHub_ ni tanlang (yoki `omarchy security ssh revoke` ni ishga tushiring). U GitHub dagi kalitlaringiz sahifasini ochadi va ushbu kompyuterning fingerprint ini ko'rsatadi, shuning uchun to'g'ri kalitni o'chirishingiz mumkin, keyin 3-qadamdagidek sinxronlang. Agar GitHub hisobingizdagi oxirgi kalitni o'chirib tashlasangiz, sync sizni tashqarida qoldirishdan ko'ra rad etadi, shuning uchun uning `github:` qatorini `~/.ssh/authorized_keys` dan qo'lda olib tashlang.

Agar sinxronlangan hisobdagi har bir kalitda allaqachon mahalliy SSH cheklovlari bo'lsa, sync uning GitHub account ID sini `~/.ssh/authorized_keys` dagi `# omarchy-ssh-sync` izohida qayd etadi. Cheklangan kalitlaringizni saqlab qolgan holda sinxronlashni to'xtatish uchun o'sha izohni olib tashlang.

GitHub bir yil davomida u bilan ishlatilmagan kalitlarni olib tashlaydi. Faqat boshqa kompyuterlaringizga kiradigan kompyuter shu tarzda tushib qoladi, va keyingi sync uning kirishini olib tashlaydi.

## SSH agent

TPM li kompyuterda Omarchy SSH agent ni qutidan chiqqan holda ishlatadi: TPM agent, u ushbu kompyuterning kalitini saqlaydi. `ssh-add` bilan qo'shgan boshqa kalitlaringiz uning ortidagi OpenSSH ning o'z agentiga o'tadi, shuning uchun bitta agent ikkalasiga ham xizmat qiladi, va siz kalitning passphrase ini har bir kirishda bir marta kiritasiz.

Agar oldin eski gcr agent ni o'rnatgan bo'lsangiz, Omarchy unga tegmadi. O'tish uchun _Setup > Security > SSH > Switch to TPM_ ni tanlang, keyin chiqing va qayta kiring. U ushbu kompyuterning kalitini yaratadi, va agar `~/.ssh/config` ssh ni gcr ga yuborsa, u o'sha qatorni TPM agent ga yo'naltiradi va eski faylni `~/.ssh/config.bak` sifatida saqlaydi. gcr keyring ingizdan ochadigan kalitni ochish uchun har bir kirishdan keyin `ssh-add path/to/private-key` ni ishga tushiring.

Agar SSH uchun 1Password dan foydalansangiz, uning `~/.ssh/config` dagi `IdentityAgent` qatori ssh ni ushbu kompyuterning kalitidan o'tkazib yuboradi, va `omarchy security ssh key` shuni aytadi. TPM kalitini ishlatish uchun o'sha qatorni olib tashlang, yoki ikkalasini ham saqlang: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` TPM agent ga 1Password kalitlariga ham yetishiga qanday ruxsat berishni ko'rsatadi.

## Firewall

Firewall sukut bo'yicha yoqilgan va barcha kiruvchi trafikni bloklaydi, bir nechta istisnolar bilan:

| Ruxsat berilgan kiruvchi | Nima uchun |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (port 5353) | Printerlar va tarmog'ingizdagi boshqa qurilmalarga bir-birini topishga imkon beradi. U shuningdek kompyuteringiz nomini o'sha yerda e'lon qiladi. |
| Ping, DHCP, and UPnP discovery | UFW ning standart ruxsatlari, jumladan routeringizdan manzil olish |
| DNS queries from Docker containers | Faqat Docker bridge manzilida (172.17.0.1), kompyuterning o'z resolver ida, Docker konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi |

Yana ikkita narsa yopilgan, siz ochiq bo'lishini kutishingiz mumkin bo'lgan:

- **SSH o'chirilgan**, siz uni _Setup > Security > SSH > Allow Logins_ orqali yoqmaguningizcha, u SSH kalitingizni tasdiqlaydi, parol bilan kirishlarni o'chiradi va faqat shundan keyin 22-portni ochadi (brute force ga qarshi tezlik cheklangan). Xuddi shu menyudagi _Stop Logins_ uni yana o'chiradi.
- **Docker tasodifan portlarni dunyoga ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo'lib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta'minotingiz qayerdan keladi

Sukut bo'yicha Omarchy faqat Arch ning o'z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM nikidagi) paketlarga va o'zining Omarchy Package Repository siga tayanadi. Siz AUR dan dasturiy ta'minot o'rnatishingiz mumkin, lekin asosiy o'rnatish buni qilmaydi. Faqat bir nechta ixtiyoriy o'rnatishlar, masalan uchinchi tomon brauzerlari, AUR dan oladi.

Omarchy ning tarqatish infratuzilmasi (ISO lar, Omarchy paketlari, Arch mirror) Cloudflare ning CDN ida, uning DDoS himoyasi ortida joylashgan, bu uni mavjud holda saqlaydi. Hammasi imzolangan, qarang [imzolash kalitlari](#signing-keys).

## Allaqachon ishlatgan mashinani topshirish

Agar mashinangizni boshqa birovga topshirayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa disk shifrlash parolingizni kiriting va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chirib tashlaydi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgarishlaringizni tashlab yuboradi, va mashinaning identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari va hammasi. Qayta ishga tushadigan narsa birinchi yuklanishdagi setup wizard bo'lib, yangi egasi o'z ismini va parolini kiritishga tayyor, u shuningdek disk shifrlangan bo'lsa uni ochadi.

Avval bilishingiz kerak bo'lgan uchta narsa:

- U o'rnatuvchi oladigan asosiy [snapshot](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO dan o'rnatilgan mashinalarda mavjud.
- Factory Reset xavfsiz o'chirish emas. Shifrlanmagan diskda u fayllaringizni o'chiradi, shifrlanganida esa u yerda bo'lgan narsani qayta shifrlamasdan parolni o'zgartiradi. Agar ma'lumotlar maxfiy bo'lgan bo'lsa, qayta o'rnatish va mashinani topshirishdan oldin disk ishlab chiqaruvchisining xavfsiz o'chirish tartibidan foydalaning.
- Agar Secure Boot ni yoqqan bo'lsangiz, reset dan oldin [uni o'chiring](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga ko'chirilgan mashina asl bootloader iga qaytadi, shuning uchun keyingi egasi Secure Boot ni boshidan o'rnatadi.

## Imzolash kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun yuklab olgan narsangiz Omarchy nashr etgan narsa ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` dir ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o'z ichiga oladi, va kelajakdagi har qanday kalit o'zgarishi mashinangizga shu tarzda yetib keladi.

Har qanday ISO relizi uchun imzoni uning URL iga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China nashrining ISO lari o'rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringizni bootloader (Omarchy ni ishga tushiradigan kichik dastur) va kernel ni ularni ishga tushirishdan oldin imzolanganligini tekshirishga majbur qiladi, shuning uchun buzilgan hech narsa yuklanishda yuklana olmaydi. Sizga kundalik foydalanish uchun kerak emas, lekin ba'zi o'yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U ko'pchilik Intel va AMD PC larida, va TPM 2.0, ARM SMMU va imzolangan ARM64 kernel (`linux-omarchy-efi-signed`, masalan qo'llab-quvvatlanadigan Snapdragon noutbuklari) ga ega UEFI ARM64 mashinalarida ishlaydi. U Mac lar, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, yoki TPM 2.0 yoki UEFI Secure Boot kalit boshqaruvi bo'lmagan ARM mashinalarida mavjud emas. ZBook ga Secure Boot bilan zid keladigan uyqu workaround i kerak.

Uni o'rnatishning eng oson yo'li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ bo'lib, u sizni o'rnatish bo'yicha yo'naltiradi va har bir qayta yuklanishdan keyin qayta ochiladi. Agar o'sha menyu elementi yo'q bo'lsa, Secure Boot ushbu o'rnatishda mavjud emas. Quyidagi qadamlar qo'lda qilingan xuddi shu narsadir. MSI platalarida, shuningdek [Secure Boot ni yoqish](#turn-on-secure-boot) ning 4-qadamidagi firmware preset ini tekshiring.

Bir nechta qadam UEFI sozlamalaringizda, ilgari BIOS deb atalgan firmware setup ekranida sodir bo'ladi. `systemctl reboot --firmware-setup` to'g'ridan-to'g'ri unga qayta yuklaydi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan paytda Hibernation ishlamaydi.
- Ba'zi eski snapshot larni tiklab bo'lmaydi.

Keyin bularning har birini tekshiring:

- **BitLocker li Windows?** UEFI sozlamalaringizda biror narsani o'zgartirishdan oldin [BitLocker ni to'xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va u so'rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda **TPM 2.0** ni, kompyuteringizdagi xavfsizlik chipini (ko'pincha Intel PTT yoki AMD fTPM deb ataladi) va **IOMMU** ni yoqing, u qurilmalar xotirada nimalarga yetishi mumkinligini to'sib qo'yadi (Intel VT-d yoki AMD-Vi).
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz bunga ruxsat berishi kerak. Ba'zi noutbuklar, masalan ko'plab Razer Blade lar, ruxsat bermaydi va hali Secure Boot dan foydalana olmaydi.
- **Hali MBR diskli Limine damisiz?** Omarchy Secure Boot uchun systemd-boot ga o'tishidan oldin, EFI system partition ingizni saqlaydigan disk GPT dan foydalanishi kerak. Agar u MBR (`dos`) ni topsa, o'tish o'zgarishlar qilishdan oldin to'xtaydi.
- **Qaysi bootloader?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlar o'rniga menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni systemd-boot ga, Secure Boot ga kerak bo'lgan bootloader ga ko'chiradi. Bu ikkita qayta yuklanishni talab qiladi va uni bekor qilib bo'lmaydi. Ko'chirish eski snapshot laringizni o'chiradi, va Windows boot menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z boot menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyorligini tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chiqarmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating (qarang [Muammolarni bartaraf etish](#troubleshooting)) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Boot ni o'rnatgan va uning kalitlarini saqlagan bo'lsangiz, yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o'ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to'xtang va o'sha kalitlarni boshqaradigan kishi bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko'rsatilganidek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchy ga qaytib, Secure Boot kalitlarini ro'yxatga oling:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da `systemctl reboot --firmware-setup` bilan to'g'ridan-to'g'ri UEFI sozlamalariga qayta yuklang va Omarchy ni yuklashdan oldin **Secure Boot** ni **Enabled** ga o'rnating. **Clear All Secure Boot Keys** dan darhol keyingi birinchi yuklanishda HP firmware yangi ro'yxatga olingan kalitlarni bir marta o'chirib yuborishi mumkin (hatto UEFI ga to'g'ridan-to'g'ri kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko'rsatsa, saqlamasdan chiqing, bir marta yana ro'yxatga oling, keyin UEFI da **Secure Boot** ni yoqing. Boshqa modellarda odatdagidek qayta yuklang.

4. Ko'pchilik kompyuterlar bundan keyin Secure Boot ni o'zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida, shuningdek **OS Type** ni **Windows UEFI Mode** ga o'rnating.

   MSI platalarida, agar UEFI sozlamalaringizda **Secure Boot Preset** opsiyasi bo'lsa, Secure Boot avtomatik yoqilgan bo'lsa ham, u **Maximum Security** ga o'rnatilganiga ishonch hosil qiling. Agar BitLocker ni to'xtatib turgan bo'lsangiz, buni uni davom ettirishdan oldin qiling. **Hardware/OS Compatibility** preset i imzo tekshiruvlaridan o'ta olmaydigan boot komponentlariga ruxsat berishi mumkin.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**Barcha** kalitlarni tozalaydigan opsiyani tanlang. **Restore Factory Keys**, **Reset All Keys**, yoki **Reset BIOS Defaults** ni tanlamang. Menyu nomlari modellar orasida farq qiladi, shuning uchun topa olmasangiz kompyuteringiz qo'llanmasini tekshiring.

| Brend | Uni qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. InsydeH2O _Security_ menyusiga ega modellarda (masalan XPS 13 DX13260), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga o'rnating, keyin _Expert Key Management_ ostida **Custom Mode** ni yoqing va **Delete all Keys** ni **YES** ga o'rnating; qayta yuklanishda ko'rsatilgan har qanday tasdiqlash kodini qabul qiling. Qarang [Muammolarni bartaraf etish](#troubleshooting). Agar keyin grafik kartali desktop da ishga tushishda ekran qora bo'lib qolsa, o'rniga monitorni anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, **Provision Factory Default Keys** ni o'chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBook da _Boot Options_): **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoqilgan holda qoldiring. |

### Windows va BitLocker

BitLocker Windows ning disk shifrlashidir, va boot sozlamasi o'zgarganda u tiklash kalitini talab qilishi mumkin. Shuning uchun agar siz BitLocker li Windows dan ham foydalansangiz, Secure Boot ni o'rnatayotganingizda uni to'xtatib turing. (Bu yerda to'xtatib turish yetarli. Omarchy ni Windows yoniga o'rnatish boshqacha: buning uchun BitLocker [butunlay o'chirilishi](04-dual-boot-install.md#bitlocker) kerak.)

Avval 48 xonali tiklash kalitingizni ushbu kompyuterdan boshqa joyda saqlang. Keyin, har qanday UEFI sozlamalarini o'zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo'lganingizda, Windows ni kompyuteringizning o'z boot menyusidan ishga tushiring va buni administrator terminalida ishga tushiring.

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

| Muammo | Tuzatish |
|---|---|
| Tekshiruv DKMS modullarini tilga oladi | DKMS modullari kompyuteringiz o'zi qurgan drayverlardir, va Secure Boot ularni yuklay olmaydi. U nomlagan `-dkms` paketini va uning `/var/lib/dkms` dagi qolgan papkasini olib tashlang, yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlar `linux-omarchy` sizning yagona kernel ingiz bo'lishini va yangilanishlardan ushlab qolinmasligini talab qiladi. |
| TPM 2.0 yo'q | UEFI sozlamalaringizda **TPM 2.0** ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Ro'yxatga olish paytida `immutable` kalit xatosi | Firmware ingiz faqat bitta kalitni tozalagan bo'lishi mumkin. Agar yangi kalitlar bilan o'rnatayotgan bo'lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan opsiyadan foydalaning. |
| Setup sizdan kalitlarni tozalashni so'rashda davom etadi, yoki UEFI faqat **Audit Mode** ni taklif qiladi | Ta'sirlangan Dell firmware ida barcha Secure Boot kalitlarini tozalang va UEFI da **Audit Mode** ni tanlang. XPS 13 DX13260 InsydeH2O firmware ida (_Security_ yorlig'i), **Secure Boot** ni **Enabled** ga, **Select Secure Mode** ni **Audit Mode** ga o'rnating, keyin _Expert Key Management_ ostida **Custom Mode** ni **Enabled** ga va **Delete all Keys** ni **YES** ga o'rnating, va qayta yuklanishda ko'rsatilgan tasdiqlash kodini qabul qiling. Firmware Audit Mode da bo'lgan paytda Secure Boot ni majburlash o'chiq qoladi. Omarchy ni yuklang va _Setup > Security > Secure Boot_ ni oching. Agar taklif qilinsa **Re-enroll Secure Boot keys** ni tanlang, keyin **Enable Secure Boot now?** ni tasdiqlang va wizard ning qayta yuklash ko'rsatmalariga amal qiling. |
| Qayta yuklangandan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida, shuningdek **OS Type** ni **Windows UEFI Mode** ga o'rnating. |
| `extra signature` xatosi | Boshqa vosita, masalan `sbctl sign`, Omarchy ning boot fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o'tilgan har bir yo'l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato kernel ni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u loader ni nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Factory Reset yoki snapshot ni tiklash ishlashdan bosh tortadi | Avval [Secure Boot ni o'chiring](#turn-off-secure-boot). |
