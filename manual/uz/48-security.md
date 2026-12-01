# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy yondashadi. Bu — _Haqiqiy Dunyo_da _Haqiqiy Ish_ bajarish uchun ishlatishingiz mumkin bo‘lgan operatsion tizim bo‘lishi mo‘ljallangan. Noutbukni yo‘qotish xavfsizlik favqulodda holatiga aylanib keta olmaydigan tizim. Shuning uchun biz quyidagilarni qilamiz:

1. *To‘liq diskni shifrlash doimo yoqilgan*: Bu ma’lumotlaringizning jismoniy himoyasini ta’minlashdagi eng muhim qadamdir. Agar kompyuteringiz yo‘qolsa yoki o‘g‘irlansa, ma’lumotlar standart LUKS (Linux Unified Key Setup) yordamida to‘liq shifrlangan bo‘ladi.
2. *Firewall sukut bo‘yicha yoqilgan*: Barcha kiruvchi trafik sukut bo‘yicha bloklanadi, bir nechta istisnolar bilan: [LocalSend](https://localsend.org/) uchun 53317-port; kompyuterning o‘z resolveriga Docker ko‘prigi manzili (172.17.0.1) orqali yuboriladigan DNS so‘rovlari, Docker o‘z konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi; va multicast DNS (5353-port), bu printerlar va tarmog‘ingizdagi boshqa qurilmalarga bir-birini topishga imkon beradi hamda u yerda kompyuteringiz nomini ham e’lon qiladi. Bulardan tashqari, firewall ping, routeringizdan manzil olish (DHCP) va UPnP aniqlash uchun UFW ning standart ruxsatlarini saqlab qoladi. Hatto ssh ham, uni _Sozlash > Xavfsizlik > SSHD_ orqali yoqmaguningizcha o‘chiq bo‘ladi; bu SSH kalitingizni avtorizatsiya qiladi, parol bilan kirishlarni o‘chiradi va faqat shundan keyingina 22-portni ochadi (qo‘pol kuch hujumlariga qarshi tezlik cheklangan). Biz hatto konteynerlaringiz tasodifan dunyoga ochilib qolmasligi uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasi yordamida Docker ga kirishni ham cheklaymiz.
3. *Arch da doimo eng so‘nggi yangilanishlar bor*: Omarchy qurilgan bazaviy distro bo‘lgan Arch — rolling distribution hisoblanadi. Bu shuni anglatadiki, biron paketda aniqlanib tuzatilgan har qanday xavfsizlik zaifligi `omarchy-update` yordamida o‘rnatish uchun tezda mavjud bo‘ladi. Shunday qilib, siz doimo hamma narsaning eng so‘nggi, eng xavfsiz versiyalarini ishlatasiz.
4. *Omarchy o‘z paketlari va mirrorini o‘zi yuritadi*: Omarchy sukut bo‘yicha faqat Arch ning o‘z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM ning) paketlariga va o‘zining Omarchy Package Repository siga tayanadi. Siz dasturiy ta’minotni to‘g‘ridan-to‘g‘ri AUR dan o‘rnatishingiz mumkin, lekin bazaviy o‘rnatish bunday qilmaydi — faqat bir nechta ixtiyoriy o‘rnatishlar, masalan, uchinchi tomon brauzerlari, AUR dan oladi.
5. *Cloudflare bizni DDoS dan himoya qiladi*: Omarchy tarqatish infratuzilmasi — ISO lar, Omarchy paketlari, Arch mirrori — Cloudflare ning qudratli DDoS qalqoni orqasida himoyalangan va ularning CDN ida joylashtirilgan. Bu ajoyib darajada mavjudlikni ta’minlaydi.

## Parollaringizni o‘zgartirish

Shifrlangan o‘rnatishda sizda ikkita parol bor: biri yuklanishda diskni qulfdan chiqaradigan, ikkinchisi kirish va `sudo` uchun ishlatadigani. Setup ularni bir xil qiladi. Omarchy menyusidagi _Yangilash > Parol_ ikkalasini ham bir vaqtda o‘zgartiradi, shunda ular bir xil bo‘lib qoladi: u joriy disk parolini, keyin yangisini so‘raydi, disk parolini o‘zgartiradi va keyin login parolingizni unga mos qilib o‘rnatadi. Disk shifrlashi bo‘lmasa, u faqat login parolingizni o‘zgartiradi. Agar o‘zgartirish uzilib qolsa, _Yangilash > Parol_ ni yana ishga tushiring: u hozir diskni qulfdan chiqaradigan parolni so‘raydi, o‘zgartirishni yakunlaydi va login parolingizni unga o‘rnatadi. Boshqa shifrlangan diskning parolini o‘zgartirish uchun terminalda `omarchy-drive-password` ni ishga tushiring.

