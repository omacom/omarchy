# Xavfsizlik

Omarchy xavfsizlikka nihoyatda jiddiy qaraydi. Bu _Haqiqiy Dunyo_da _Haqiqiy Ish_ qilishingiz uchun ishlata oladigan operatsion tizim bo'lishi mo'ljallangan. Noutbukni yo'qotish xavfsizlik bo'yicha favqulodda holatga olib kelmaydigan tizim. Shuning uchun biz quyidagilarni qilamiz:

1. *Butun diskni shifrlash har doim yoqilgan*: Bu ma'lumotlaringizning jismoniy himoyasini ta'minlashdagi eng muhim qadamdir. Agar kompyuteringiz yo'qolsa yoki o'g'irlansa, ma'lumotlar standart LUKS (Linux Unified Key Setup) yordamida to'liq shifrlangan bo'ladi.
2. *Firewall sukut bo'yicha yoqilgan*: Barcha kiruvchi trafik sukut bo'yicha bloklanadi, bir nechta istisnolar bilan: [LocalSend](https://localsend.org/) uchun 53317-port; kompyuterning Docker ko'prigi manzilidagi (172.17.0.1) o'z resolveriga DNS so'rovlari, Docker o'z konteynerlariga beradigan xususiy manzil diapazonlaridan qabul qilinadi; va multicast DNS (5353-port), bu tarmog'ingizdagi printerlar va boshqa qurilmalarning bir-birini topishiga imkon beradi hamda u yerda kompyuteringiz nomini ham e'lon qiladi. Bulardan tashqari, firewall ping, routeringizdan manzil olish (DHCP) va UPnP discovery uchun UFW ning standart ruxsatlarini saqlab qoladi. Hatto ssh ham uni _Setup > Security > SSHD_ orqali yoqmaguningizcha o'chirilgan bo'ladi, bu sizning SSH kalitingizga ruxsat beradi, parol bilan kirishlarni o'chiradi va faqat shundan keyingina 22-portni ochadi (qo'pol kuch hujumlariga qarshi tezlik cheklovi bilan). Biz hatto konteynerlaringizning tasodifan dunyoga ochilib qolishining oldini olish uchun [ufw-docker](https://github.com/chaifeng/ufw-docker) sozlamasidan foydalanib Docker ga kirishni ham qulflab qo'yamiz.
3. *Arch da har doim eng so'nggi yangilanishlar bo'ladi*: Omarchy asosiga qurilgan asosiy distro bo'lgan Arch — rolling distribution hisoblanadi. Bu shuni anglatadiki, biron-bir paketda topilgan va tuzatilgan har qanday xavfsizlik zaifligi `omarchy-update` yordamida o'rnatish uchun tezda mavjud bo'ladi. Shu tariqa siz har doim hamma narsaning eng so'nggi, eng xavfsiz versiyalarini ishlatasiz.
4. *Omarchy o'z paketlari va mirror ini o'zi yuritadi*: Omarchy sukut bo'yicha faqat Arch ning o'z core/extra/multilib repozitoriylaridagi (ARM mashinalarida Arch Linux ARM dagi, Apple Silicon da esa qo'shimcha Asahi ALARM dagi) paketlarga va o'zining Omarchy Package Repository siga tayanadi. Siz dasturiy ta'minotni to'g'ridan-to'g'ri AUR dan o'rnatishingiz mumkin, lekin asosiy o'rnatish bunday qilmaydi — faqat uchinchi tomon brauzerlari kabi bir nechta ixtiyoriy o'rnatishlar AUR dan oladi.
5. *Cloudflare bizni DDoS dan himoya qiladi*: Omarchy tarqatish infratuzilmasi — ISO lar, Omarchy paketlari, Arch mirror i — Cloudflare ning qudratli DDoS qalqoni ortida himoyalangan va ularning CDN ida joylashtirilgan. Bu ajoyib darajada mavjudlikni ta'minlaydi.

## Parollaringizni o'zgartirish

Shifrlangan o'rnatishda sizda ikkita parol bo'ladi: biri yuklanishda disk qulfini ochadigan, ikkinchisi esa kirish va `sudo` uchun ishlatadigan parol. Setup ularni bir xil qiladi. Omarchy menyusidagi _Update > Password_ ikkalasini ham bir vaqtning o'zida o'zgartiradi, shuning uchun ular bir xilligicha qoladi: u joriy disk parolini, keyin yangisini so'raydi, disk parolini o'zgartiradi va keyin kirish parolingizni ham shunga moslab qo'yadi. Disk shifrlashsiz u faqat kirish parolingizni o'zgartiradi. Agar o'zgartirish uzilib qolsa, _Update > Password_ ni yana ishga tushiring: u hozir disk qulfini ochadigan parolni so'raydi, o'zgartirishni yakunlaydi va kirish parolingizni ham shunga o'rnatadi. Boshqa shifrlangan diskning parolini o'zgartirish uchun terminalda `omarchy-drive-password` ni ishga tushiring.

## Siz allaqachon foydalangan kompyuterni boshqaga topshirish

Agar kompyuteringizni boshqa birovga topshirayotgan bo'lsangiz, uni qayta o'rnatishingiz shart emas. Omarchy menyusida _Remove > Factory Reset_ ni ishga tushiring, tasdiqlash uchun `reset` deb yozing, so'ralsa disk shifrlash parolingizni kiriting va qayta yuklang. Bu har bir foydalanuvchi hisobini va `/home` dagi hamma narsani o'chirib tashlaydi, o'rnatishdan buyon qilgan barcha paketlaringiz va tizim o'zgarishlaringizni tashlab yuboradi hamda kompyuterning identifikatorini — tarmoq ulanishlarini, host kalitlarini va hammasini tozalaydi. Qayta yuklanganda birinchi yuklanishdagi setup wizard chiqadi va yangi egasi o'z ismini, parolini va shifrlash parolini kiritishga tayyor bo'ladi.

Bu o'rnatuvchi oladigan baseline snapshot ni tiklash orqali ishlaydi, shuning uchun u faqat Omarchy ISO sidan o'rnatilgan kompyuterlarda mavjud. Shifrlashsiz o'rnatilgan diskda esa, eski o'rnatuvchilar bunga ruxsat berganidek, reset xavfsiz o'chirish emas, balki oddiy o'chirish hisoblanadi, shuning uchun agar ma'lumotlar maxfiy bo'lgan bo'lsa, buning o'rniga yangi o'rnatish qiling.

## Parolsiz sudo

Ba'zan siz `sudo` ning so'rashdan to'xtashini xohlaysiz, ko'pincha AI agent siz uchun uzoq cho'zilgan tizim ishini bajarayotganda. _Setup > Security > Passwordless Sudo_ kirishga qancha vaqt ruxsat berishni so'raydi: **15 daqiqa**, **1 Soat**, **1 Kun** yoki **Doimiy**. Kirish faol bo'lganda boshqa menyu paneli ko'rsatkichlari yonida qizil ogohlantirish belgisi paydo bo'ladi. Kirishni o'chirish uchun uni bosing yoki buyruqni yana ishga tushiring. Shuningdek `omarchy-sudo-passwordless 30` bilan o'zingizning daqiqalar soningizni (1 dan 1440 gacha) berishingiz yoki `omarchy-sudo-passwordless permanent` dan foydalanishingiz mumkin.

Vaqtli kirish avtomatik ravishda tugaydi, jumladan muddati o'tib ketgan uyqudan uyg'ongandan so'ng darhol ham. Kompyuterni qayta ishga tushirish uni erta tugatadi. Doimiy kirish qayta yuklanishlardan keyin ham saqlanib qoladi va siz uni o'chirmaguningizcha yoqilgan bo'lib qoladi.

Omarchy ning settings paketini yangilash yoki olib tashlash har qanday vaqtinchalik ruxsatni uning muddati tugashini qo'llab-quvvatlash o'zgarishidan oldin tugatadi. Agar buyruq avtorizatsiya yoki tozalash xatosi haqida xabar bersa, boshqa ruxsatni yoqishga urinishdan oldin uni hal qiling; xato parolsiz kirish faol emas degani emas.

Bu masalada ko'zingiz ochiq bo'lsin: u yoqilgan paytda, sizning foydalanuvchingiz sifatida ishlaydigan har qanday narsa so'ralmasdan root sifatida har qanday ishni qila oladi. Aynan shuning uchun u kerak, va aynan shuning uchun u xavfli ham.

## Parolsiz kirish

Ba'zi kompyuterlar disk parolini yozadigan hech kim bo'lmagan holda ishga tushishi kerak: masofaviy kompyuter, uy serveri yoki agentga topshirgan kompyuteringiz. _Setup > Security > Passwordless Login_ disk qulfini ochadigan kalitni boot image ichiga qo'yadi, shuning uchun kompyuter to'g'ridan-to'g'ri desktop ingizga yuklanadi, **Keyingi yuklanish** uchun, **Keyingi 3 ta yuklanish** uchun yoki **Har doim**. Uyqudan uyg'onish ham sizdan parol so'rashdan to'xtaydi. Uni o'chirish uchun yana ishga tushiring, bu kalitni diskdan olib tashlaydi.

U yoqilgan paytda, shifrlash endi kompyuterni uni olib ketgan odamdan himoya qilmaydi: kalit u bilan birga yuradi. Uni faqat kerak bo'lgan vaqtgacha yoqing.

## Imzolash kalitlari

Barcha ISO imzolari va Omarchy repo paketi uchun ochiq kalit `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org saytida tekshiring](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi ham buni o'z ichiga oladi va har qanday mumkin bo'lgan yangilanishlarni muammosiz tarqatish uchun ishlatiladi.

Har qanday ISO relizi uchun imzoni uning URL siga `.sig` qo'shish orqali topishingiz mumkin, masalan `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` yoki `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
