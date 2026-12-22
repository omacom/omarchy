# Mac yoki Windows dan kelayotganlar uchun

Agar siz yillar davomida macOS yoki Windows dan foydalanib kelgan bo'lsangiz, barmoqlaringiz miyangiz allaqachon o'rganib, unutib yuborgan yuzlab narsalarni biladi. Bu bob — tarjima qatlami: o'sha instinktlar Omarchy da qayerga ko'chadi. Xususiyatlarning o'zi boshqa joylarda chuqur yoritilgan. Bu — shunchaki xarita.

### Super — hamma narsaning markazi

Cmd yoki Windows tugmasi atrofida shakllangan barcha barmoq xotirangiz bitta tugmaga o'tadi: Super. Bu — PC klaviaturasidagi Windows tugmasi va u Omarchy dagi deyarli har bir tezkor tugma uchun langardir.

Spotlight yoki Raycast yoki Start-menu refleksingiz `Super + Space` ga aylanadi. Bu Omarchy menyusini ochadi, u ilovalarni ishga tushiradi, sozlamalarni o'zgartiradi, dasturiy ta'minotni o'rnatadi, ekranni suratga oladi va deyarli hamma narsani qiladi. Filtrlash uchun yozishni boshlang. `Super + Alt + Space` barcha ilovalarni bitta panjarada ko'rsatadi, xuddi Launchpad kabi. [oynalar va ish maydonlari](08-navigation.md) ga qarang.

### Ish stoli piktogrammalari yo'q, dock esa yo'ldan chetda turadi