## Siz allaqachon foydalangan kompyuterni boshqaga topshirish

Agar kompyuteringizni boshqa birovga topshirayotgan bo‘lsangiz, uni qayta o‘rnatishingiz shart emas. Omarchy menyusida _Olib tashlash > Zavod holatiga qaytarish_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so‘ralsa diskni shifrlash parolingizni kiriting va qayta yuklang. Bu har bir foydalanuvchi akkauntini va `/home` dagi hamma narsani o‘chirib tashlaydi, o‘rnatishdan beri qo‘shgan barcha paketlaringiz va tizim o‘zgarishlaringizni tashlab yuboradi va kompyuter identifikatorini tozalaydi — tarmoq ulanishlari, host kalitlari va hammasini. Qayta ishga tushganda birinchi yuklanishdagi setup wizard chiqadi, yangi egasi o‘z ismini, parolini va shifrlash parolini kiritishga tayyor bo‘ladi.

Bu o‘rnatuvchi olgan bazaviy snapshot ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO sidan o‘rnatilgan kompyuterlarda mavjud. Shifrlashsiz o‘rnatilgan diskda esa, eski o‘rnatuvchilar ruxsat berganidek, qaytarish xavfsiz o‘chirish emas, balki oddiy o‘chirish bo‘ladi, shuning uchun ma’lumotlar nozik bo‘lgan bo‘lsa, buning o‘rniga toza o‘rnatish qiling.

## Parolsiz sudo

Ba’zan `sudo` so‘rashdan to‘xtashini xohlaysiz, ko‘pincha AI agent siz uchun uzoq davom etadigan tizim ishini bajarayotganda. _Sozlash > Xavfsizlik > Parolsiz Sudo_ kirishga qancha vaqt ruxsat berishni so‘raydi: **15 daqiqa**, **1 Soat**, **1 Kun** yoki **Doimiy**. Kirish faol bo‘lgan vaqtda menyu panelidagi boshqa indikatorlar yonida qizil ogohlantirish belgisi paydo bo‘ladi. Kirishni o‘chirish uchun uni bosing yoki buyruqni yana ishga tushiring. Shuningdek, `omarchy-sudo-passwordless 30` bilan o‘zingizning daqiqalar soningizni (1 dan 1440 gacha) berishingiz yoki `omarchy-sudo-passwordless permanent` dan foydalanishingiz mumkin.

Vaqtli kirish muddati avtomatik ravishda tugaydi, muddat tugash vaqtidan o‘tib ketgan uyqudan qayta tiklangandan keyin ham darhol tugaydi. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy kirish qayta yuklanishlardan keyin ham saqlanib qoladi va siz uni o‘chirmaguningizcha yoqilgan holda qoladi.

Omarchy sozlamalar paketini yangilash yoki olib tashlash, uning muddati tugashini qo‘llab-quvvatlash o‘zgarishidan oldin, har qanday vaqtinchalik ruxsatni tugatadi. Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, boshqa ruxsatni yoqishga urinishdan oldin uni hal qiling; xato parolsiz kirish faol emasligini anglatmaydi.

Bu borada ko‘zingiz ochiq bo‘lsin: u yoqilgan vaqtda, foydalanuvchingiz sifatida ishlaydigan har qanday narsa so‘ralmasdan root sifatida har qanday ishni qila oladi. Maqsad ham aynan shu, xavf ham aynan shu.

## Parolsiz kirish

Ba’zi kompyuterlar disk parolini yozadigan hech kim bo‘lmagan holda ishga tushishi kerak: masofaviy kompyuter, uy serveri yoki siz agentga topshirgan kompyuter. _Sozlash > Xavfsizlik > Parolsiz Kirish_ diskni qulfdan chiqaradigan kalitni boot image ichiga qo‘yadi, shunda kompyuter **Keyingi yuklanish**, **Keyingi 3 yuklanish** yoki **Har doim** uchun to‘g‘ridan-to‘g‘ri desktopingizga yuklanadi. Uyqudan uyg‘onish ham parolingizni so‘rashdan to‘xtaydi. Uni o‘chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqilgan vaqtda, shifrlash endi kompyuterni uni olib ketgan odamdan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat sizga kerak bo‘lgan vaqtgacha yoqing.

## Imzolash kalitlari

Barcha ISO imzolari va Omarchy repo paketlari uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org da tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham buni o‘z ichiga oladi va har qanday ehtimoliy yangilanishlarni uzluksiz tarqatish uchun ishlatiladi.

Har qanday ISO relizining imzosini uning URL iga `.sig` qo‘shish orqali topishingiz mumkin, masalan, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
