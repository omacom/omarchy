# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy qaraydi. Bu _Haqiqiy Dunyoda_ _Haqiqiy Ish_ qilish uchun ishlatishingiz mumkin bo'lgan operatsion tizim bo'lishi mo'ljallangan. Bunda noutbukni yo'qotish xavfsizlik bo'yicha favqulodda holatga olib kelmasligi kerak. Shunday qilib, biz quyidagilarni qilamiz:

1. *To'liq disk shifrlash har doim yoqilgan*: Bu ma'lumotlaringizning jismoniy himoyasini ta'minlashdagi eng muhim qadamdir. Agar kompyuteringiz yo'qolsa yoki o'g'irlansa, ma'lumotlar standart LUKS (Linux Unified Key Setup) yordamida to'liq shifrlangan bo'ladi.
2. *Firewall sukut bo'yicha yoqilgan*: Barcha kiruvchi trafik sukut bo'yicha bloklanadi, bir nechta istisnolar bilan: [LocalSend](https://localsend.org/) uchun 53317-port; kompyuterning Docker bridge manzilidagi (172.17.0.1) o'z resolveriga DNS so'rovlari, Docker o'z konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi; va multicast DNS (5353-port), bu tarmog'ingizdagi printerlar va boshqa qurilmalarga bir-birini topishga imkon beradi va u yerda kompyuteringiz nomini ham e'lon qiladi. Bularga qo'shimcha ravishda, firewall UFWning ping, routeringizdan manzil olish (DHCP) va UPnP aniqlash uchun standart ruxsatlarini saqlab qoladi. Hatto ssh ham _Sozlash > Xavfsizlik > SSHD_ orqali yoqmaguningizcha o'chirilgan bo'ladi, bu sizning SSH kalitingizga ruxsat beradi, parol bilan kirishni o'chiradi va shundan keyingina 22-portni ochadi (brute force hujumlariga qarshi tezlik cheklangan). Biz hatto konteynerlaringiz tasodifan dunyoga ochilib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanib Docker kirishini ham cheklaymiz.
3. *Archda har doim eng so'nggi yangilanishlar bo'ladi*: Omarchy asoslangan bazaviy distro bo'lgan Arch — rolling distribution hisoblanadi. Bu shuni anglatadiki, istalgan paketda aniqlangan va tuzatilgan har qanday xavfsizlik zaifligi `omarchy-update` yordamida o'rnatish uchun tezda mavjud bo'ladi. Shu tarzda siz har doim hamma narsaning eng so'nggi, eng xavfsiz versiyalarini ishlatasiz.
4. *Omarchy o'z paketlari va mirrorini yuritadi*: Omarchy sukut bo'yicha faqat Archning o'z core/extra/multilib repozitoriyalaridagi (ARM mashinalarida Arch Linux ARMning) va o'zining Omarchy Package Repositorysidagi paketlarga tayanadi. Siz dasturiy ta'minotni to'g'ridan-to'g'ri AURdan o'rnatishingiz mumkin, lekin bazaviy o'rnatish bunday qilmaydi — faqat bir nechta ixtiyoriy o'rnatishlar, masalan, uchinchi tomon brauzerlari, AURdan oladi.
5. *Cloudflare bizni DDoSdan himoya qiladi*: Omarchy tarqatish infratuzilmasi — ISOlar, Omarchy paketlari, Arch mirrori — Cloudflare'ning qudratli DDoS qalqoni ortida himoyalangan va ularning CDNida joylashtirilgan. Bu ajoyib mavjudlikni ta'minlaydi.

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda sizda ikkita parol bo'ladi: biri yuklanishda diskni qulfdan chiqaradi, ikkinchisi bilan tizimga kirasiz va `sudo` ishlatasiz. Sozlash ularni bir xil qiladi. Omarchy menyusidagi _Yangilash > Parol_ ikkalasini ham bir vaqtda o'zgartiradi, shuning uchun ular bir xil bo'lib qoladi: u joriy disk parolini, keyin yangi parolni so'raydi, disk parolini o'zgartiradi va keyin kirish parolingizni shunga mos qilib belgilaydi. Disk shifrlashsiz u faqat kirish parolingizni o'zgartiradi. Agar o'zgartirish uzilib qolsa, _Yangilash > Parol_ ni yana ishga tushiring: u hozir diskni qulfdan chiqaradigan parolni so'raydi, o'zgartirishni yakunlaydi va kirish parolingizni shunga belgilaydi. Boshqa shifrlangan diskning parolini o'zgartirish uchun terminalda `omarchy-drive-password` ni ishga tushiring.

## O'zingiz ishlatgan mashinani boshqaga berish

Agar mashinangizni boshqa birovga topshirayotgan bo'lsangiz, uni qayta o'rnatish shart emas. Omarchy menyusida _Olib tashlash > Zavod holatiga qaytarish_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa disk shifrlash parolingizni kiriting va qayta yuklang. Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chiradi, o'rnatishdan beri qilgan barcha paketlaringiz va tizim o'zgarishlaringizni tashlab yuboradi va mashinaning identifikatorini tozalaydi — tarmoq ulanishlari, host kalitlari va barchasini. Qayta yuklanganda birinchi yuklanishdagi sozlash ustasi chiqadi, yangi egasi o'z ismini va parolini kiritishga tayyor bo'ladi, bu parol agar disk shifrlangan bo'lsa, uni ham qulfdan chiqaradi.

U o'rnatuvchi olgan bazaviy snapshotni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISOdan o'rnatilgan mashinalarda mavjud. Va shifrlashsiz o'rnatilgan diskda, eski o'rnatuvchilar ruxsat berganidek, qayta tiklash xavfsiz o'chirish emas, balki oddiy o'chirish hisoblanadi, shuning uchun ma'lumotlar maxfiy bo'lgan bo'lsa, o'rniga yangi o'rnatish qiling.

## Parolsiz sudo

Ba'zida siz `sudo` so'rashni to'xtatishini xohlaysiz, ko'pincha AI agent siz uchun uzoq davom etadigan tizim ishini bajarayotganda. _Sozlash > Xavfsizlik > Parolsiz Sudo_ kirishga qancha vaqt ruxsat berishni so'raydi: **15 daqiqa**, **1 Soat**, **1 Kun** yoki **Doimiy**. Kirish faol bo'lgan vaqtda menyu panelining boshqa ko'rsatkichlari yonida qizil ogohlantirish belgisi paydo bo'ladi. Kirishni o'chirish uchun uni bosing yoki buyruqni yana ishga tushiring. Shuningdek, `omarchy-sudo-passwordless 30` bilan o'zingizning daqiqalar soningizni (1 dan 1440 gacha) berishingiz yoki `omarchy-sudo-passwordless permanent` dan foydalanishingiz mumkin.

Vaqt cheklangan kirish avtomatik ravishda tugaydi, shu jumladan muddatdan o'tib ketgan uyqu holatidan tiklangandan so'ng darhol. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy kirish qayta yuklanishlardan keyin ham saqlanadi va siz o'chirmaguningizcha yoqilgan bo'lib qoladi.

Omarchy'ning sozlamalar paketini yangilash yoki olib tashlash, uning muddati tugashini qo'llab-quvvatlash o'zgarishidan oldin har qanday vaqtinchalik ruxsatni tugatadi. Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, boshqa ruxsatni yoqishga urinishdan oldin uni hal qiling; xato parolsiz kirish faol emas degani emas.

Ushbu masalaga aniq ko'z bilan qarang: u yoqilgan vaqtda, foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Bu uning butun maqsadi va bu uning butun xavfi hamdir.

## Parolsiz kirish

Ba'zi mashinalar disk parolini yozadigan hech kim bo'lmagan holda ishga tushishi kerak: masofaviy mashina, uy serveri yoki agentga topshirgan mashina. _Sozlash > Xavfsizlik > Parolsiz Kirish_ diskni qulfdan chiqaradigan kalitni yuklanish tasviriga joylashtiradi, shuning uchun mashina **Keyingi yuklanish**, **Keyingi 3 yuklanish** yoki **Har doim** uchun to'g'ridan-to'g'ri ish stolingizga yuklanadi. Uyqudan uyg'onish ham parolingizni so'rashni to'xtatadi. Uni o'chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqilgan vaqtda, shifrlash endi mashinani uni olib ketgan odamdan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing.

## Imzolash Kalitlari

Barcha ISO imzolari va Omarchy repo paketi uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham buni o'z ichiga oladi va har qanday mumkin bo'lgan yangilanishlarni muammosiz tarqatish uchun ishlatiladi.

Har qanday ISO relizining imzosini uning URLiga `.sig` qo'shish orqali topishingiz mumkin, masalan, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
