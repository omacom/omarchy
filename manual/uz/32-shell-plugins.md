# Shell plaginlari

Omarchy ish stoli `omarchy-shell` deb ataladigan yagona uzoq yashovchi Quickshell jarayoni sifatida ishlaydi, va ekranda ko'radigan deyarli hamma narsangiz uning ichidagi plagindir. Panel — plagin. Undan tushadigan panellar ham, emoji tanlagich va bufer menejeri kabi to'liq ekranli qoplamalar ham, Omarchy menyusining o'zi ham, qulflash ekrani ham, polkit dialogi ham, va batareyangizni kuzatadigan hamda tunda ekraningizni ilitadigan interfeyssiz xizmatlar ham shunday.

Bu shunchaki amalga oshirish tafsiloti emas. Bu ish stolining qismlarini Omarchy manba kodining bironta satriga tegmasdan o'chirishingiz, almashtirishingiz yoki o'zingiznikini yozishingiz mumkinligini anglatadi.

Birinchi tomon plaginlari Omarchy bilan birga keladi va `$OMARCHY_PATH/shell/plugins/` ichida joylashadi. O'zingiz qo'shadigan har qanday narsa — o'z tajribalaringiz yoki GitHub'da topgan narsangiz — `~/.config/omarchy/plugins/` ichida joylashadi. Ikkalasi ham ishga tushishda bir xil tarzda aniqlanadi, lekin o'rnatilganlari ishonchli shell interfeyslarini oladi, uchinchi tomon plaginlari esa o'z xizmati va hayot sikliga cheklangan, cheklangan interfeysni oladi. O'rnatilganlarning klonlari faqat asl xatti-harakat uchun kerak bo'lgan manbaga xos konfiguratsiya va UI chaqiruvlarini saqlaydi.

## Nimalaringiz borligini ko'rish

```
omarchy plugin list
```

Bu har bir aniqlangan plaginni uning id'si, yoqilgan-yoqilmaganligi, birinchi tomon yoki uchinchi tomon ekanligi, uning turlari va ko'rsatiladigan nomi bilan chop etadi. Agar uni boshqa narsaga uzatayotgan bo'lsangiz, `--json` qo'shing.

Plagin id'lari nomlar fazosiga ajratilgan. O'rnatilganlarning barchasi `omarchy.` bilan boshlanadi — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — va bu nomlar fazosi band qilingan, shuning uchun uchinchi tomon plagni uni hech qachon da'vo qila olmaydi.

## Ularni yoqish va o'chirish

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Yoki menyudan foydalaning: _Sozlash > Plaginlar_ da Yoqish, O'chirish, Qo'shish, Klonlash va Olib tashlash bor, ularning har birida faqat shu amal uchun mantiqiy bo'lgan plaginlarni taklif qiladigan tanlagich mavjud.

Yoqilgan holat `~/.config/omarchy/shell.json` da saqlanadi, va qoida ikki turdagi plagin uchun biroz farq qiladi. Uchinchi tomon plagni uning id'si shu faylning biror joyida — panel tartibi yozuvi sifatida, `plugins[]` dagi yozuv sifatida yoki `bar.id` sifatida — paydo bo'lgandagina aniq yoqilgan bo'ladi. Panel vidjetlari bo'lmagan birinchi tomon plaginlari buning aksicha: ular sukut bo'yicha yoqilgan bo'ladi va faqat `disabledPlugins[]` da ro'yxatga olingandagina o'chadi.

To'liq panel plaginida umuman o'chirilgan holat yo'q. Har doim aynan bitta panel bo'ladi, shuning uchun uni boshqasini yoqish orqali almashtirasiz. Panel vidjetlarini joylashtirish [yuqori panel](05-the-top-bar.md) da yoritilgan.

## Git'dan plagin qo'shish