Ish stolida tartibga soladigan piktogrammalar yo'q. Dock bor, lekin ish maydonida oyna paydo bo'lishi bilan u yashirinadi, siz ko'rsatkichni ekranning uning chetiga (uni ko'chirmasangiz, pastki chetiga) itarmaguningizcha. [dock](08-navigation.md#the-dock) ga qarang.

Ilovalar tezkor tugma yoki menyudan ishga tushadi: terminal uchun `Super + Return`, brauzer uchun `Super + Shift + Return` va belgilangan hamma narsaning ro'yxati uchun `Super + K`.

Yagona doimiy UI elementi — [yuqori panel](09-the-top-bar.md), u avval menyu satri, tizim treyi va Notification Center siz uchun qilgan ishlarni qamrab oladi. Undagi deyarli har bir vidjet chap, o'ng va o'rta bosishda nimadir qiladi.

### Oynalar o'zlari joylashadi

Eng katta tafakkur o'zgarishi: siz oynalarni sudrab yurmaysiz yoki ekran yarmilariga yopishtirmaysiz. Oynani oching va u butun ekranni egallaydi. Ikkinchisini oching va ular ekranni bo'lishadi. Siz hech qachon oynani boshqasining ostidan sug'urib olmaysiz, chunki oynalar bir-birining ustiga chiqmaydi.

Suzuvchi oyna haqiqatan ham kerak bo'lganda, `Super + T` faol oynani plitkalashdan chiqaradi (va ortga qaytaradi). Lekin avval plitkalashga haqiqiy imkon bering. Bu — butun narsaning yuragi. [Oynalar va ish maydonlari](08-navigation.md) sizni bu orqali olib o'tadi.

Ish maydonlari tanish tuyuladi: ular macOS Spaces yoki Windows virtual ish stollari, faqat siz ulardan haqiqatan ham foydalanasiz, chunki `Super + 1/2/3/4` to'g'ridan-to'g'ri bittasiga sakraydi va `Super + Shift + 1/2/3/4` faol oynani o'sha yerga yuboradi. Animatsiya kechikishi yo'q, faqat bir zumda sakrashlar. Bu shuni anglatadiki, agar avval shunga o'rganib qolgan bo'lsangiz, sizga hatto bir nechta monitor ham kerak bo'lmasligi mumkin.

### Nusxa ko'chirish va joylashtirish shunchaki ishlaydi

Mac da sizda hamma joyda Cmd + C bor edi. Windows da sizda hamma joyda Ctrl + C bor edi, terminaldan tashqari, u yerda u dasturingizni o'ldiradi. Omarchy sizga `Super + C`, `Super + X` va `Super + V` ni beradi va ular hamma joyda, jumladan terminalda ham ishlaydi. Shell uchun alohida refleks o'rganish kerak emas.

Windows chilar: sizning Win + V almashish buferi tarixingiz `Super + Ctrl + V` da yashaydi va u matn bilan birga rasmlarni ham saqlaydi. [almashish buferi](11-unified-clipboard-history.md) ga qarang.

### Tarjima jadvali

| Siz qo'l cho'zadigan narsa | Omarchy da |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`, Omarchy menyusi |
| AirDrop | LocalSend, `Super + Ctrl + S` orqali. [ish stoli ilovalari](20-guis.md#localsend) ga qarang |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` yoki `Print Screen`. [skrinshotlar va yozib olish](14-screenshots-recording.md) ga qarang |
| Qo'ng'iroqda ekranni ulashish | Uni qo'ng'iroqdan boshlang, keyin ekran, oyna yoki hududni tanlang. [ekranni ulashish](14-screenshots-recording.md#sharing-your-screen-in-a-call) ga qarang |
| Printerlar va skanerlar | Ilovalar panjarasidagi _Print Settings_ (`Super + Alt + Space`). [printerni qanday qo'shaman?](51-faq.md#how-do-i-add-a-printer) ga qarang |
| Notification Center | `Super + Shift + Alt + ,` dagi bildirishnomalar tarixi |
| Time Machine (tizim uchun) | Har bir yangilanishda avtomatik [tizim snapshotlari](48-system-snapshots.md) |
| App Store / o'rnatuvchini yuklab olish | Menyudagi _Install_ yoki `omarchy pkg add`. [boshqa paketlar](17-other-packages.md) ga qarang |
| System Settings / Control Panel | Menyudagi _Setup_, u oddiy konfiguratsiya fayllarini tahrirlaydi. [dotfiles](44-dotfiles.md) ga qarang |
| Finder / File Explorer | Files, `Super + Shift + F` da. [ish stoli ilovalari](20-guis.md#files) ga qarang |
| Safari / Edge | Google Chrome `Super + Shift + Return` da; _Setup > Defaults > Browser_ ostida boshqasini tanlang. [brauzerlar](18-browsers.md) ga qarang |
| Preview / Photos | Rasmlar, video va musiqa uchun Omaview, PDF lar uchun Document Viewer. [ish stoli ilovalari](20-guis.md#omaview) ga qarang |
| TextEdit / Notepad | Plain, `Super + Shift + N` da; _Setup > Defaults > Editor_ ostida boshqasini tanlang |

### Ba'zi narsalar haqiqatan ham boshqacha

Ko'p sozlamalar siz bosib o'tadigan panellarda emas, tahrirlaydigan matn fayllarida yashaydi. Bu ibtidoiy tuyuladi, toki har bir o'zgartirishni ko'rish, keyingi mashinangizga ko'chirish va versiyalar nazoratiga qo'yish mumkinligini anglamaguningizcha. _Setup_ menyusi sizni to'g'ridan-to'g'ri to'g'ri faylga tashlaydi va tugatganingizda qayta ishga tushishi kerak bo'lgan narsani qayta ishga tushiradi.

Yangilanishlar bitta buyruq, _Update > Omarchy_ orqali keladi, u Omarchy ning o'zini va tizimdagi har bir paketni yangilaydi, avval snapshot oladi. Tasodifiy paytlarda sizni bezovta qiladigan ilova bo'yicha yangilagichlar yo'q. [yangilanishlar](47-updates.md) ga qarang.

Dasturiy ta'minot yuklab olingan o'rnatuvchilardan emas, paket menejeridan keladi. [boshqa paketlar](17-other-packages.md) ga qarang.

Va siz oynani yopganingizda, ilova haqiqatan ham chiqadi. Dastur oynasiz ishlashda davom etadigan macOS limbosi yo'q. `Super + W` (yoki agar siz shu barmoq xotirasi bilan kelgan bo'lsangiz, `Super + Q`) ketdi degani.

### Mac uskunasida

Omarchy Intel Mac larda yaxshi ishlaydi, M1, M2 va M3 Mac larda esa Omarchy for Apple Silicon bilan. [Mac qo'llab-quvvatlashi](05-mac-support.md) ga qarang. Va klaviatura sizga mehribon: Omarchy hech narsani qayta belgilamaydi va Linux Command tugmasini Super sifatida ko'radi, shuning uchun Super har doim Cmd bo'lgan joyda o'tiradi. Bosh barmog'ingiz ko'chishni sezmaydi.

### Unga ikki hafta bering

Instinktlar siz o'ylagandan tezroq o'tadi. [tezkor tugmalar](10-hotkeys.md) bobini bir marta ko'zdan kechiring va qachon bog'lanishni esdan chiqarsangiz, `Super + K` ni bosing. U sizga hammasini ko'rsatadi. Bu — siz haqiqatan ham yodlashingiz kerak bo'lgan yagona tezkor tugma.
