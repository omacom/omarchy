# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu _Real Work_ ni _Real World_ da bajarish uchun ishlatishingiz mumkin bo'lgan operatsion tizim bo'lishi uchun mo'ljallangan, bunda noutbukni yo'qotish xavfsizlik favqulodda holatiga olib kelmasligi kerak. Qutidan chiqqan holda, siz hech narsa sozlashingiz shart emas:

- **Joriy Omarchy ISO tizimingiz va fayllaringizni shifrlaydi.** U standart Linux disk shifrlashi bo'lgan LUKS dan foydalanadi. Disk parolingiz kompyuteringiz yo'qolsa yoki o'g'irlansa fayllaringizni himoya qiladi. Eski o'rnatmalar shifrlashsiz sozlangan bo'lishi mumkin.
- **Xavfsizlik devori yoqilgan.** Uy tarmog'i uchun zarur bo'lgan ozgina narsadan tashqari barcha kiruvchi trafik bloklanadi. Qarang [xavfsizlik devori](#the-firewall).
- **Xavfsizlik tuzatishlari tezda yetib keladi.** Omarchy asoslangan Arch distributivi rolling distributivdir, shuning uchun har qanday zaiflik uchun tuzatish paketlangan zahoti mavjud bo'ladi. `omarchy update` ni ishga tushiring va u sizda bo'ladi.
- **Dasturiy ta'minotingiz qisqa manbalar ro'yxatidan keladi.** Qarang [dasturiy ta'minotingiz qayerdan kelishi](#where-your-software-comes-from).

Bu bobning qolgan qismi siz o'zgartirishingiz mumkin bo'lgan narsalar haqida: parollaringiz, mashina ularni qachon so'rashi, mashinani qanday topshirish va Secure Boot. Barmoq izi va FIDO2 orqali kirish uchun qarang [apparat autentifikatsiyasi](38-hardware-authentication.md).

## Parollaringizni o'zgartirish

Shifrlangan o'rnatmada ikkita parol bor: biri yuklanishda drayvni ochadi, ikkinchisi kirish va `sudo` uchun. O'rnatish ularni bir xil qiladi, va Omarchy menyusidagi (`Super + Space`) _Update > Password_ ikkalasini ham birgalikda o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi. U joriy drayv parolini, keyin yangisini so'raydi, drayvnikini o'zgartiradi, va keyin kirish parolingizni unga mos qilib o'rnatadi.

- Drayv shifrlashi bo'lmagan mashinada u faqat kirish parolingizni o'zgartiradi.
- Agar o'zgarish uzilib qolsa, _Update > Password_ ni yana ishga tushiring. U hozir drayvni ochadigan parolni so'raydi, o'zgarishni tugatadi, va kirish parolingizni unga o'rnatadi.
- Boshqa shifrlangan drayvning parolini o'zgartirish uchun terminalda `omarchy drive password` ni ishga tushiring.

## Parolsiz sudo

Ba'zan siz `sudo` so'rashni to'xtatishini xohlaysiz, ko'pincha AI agent siz uchun uzoq muddatli tizim ishini qilayotganda. _Setup > Security > Passwordless Sudo_ qancha vaqtga ruxsat berishni so'raydi: **15 minutes**, **1 Hour**, **1 Day**, yoki **Permanently**. Ruxsat faol bo'lganda yuqori paneldagi boshqa indikatorlar yonida qizil ogohlantirish belgisi paydo bo'ladi. Uni bosing yoki ruxsatni o'chirish uchun buyruqni yana ishga tushiring. Shuningdek `omarchy security passwordless sudo 30` bilan o'zingizning daqiqalar soningizni (1 dan 1440 gacha) berishingiz, yoki `omarchy security passwordless sudo permanent` dan foydalanishingiz mumkin.

Vaqtli ruxsat avtomatik ravishda tugaydi, shu jumladan muddatdan o'tib ketgan to'xtatib turishdan davom etgandan keyin darhol. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy ruxsat qayta yuklanishlardan keyin ham saqlanadi va siz o'chirmaguningizcha yoqilgan qoladi.

Omarchy yangilanishi vaqtli ruxsatni erta tugatishi mumkin. Va agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, qayta urinishdan oldin uni hal qiling: xato parolsiz ruxsat o'chirilganini anglatmaydi.

Bu borada ko'zingiz ochiq bo'lsin: u yoqilgan paytda, foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Aynan shu uning maqsadi, aynan shu uning xavfi ham.

## Parolsiz kirish

Ba'zi mashinalar disk parolini yozadigan hech kim bo'lmagan holda ishga tushishi kerak: masofaviy mashina, uy serveri, yoki siz agentga topshirgan mashina. _Setup > Security > Passwordless Login_ diskni ochadigan kalitni yuklanish tasviriga joylashtiradi, shunda mashina **Next boot**, **Next 3 boots**, yoki **Always** uchun to'g'ridan-to'g'ri ish stolingizga yuklanadi. Uyqudan uyg'onish ham parolingizni so'rashni to'xtatadi. Uni o'chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqilgan paytda, shifrlash mashinani uni olib ketgan odamdan endi himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing. (Bunday mashinalarni qo'lsiz o'rnatish uchun qarang [nazorat talab qilmaydigan o'rnatishlar](06-unattended-installs.md).)

## SSH kalitlari

TPM, 2016-yildan beri aksariyat noutbuklarga o'rnatilgan xavfsizlik chipi, bor har bir kompyuter o'sha chipga bog'langan o'z SSH kalitiga ega bo'lishi mumkin. Hech qanday maxfiy narsa kompyuterlaringiz orasida hech qachon nusxalanmaydi, va noutbukni yo'qotish bitta kalitni olib tashlashni anglatadi. Bu kompyuterning ochiq kalitini ko'rish uchun `omarchy security ssh key` ni ishga tushiring. Birinchi marta u bittasini yaratadi.

Kalit parol iborasisiz yoki so'rovsiz ishlaydi, va uning fayli boshqa har qanday mashinada foydasiz, shuning uchun uni nusxalab boshqa joyda ishlatib bo'lmaydi. Bu kompyuterda siz sifatida ishlaydigan dastur u ishlayotgan paytda undan hali ham foydalanishi mumkin. TPM kalitlari Ed25519 emas, ECDSA dir, GitHub va OpenSSH ikkalasi ham buni qabul qiladi.

TPM bo'lmagan kompyuter, masalan Apple Silicon Mac, Omarchy dan kalit olmaydi. Parol iborasi bilan o'zingiznikini olib keling.

Kalitni kompyuterlaringiz orasida ishlatish uchun, SSH menyusida Publish va Revoke ni ko'rsatish uchun `gh auth login` bilan kiring.

1. Har bir kompyuterda _Setup > Security > SSH > Publish SSH Key to GitHub_ ni tanlang, yoki `omarchy security ssh publish` ni ishga tushiring. Agar hali yo'q bo'lsa kalitni yaratadi, nusxalaydi, va uni qo'shish uchun GitHub sahifasini ochadi. Ularni bir-biridan ajrata olishingiz uchun unga kompyuter nomini sarlavha qilib yozing. Bu shuningdek SSH orqali `git push` qilish imkonini beradi.
2. Kirmoqchi bo'lgan kompyuteringizda _Setup > Security > SSH > Allow SSH Logins_ ni tanlang va kalitlaringizni GitHub dan olishni tanlang.
3. Kompyuter qo'shsangiz yoki iste'foga chiqarsangiz, kirmoqchi bo'lganlaringizda _Setup > Security > SSH > Sync SSH Keys from GitHub_ ni tanlang (yoki `omarchy security ssh sync` ni ishga tushiring). U o'shandan beri e'lon qilingan kalitlarni qo'shadi va GitHub dan o'chirganlaringizni olib tashlaydi. Qo'lda qo'shgan kalitlaringizga tegilmaydi. Har bir hisob uning GitHub hisob ID siga biriktirilgan, shuning uchun agar boshqa birov foydalanuvchi nomingizni egallab olsa, sync ularning kalitlarini kiritishdan ko'ra rad etadi. O'z hisobingiz nomini o'zgartirgandan keyin, yangi nomni sinxronlang.

Kompyuterni iste'foga chiqarish, yoki yo'qotganingizni uzib qo'yish uchun _Setup > Security > SSH > Revoke SSH Key on GitHub_ ni tanlang (yoki `omarchy security ssh revoke` ni ishga tushiring). U GitHub dagi kalitlaringiz sahifasini ochadi va bu kompyuterning barmoq izini ko'rsatadi, shunda siz to'g'ri bittasini o'chirishingiz mumkin, keyin 3-qadamdagidek sinxronlang. Agar GitHub hisobingizdagi oxirgi kalitni o'chirsangiz, sync sizni tashqarida qoldirishdan ko'ra rad etadi, shuning uchun uning `github:` qatorini `~/.ssh/authorized_keys` dan qo'lda olib tashlang.

Agar sinxronlangan hisobdagi har bir kalitda allaqachon mahalliy SSH cheklovlari bo'lsa, sync uning GitHub hisob ID sini `~/.ssh/authorized_keys` dagi `# omarchy-ssh-sync` izohida yozib qo'yadi. Cheklangan kalitlaringizni saqlab qolib sinxronlashni to'xtatish uchun o'sha izohni olib tashlang.

GitHub bir yil davomida u bilan ishlatilmagan kalitlarni olib tashlaydi. Faqat boshqa kompyuterlaringizga kiradigan kompyuter shu tarzda tushib qoladi, va keyingi sync uning ruxsatini olib tashlaydi.

## SSH agent

TPM bor kompyuterda Omarchy qutidan chiqqan holda SSH agentni ishga tushiradi: bu kompyuterning kalitini saqlaydigan TPM agent. `ssh-add` bilan qo'shgan boshqa kalitlaringiz uning orqasidagi OpenSSH ning o'z agentiga boradi, shuning uchun bitta agent ikkalasiga ham xizmat qiladi, va siz kirish boshiga bir marta kalitning parol iborasini yozasiz.

Agar ilgari eski gcr agentni sozlagan bo'lsangiz, Omarchy uni tegmasdan qoldirdi. O'tish uchun _Setup > Security > SSH > Switch SSH to TPM_ ni tanlang, keyin chiqing va qayta kiring. U bu kompyuterning kalitini yaratadi, va agar `~/.ssh/config` ssh ni gcr ga yuborsa, u o'sha qatorni TPM agentga yo'naltiradi va eski faylni `~/.ssh/config.bak` sifatida saqlaydi. gcr sizning kalitlar halqangizdan ochadigan kalitni ochish uchun har bir kirishdan keyin `ssh-add path/to/private-key` ni ishga tushiring.

Agar SSH uchun 1Password dan foydalansangiz, uning `~/.ssh/config` dagi `IdentityAgent` qatori ssh ni bu kompyuterning kalitidan o'tkazib yuboradi, va `omarchy security ssh key` shuni aytadi. TPM kalitidan foydalanish uchun o'sha qatorni olib tashlang, yoki ikkalasini ham saqlang: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` TPM agent 1Password kalitlariga ham qanday yetishi mumkinligini ko'rsatadi.

## Xavfsizlik devori

Xavfsizlik devori sukut bo'yicha yoqilgan va bir nechta istisnolardan tashqari barcha kiruvchi trafikni bloklaydi:

| Ruxsat berilgan kiruvchi | Sababi |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fayl almashish |
| Multicast DNS (port 5353) | Printerlar va tarmog'ingizdagi boshqa qurilmalar bir-birini topishiga imkon beradi. U shuningdek kompyuteringiz nomini u yerda e'lon qiladi. |
| Ping, DHCP, and UPnP discovery | UFW ning standart ruxsatlari, shu jumladan routeringizdan manzil olish |
| DNS queries from Docker containers | Faqat Docker bridge manzilida (172.17.0.1), kompyuterning o'z resolverida, Docker konteynerlariga beradigan xususiy manzil oraliqlaridan qabul qilinadi |

Ochiq bo'lishini kutishingiz mumkin bo'lgan yana ikkita narsa qulflangan:

- **SSH o'chirilgan** _Setup > Security > SSH > Allow SSH Logins_ orqali uni yoqmaguningizcha, bu sizning SSH kalitingizni avtorizatsiya qiladi, parol bilan kirishlarni o'chiradi, va shundan keyingina 22-portni ochadi (brute force ga qarshi tezlik cheklangan). Xuddi shu menyudagi _Stop SSH Logins_ uni yana o'chiradi.
- **Docker tasodifan portlarni dunyoga ocha olmaydi.** Omarchy konteynerlaringiz oshkor bo'lishidan saqlash uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanadi.

## Dasturiy ta'minotingiz qayerdan keladi

Sukut bo'yicha, Omarchy faqat Arch ning o'z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM ning) va o'zining Omarchy Package Repository sidagi paketlarga tayanadi. Siz AUR dan dasturiy ta'minot o'rnatishingiz mumkin, lekin asosiy o'rnatma buni qilmaydi. Faqat uchinchi tomon brauzerlari kabi bir nechta ixtiyoriy o'rnatmalar AUR dan oladi.

Omarchy ning tarqatish infratuzilmasi (ISOlar, Omarchy paketlari, Arch ko'zgusi) Cloudflare ning CDN ida, uning DDoS himoyasi ortida joylashgan, bu uni mavjud qilib turadi. Hammasi imzolangan, qarang [imzolash kalitlari](#signing-keys).

## Siz allaqachon foydalangan mashinani topshirish

Agar mashinangizni boshqa birovga topshirayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa drayv shifrlash parolingizni kiriting, va qayta yuklang.

Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chiradi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgarishlaringizni tashlab yuboradi, va mashinaning identifikatorini tozalaydi: tarmoq ulanishlari, host kalitlari, va hammasi. Orqaga qaytadigan narsa birinchi yuklanishdagi sozlash ustasi bo'lib, yangi egasi o'z nomi va parolini kiritishga tayyor, bu shuningdek agar shifrlangan bo'lsa drayvni ochadi.

Avval bilish kerak bo'lgan uchta narsa:

- U o'rnatuvchi oladigan asosiy [oniy nusxa](48-system-snapshots.md) ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO dan o'rnatilgan mashinalarda mavjud.
- Zavod sozlamalariga qaytarish xavfsiz o'chirish emas. Shifrlanmagan drayvda u fayllaringizni o'chiradi, shifrlanganida esa u yerda bo'lgan narsani qayta shifrlamasdan parolni o'zgartiradi. Agar ma'lumotlar nozik bo'lsa, qayta o'rnatish va mashinani topshirishdan oldin drayv ishlab chiqaruvchisining xavfsiz o'chirish tartibidan foydalaning.
- Agar Secure Boot ni yoqqan bo'lsangiz, qaytarishdan oldin [uni o'chiring](#turn-off-secure-boot). Secure Boot uchun systemd-boot ga o'tkazilgan mashina asl yuklovchisiga qaytadi, shuning uchun uning keyingi egasi Secure Boot ni boshidan sozlaydi.

## Imzolash kalitlari

Har bir Omarchy ISO va paketi imzolangan, shuning uchun siz yuklab olganingiz Omarchy e'lon qilgan narsa ekanini tekshirishingiz mumkin. Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` dir ([openpgp.org da tekshirish](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham uni o'z ichiga oladi, va kelajakdagi har qanday kalit o'zgarishi mashinangizga shunday yetib boradi.

Har qanday ISO relizining imzosini uning URL iga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, yoki `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Xitoy nashrining ISOlari o'rniga `omarchy-cn` bilan boshlanadi, masalan `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot kompyuteringiz yuklovchi (Omarchy ni ishga tushiradigan kichik dastur) va yadro ishga tushirishdan oldin imzolanganini tekshirishga majbur qiladi, shuning uchun buzilgan hech narsa yuklanishda yuklana olmaydi. Sizga kundalik foydalanish uchun kerak emas, lekin ba'zi o'yinlarga kerak, masalan [Fortnite](23-gaming.md#fortnite).

U aksariyat Intel va AMD PC larida, va TPM 2.0, ARM SMMU, va imzolangan ARM64 yadrosi (`linux-omarchy-efi-signed`, masalan qo'llab-quvvatlanadigan Snapdragon noutbuklari) bo'lgan UEFI ARM64 mashinalarida ishlaydi. U Mac larda, Raspberry Pi da, Steam Deck da, HP ZBook Ultra G3a 16 da, yoki TPM 2.0 yoki UEFI Secure Boot kalit boshqaruvi bo'lmagan ARM mashinalarida mavjud emas. ZBook ga Secure Boot bilan zid keladigan uyqu uchun vaqtinchalik yechim kerak.

Uni sozlashning eng oson yo'li Omarchy menyusidagi (`Super + Space`) _Setup > Security > Secure Boot_ bo'lib, u sizni quyidagi hamma narsa orqali olib boradi va har bir qayta yuklanishdan keyin qayta ochiladi. Agar o'sha menyu elementi yo'q bo'lsa, Secure Boot bu o'rnatmada mavjud emas. Quyidagi qadamlar qo'lda qilingan xuddi shu narsadir.

Bir nechta qadamlar UEFI sozlamalaringizda, ilgari BIOS deb atalgan proshivka sozlash ekranida sodir bo'ladi. `systemctl reboot --firmware-setup` to'g'ridan-to'g'ri unga qayta yuklanadi.

### Boshlashdan oldin

Nimadan voz kechishingizni biling:

- Secure Boot yoqilgan paytda hibernatsiya ishlamaydi.
- Ba'zi eski oniy nusxalarni tiklab bo'lmaydi.

Keyin bularning har birini tekshiring:

- **Windows BitLocker bilanmi?** UEFI sozlamalaringizda biror narsani o'zgartirishdan oldin [BitLockerni to'xtatib turing](#windows-and-bitlocker).
- **Yangilanganmi?** `omarchy update` ni ishga tushiring va so'rasa qayta yuklang.
- **TPM 2.0 va IOMMU yoqilganmi?** UEFI sozlamalaringizda kompyuteringizdagi xavfsizlik chipi **TPM 2.0** ni (ko'pincha Intel PTT yoki AMD fTPM deb ataladi), va qurilmalar xotirada nimaga yetishi mumkinligini to'sadigan **IOMMU** ni (Intel VT-d yoki AMD-Vi) yoqing.
- **Secure Boot kalitlarini tozalay olasizmi?** UEFI sozlamalaringiz sizga ruxsat berishi kerak. Ko'plab Razer Blade lar kabi ba'zi noutbuklar ruxsat bermaydi, va hali Secure Boot dan foydalana olmaydi.
- **Hali MBR disk bilan Limine damisiz?** Omarchy Secure Boot uchun systemd-boot ga o'tishidan oldin, EFI tizim bo'limingizni saqlaydigan disk GPT dan foydalanishi kerak. Agar u MBR (`dos`) ni topsa, o'tish o'zgarishlar qilishdan oldin to'xtaydi.
- **Qaysi yuklovchi?** `omarchy boot backend` ni ishga tushiring. Agar u `limine` desa, quyidagi qadamlardan ko'ra menyudan foydalanishingiz kerak, chunki u avval kompyuteringizni Secure Boot kerak bo'lgan yuklovchi systemd-boot ga o'tkazadi. Bu ikki marta qayta yuklanishni talab qiladi va uni bekor qilib bo'lmaydi. O'tish eski oniy nusxalaringizni o'chiradi, va Windows yuklanish menyusidan tushib qolishi mumkin, shuning uchun boshlashdan oldin kompyuteringizning o'z yuklanish menyusi Windows ni ishga tushira olishiga ishonch hosil qiling.

### Secure Boot ni yoqish

1. Kompyuteringiz tayyormi, tekshiring.

   ```bash
   sudo omarchy boot secure --check
   ```

   Agar u hech narsa chop etmasa, siz tayyorsiz. Agar u muammo haqida xabar bersa, uni tuzating (qarang [Muammolarni bartaraf etish](#troubleshooting)) va tekshiruvni yana ishga tushiring.

2. Agar siz allaqachon Omarchy Secure Boot ni sozlagan va uning kalitlarini saqlab qolgan bo'lsangiz, yoki kalitlaringizni `sbctl` bilan boshqarsangiz, 3-qadamga o'ting. Agar boshqa maxsus Secure Boot kalitlariga tayansangiz, shu yerda to'xtang va o'sha kalitlarni boshqaradigan kim bo'lsa, u bilan tekshiring. Ularni tozalash boshqa operatsion tizimning yuklanishini to'xtatishi mumkin. Aks holda, `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang, quyidagi jadvalda ko'rsatilganidek barcha Secure Boot kalitlarini tozalang, keyin saqlang va chiqing.

3. Omarchy ga qaytib, Secure Boot kalitlarini ro'yxatga oling:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 da, `systemctl reboot --firmware-setup` bilan to'g'ridan-to'g'ri UEFI sozlamalariga qayta yuklang va Omarchy ni yuklashdan oldin **Secure Boot** ni **Enabled** ga o'rnating. **Clear All Secure Boot Keys** dan keyingi birinchi yuklanishda darhol, HP proshivkasi yangi ro'yxatga olingan kalitlarni bir marta o'chirib yuborishi mumkin (hatto UEFI ga to'g'ridan-to'g'ri kirganda ham); agar UEFI hali ham **Platform Key: Not Enrolled** ni ko'rsatsa, saqlamasdan chiqing, yana bir marta ro'yxatga oling, keyin UEFI da **Secure Boot** ni yoqing. Boshqa modellarda, odatdagidek qayta yuklang.

4. Aksariyat kompyuterlar bundan keyin Secure Boot ni o'zlari yoqadi. Agar sizniki yoqmasa, uni UEFI sozlamalaringizda yoqing. ASUS platalarida, shuningdek **OS Type** ni **Windows UEFI Mode** ga o'rnating.

5. U ishlayotganini tekshiring. Har bir qator `PASS` deyishi kerak:

   ```bash
   sudo omarchy boot secure status
   ```

6. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Secure Boot kalitlarini tozalash

**Barcha** kalitlarni tozalaydigan variantni tanlang. **Restore Factory Keys**, **Reset All Keys**, yoki **Reset BIOS Defaults** ni tanlamang. Menyu nomlari modellar orasida farq qiladi, shuning uchun topa olmasangiz kompyuteringiz qo'llanmasini tekshiring.

| Brend | Qayerdan topish mumkin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ni yoqing, keyin **Delete All Keys**. Custom Mode ni yoqilgan holda qoldiring. Agar grafik kartali ish stolida ishga tushirishda ekran keyin qora bo'lib qolsa, monitorni o'rniga anakartga ulang. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ba'zi modellarda **Reset to Setup Mode** ularning hammasini tozalamaydi. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, **Provision Factory Default Keys** ni o'chiring, keyin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Reset to Setup Mode_. Agar u **Reset without saving** ni taklif qilsa, yo'q deb javob bering. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ni **Custom** ga o'rnating, keyin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (yoki OmniBook da _Boot Options_): **Clear All Secure Boot Keys**, keyin qayta yuklaganingizda tasdiqlang. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ni yoqilgan holda qoldiring. |

### Windows va BitLocker

BitLocker Windows ning disk shifrlashi bo'lib, yuklanish sozlamasi o'zgarganda tiklash kalitini talab qilishi mumkin. Shuning uchun agar siz Windows ni BitLocker bilan ham ishlatsangiz, Secure Boot ni sozlayotganingizda uni to'xtatib turing. (Bu yerda to'xtatib turish yetarli. Omarchy ni Windows yoniga o'rnatish boshqacha: buning uchun BitLocker [butunlay o'chirilishi](04-dual-boot-install.md#bitlocker) kerak.)

Birinchidan, 48 raqamli tiklash kalitingizni bu kompyuterdan boshqa joyda saqlang. Keyin, har qanday UEFI sozlamalarini o'zgartirishdan oldin, Windows da administrator sifatida terminal oching va ishga tushiring:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker ni qayta yoqishga tayyor bo'lganingizda, Windows ni kompyuteringizning o'z yuklanish menyusidan ishga tushiring va administrator terminalida buni ishga tushiring.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ni o'chirish

1. Agar Windows ni BitLocker bilan ishlatsangiz, avval [uni to'xtatib turing](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` bilan UEFI sozlamalaringizga qayta yuklang va **Secure Boot** ni **Disabled** ga o'rnating.
3. Omarchy ga qaytib, ishga tushiring:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Agar BitLocker ni to'xtatib turgan bo'lsangiz, Windows ga yuklang va [uni qayta yoqing](#windows-and-bitlocker).

### Muammolarni bartaraf etish

| Muammo | Yechim |
|---|---|
| Tekshiruv DKMS modullarini eslatadi | DKMS modullari kompyuteringiz o'zi qurgan drayverlardir, va Secure Boot ularni yuklay olmaydi. U nomlagan `-dkms` paketini va `/var/lib/dkms` dagi uning qolgan papkasini olib tashlang, yoki uni Omarchy ning imzolangan versiyasi bilan almashtiring, masalan `nvidia-open-dkms` uchun `linux-omarchy-nvidia-open`. Xbox kontrollerlari uchun `omarchy install gaming xbox-controllers` ni ishga tushiring. Imzolangan drayverlarga `linux-omarchy` yagona yadrongiz bo'lishi, va yangilanishlardan ushlab qolinmasligi kerak. |
| TPM 2.0 yo'q | UEFI sozlamalaringizda **TPM 2.0** ni (Intel PTT yoki AMD fTPM) yoqing. Agar PCR bank sozlamasi bo'lsa, **SHA-256** ni tanlang. |
| IOMMU mavjud emas | UEFI sozlamalaringizda **Intel VT-d** yoki **AMD-Vi** ni yoqing. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` ni ishga tushiring va qayta yuklang. |
| Ro'yxatga olish paytida `immutable` kalit xatosi | Proshivkangiz faqat bitta kalitni tozalagan bo'lishi mumkin. Agar yangi kalitlar bilan sozlayotgan bo'lsangiz, **barcha** Secure Boot kalitlarini tozalaydigan variantdan foydalaning. |
| Qayta yuklashdan keyin `SecureBoot=0` | UEFI sozlamalaringizda **Secure Boot** ni yoqing. ASUS platalarida, shuningdek **OS Type** ni **Windows UEFI Mode** ga o'rnating. |
| `extra signature` xatosi | `sbctl sign` kabi boshqa vosita Omarchy ning yuklanish fayllarini qayta imzolagan. `sudo omarchy boot secure status` ni ishga tushiring va `sbctl tracking` qatorida sanab o'tilgan har bir yo'l uchun `sudo sbctl remove-file <path>` dan foydalaning. Agar xato yadroni nomlasa, uni `sudo pacman -S linux-omarchy` bilan qayta o'rnating. Agar u yuklovchini nomlasa, `sudo pacman -S systemd-boot-omarchy-signed` ni ishga tushiring. Keyin `sudo omarchy boot rebuild` ni ishga tushiring. Omarchy fayllarida `sbctl sign` dan foydalanmang. |
| Zavod sozlamalariga qaytarish yoki oniy nusxani tiklash ishga tushirishdan bosh tortadi | Avval [Secure Boot ni o'chiring](#turn-off-secure-boot). |