Uchinchi tomon plagni shunchaki ildizida `manifest.json` bo'lgan git repo.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Hech narsa qilishdan oldin, u sizga plaginlar uzoq yashovchi shell jarayoningiz ichida ixtiyoriy, izolyatsiya qilinmagan kod sifatida ishlashini ochiq aytadi, sizga URL'ni ko'rsatadi va tasdiqlashingizni so'raydi. Buni jiddiy qabul qiling. Uchinchi tomon plagin interfeysi autentifikatsiya xizmatlarini bevosita ochmaydi, va almashtiruvchi panel sozlangan autentifikatsiyasiz UI uchun faqat cheklangan imkoniyatlarni oladi. Vizual plaginlar hali ham shell'ning QML sahnasini baham ko'radi va oddiy ota obyektlarni aylanib chiqishi mumkin, shu bilan birga barcha plagin kodi foydalanuvchi hisobingiz yeta oladigan hamma narsa bilan ishlaydi. Autentifikatsiya holati ushbu xizmatlarni yetish mumkin bo'lgan host obyektlar grafidan tashqarida ushlab turish orqali alohida himoyalanadi. Faqat ishga tushirishga tayyor bo'lgan repolarni qo'shing, va ularni yoqishdan oldin o'qib chiqing.

Almashtiruvchi panel o'rnatilgan vidjetlarni ko'rsatishi mumkin, lekin xizmatga tayanadigan uchinchi tomon vidjetlari u yerda qisqartirilgan funksionallikka ega bo'lishi mumkin, chunki panelga boshqa plaginning jonli xizmat obyektini so'rashga ruxsat berilmaydi. Agar bunday vidjetga uning hamroh xizmati kerak bo'lsa, o'rnatilgan `omarchy.bar` ga qayting.

Keyin u reponi oraliq katalogga klonlaydi, manifestni tekshiradi, agar boshqa plagin allaqachon shu id'ni da'vo qilgan bo'lsa o'rnatishni rad etadi, va uni `~/.config/omarchy/plugins/<id>/` ga ko'chiradi. `--enable` siz u sizdan uni hozir yoqishni xohlaysizmi, deb so'raydi, va siz yo'q deyishingiz va avval kodni o'qib chiqishingiz mumkin. Panel vidjeti qayerga borishini aytish uchun unga joylashuv bering — `--section tray`, `--index 2`, yoki boshqa vidjetdan `--before`/`--after` — bu uni to'g'ridan-to'g'ri o'sha yerda yoqadi, hech qanday savollarsiz. U plagindan hech qachon hech narsa ishga tushirmaydi, hech qachon o'rnatish hukini bajarmaydi va hech qachon sudo so'ramaydi — u fayllarni klonlaydi, manifestni tekshiradi va IPC orqali bir bitni o'zgartiradi.

Yangilash — shu checkout'ning fast-forward pull'i:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Id'siz u sizdagi git tomonidan boshqariladigan har bir plaginni yangilaydi. U qo'llashdan oldin sizga diff'ni ko'rsatadi, agar fast-forward bilan o'tib bo'lmaydigan mahalliy o'zgarishlaringiz bo'lsa yangilashni rad etadi, va agar yangi tahrir tekshiruvdan o'ta olmasa orqaga qaytaradi.

```
omarchy plugin remove acme.weather
```

Olib tashlash avval plaginni o'chiradi, keyin agar u git checkout bo'lsa uni o'chiradi (repo hali ham upstream'da) yoki agar u symlink bo'lsa uni uzadi. Git reposi bo'lmagan qo'lda yasalgan plagin papkasi to'g'ridan-to'g'ri o'chirilish o'rniga plaginlar katalogi ichidagi vaqt belgisi qo'yilgan zaxiraga ko'chiriladi.

## O'rnatilganni o'zgartirish uchun klonlash

Bu mening eng sevimli qismim. Agar o'rnatilgan vidjet qanday ishlashini o'zgartirmoqchi bo'lsangiz, `$OMARCHY_PATH` ostidagi fayllarni tahrirlamang — ular paketga tegishli va keyingi yangilanish ularni ustiga yozib yuboradi. Buning o'rniga uni klonlang:

```
omarchy plugin clone omarchy.clock
```

Bu butun plaginni `~/.config/omarchy/plugins/dhh.clock` ga ko'chiradi (sizning foydalanuvchi nomingiz, menikimas), uni "Mening Soatim" deb qayta nomlaydi, yoqadi va shell'ni o'rnatilgandan sizning nusxangizga o'tkazadi — mavjud panel vidjetining o'rni va sozlamalarini saqlab qolgan holda. Yangi katalogni darhol `$EDITOR` ingizda ochish uchun `--edit` qo'shing, menyuning _Sozlash > Plaginlar > Plaginni Klonlash_ bandi siz uchun aynan shuni qiladi.

Foydalanuvchi nomi prefiksi kloningiz id'sini sizniki qilib saqlaydi, shuning uchun uni ulashish boshqa hech kimnikiga to'qnashmaydi. Asl o'rnatilgan id'ga qilingan chaqiruvlar kloningizga yo'naltiriladi, shuning uchun `omarchy.clock` ga murojaat qilgan hech narsani yangilash shart emas. Va agar uni buzib qo'ysangiz, `omarchy plugin remove dhh.clock` o'rnatilganni qaytaradi.

`~/.config/omarchy/plugins/` ostidagi istalgan joyda faylni saqlash plagin kodini avtomatik qayta yuklaydi, shuning uchun muharrirni ochiq qoldirib, o'zgarishlaringiz qo'llanishini kuzatishingiz mumkin.

## O'zingiznikini yozish

Plagin — `manifest.json` va biroz QML'ga ega katalog. Manifest `schemaVersion: 1`, `id`, `name`, `version`, bir yoki bir nechta `kinds` va har bir tur uchun QML faylga ishora qiladigan `entryPoints` obyektini e'lon qiladi:

| Tur | U nima |
|------|------------|
| `bar-widget` | Faol panel bo'limga tashlashi mumkin bo'lgan komponent |
| `panel` | Doimiy yoki chaqiriladigan suzuvchi oyna |
| `overlay` | To'liq ekranli qoplama |
| `menu` | Chaqiriladigan menyu yuzasi |
| `service` | UI'siz interfeyssiz yagona obyekt |
| `bar` | O'rnatilganni almashtiradigan to'liq panel |

Plagin bir vaqtning o'zida bir nechta turni e'lon qilishi mumkin — media plagni ham `service`, ham `bar-widget` dir. Panel vidjetlari ko'rsatiladigan nom, toifa, ixtiyoriy `defaultSection` va panelda bittadan ko'p bo'lishi mantiqiy yoki yo'qligini aytadigan `allowMultiple` ga ega qo'shimcha `barWidget` blokini oladi. Ko'pchilik vidjetlar uni `false` ga o'rnatadi; oraliq ajratuvchilar va indikatorlar uni `true` ga o'rnatadi.

Hech narsani e'lon qilishdan oldin, uni tekshiring:

```
omarchy plugin validate ./my-plugin
```

Bu shell yuklash vaqtida qiladigan tekshiruvlarning aynan o'zini ishga tushiradi: sxema versiyasi, majburiy maydonlar, band qilinmagan id, xavfsiz nisbiy yo'llar bo'lgan va haqiqatan mavjud kirish nuqtalari, da'vo qilgan har bir turingiz uchun kirish nuqtasi, va papka ichidagi hech qayerda symlink'lar yo'qligi.

Plagin ishlab chiqish uchun [shell ma'lumotnomasi](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) va [birinchi tomon plaginlari katalogi](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md) ga qarang.

## O'zingiznikini dunyo bilan ulashish

Yoqtirgan narsangizni yasaganingizdan so'ng, uni ommaviy git repoga joylashtiring. Butun tarqatish mexanizmi aynan shu — keyin har kim sizning URL'ingizga qarshi `omarchy plugin add` ni ishga tushirib, uni soniyalar ichida ishlatishi mumkin.

Odamlarga uni haqiqatan topishga yordam berish uchun uni [plugins.omarchy.org](https://plugins.omarchy.org) da ro'yxatga oling. Bu Omarchy shell plaginlari uchun bozor, va siz yozmoqchi bo'lgan vidjetni kimdir allaqachon yasaganmi, deb o'ylayotganingizda qarash kerak bo'lgan birinchi joy. Boshlashdan oldin uni ko'rib chiqing!
