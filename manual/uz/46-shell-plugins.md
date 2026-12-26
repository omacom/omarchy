# Qobiq plaginlari

Omarchy ish stolida ko'radigan deyarli hamma narsa plagindir: yuqori panel va undagi har bir vidjet, undan tushadigan panellar, emoji tanlagich va almashish buferi menejeri kabi to'liq ekranli qatlamlar, Omarchy menyusining o'zi, qulflash ekrani hamda batareyangizni kuzatadigan va kechasi ekraningizni isitadigan fon xizmatlari. Ularning barchasi Quickshell asosida yaratilgan `omarchy-shell` deb nomlangan bitta uzoq ishlaydigan dastur ichida ishlaydi.

Bu siz uchun muhim, chunki bu ish stolining qismlarini o'chirib qo'yishingiz, ularni almashtirishingiz, boshqalar yaratganlarini qo'shishingiz yoki Omarchy manba kodining bironta satriga tegmasdan o'zingiznikini yozishingiz mumkinligini anglatadi.

Ikki xil turi bor:

- **O'rnatilgan plaginlar** Omarchy bilan birga keladi va `$OMARCHY_PATH/shell/plugins/` ichida joylashadi. Ularning id'lari hammasi `omarchy.` bilan boshlanadi, masalan, `omarchy.clock`, `omarchy.network` va `omarchy.notifications`. Bu prefiks zaxiralangan, shuning uchun boshqa hech kimning plagini uni da'vo qila olmaydi.
- **Uchinchi tomon plaginlari** — bu o'zingiz qo'shgan har qanday narsa, o'z tajribalaringiz yoki internetdan topgan biror narsangiz. Ular `~/.config/omarchy/plugins/` ichida joylashadi va o'rnatilganlarga qaraganda qobiqqa nisbatan cheklanganroq ko'rinishga ega bo'ladi.

## Nimangiz borligini ko'rish

```
omarchy plugin list
```

Bu har bir plaginni uning id'si, yoqilgan yoki yoqilmaganligi, o'rnatilgan yoki uchinchi tomon ekanligi, turlari va ko'rsatiladigan nomi bilan birga chop etadi. Agar uni boshqa narsaga uzatayotgan bo'lsangiz, `--json` qo'shing.

## Ularni yoqish va o'chirish

Omarchy menyusidagi _Sozlash > Plaginlar_ (`Super + Space`) dan foydalaning, unda Yoqish, O'chirish, Qo'shish, Klonlash va Olib tashlash mavjud bo'lib, ularning har birida faqat shu amal uchun mantiqiy bo'lgan plaginlarni taklif qiladigan tanlagich bor. Yoki terminaldan:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Panelning o'zi o'chirish holatiga ega bo'lmagan plagindir. Har doim aynan bitta panel bo'ladi, shuning uchun uni boshqasini yoqish orqali almashtirasiz. Vidjetlarning panelda qayerda joylashishi [yuqori panel](09-the-top-bar.md) da yoritilgan.

Omarchy'ning ish stoli avtorizatsiya so'rovlari (Polkit) qulfdan chiqarilganingizni tasdiqlash uchun qulflash ekraniga muhtoj. Agar siz ishlaydigan o'rnini bosuvchisiz `omarchy.lock` ni o'chirib qo'ysangiz, ish stoli siz ish stolidan foydalanib turganingizda ham so'rovni ko'rsatmasdan so'rovlarni rad etadi. `omarchy plugin enable omarchy.lock` ni ishga tushiring va amalni qayta urinib ko'ring. Bu terminalda `sudo` qanday ishlashini o'zgartirmaydi.

## Boshqa birov yaratgan plaginni qo'shish

[plugins.omarchy.org](https://plugins.omarchy.org) dan boshlang, bu Omarchy qobiq plaginlari uchun bozor. Uchinchi tomon plagini shunchaki ildizida `manifest.json` bo'lgan git repozitoriysidir, shuning uchun siz uni URL manzili bilan, _Sozlash > Plaginlar > Qo'shish_ yoki terminaldan qo'shasiz:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

U biror narsa qilishdan oldin sizga URL manzilini ko'rsatadi va tasdiqlashingizni so'raydi. Buni jiddiy qabul qiling: plagin — bu sizning ish stolingiz ichida ishlaydigan, foydalanuvchi hisobingiz yeta oladigan hamma narsaga ega izolyatsiya qilinmagan kod. Omarchy o'zining autentifikatsiya xizmatlarini uchinchi tomon plagini eta olmaydigan joyda saqlaydi, lekin bu yagona devor. Faqat ishga tushirishga tayyor bo'lgan repozitoriylarni qo'shing va ularni yoqishdan oldin o'qib chiqing.

Plaginni qo'shish faqat fayllarni nusxalaydi. U repozitoriyni yuklab oladi, uning haqiqiy plagin ekanligini tekshiradi, agar boshqa plagin allaqachon xuddi shu id'ni da'vo qilgan bo'lsa rad etadi va uni `~/.config/omarchy/plugins/<id>/` ichiga ko'chiradi. U hech qachon plagindan hech narsa ishga tushirmaydi, hech qachon o'rnatish hook'ini bajarmaydi va hech qachon sudo so'ramaydi. `--enable` siz u hozir yoqilishini xohlaysizmi deb so'raydi, va siz yo'q deyishingiz va avval kodni o'qib chiqishingiz mumkin.

Panel vidjeti qayerda turishini aytish uchun unga joylashuv bering: `--section tray`, `--index 2` yoki boshqa vidjetdan `--before`/`--after`. Bu uni so'ramasdan o'sha yerda yoqadi.

### Yangilash

```
omarchy plugin update acme.weather
omarchy plugin update
```

Id bo'lmasa, u git'dan qo'shgan har bir plaginni yangilaydi. U qo'llashdan oldin sizga diff'ni ko'rsatadi, agar sizda u fast-forward qilib o'ta olmaydigan mahalliy o'zgarishlar bo'lsa yangilashni rad etadi va yangi versiya tekshiruvdan o'ta olmasa orqaga qaytaradi.

### Olib tashlash

```
omarchy plugin remove acme.weather
```

Olib tashlash avval plaginni o'chiradi, keyin agar u git'dan kelgan bo'lsa uni o'chiradi (repozitoriy hali ham onlayn), yoki agar u symlink bo'lsa uning bog'lanishini uzadi. Git repozitoriyisiga ega bo'lmagan qo'lda yaratilgan plagin papkasi to'g'ridan-to'g'ri o'chirilmasdan, o'rniga plaginlar katalogi ichidagi vaqt belgisi qo'yilgan zaxira nusxaga ko'chiriladi.

## O'zgartirish uchun o'rnatilganini klonlash

Bu mening eng sevimli qismim. Agar siz o'rnatilgan vidjet qanday ishlashini o'zgartirmoqchi bo'lsangiz, `$OMARCHY_PATH` ostidagi fayllarni tahrirlamang. Ular paketga tegishli va keyingi yangilanish ularni ustiga yozib yuboradi. Buning o'rniga uni klonlang:

```
omarchy plugin clone omarchy.clock
```

Bu butun plaginni `~/.config/omarchy/plugins/dhh.clock` (meniki emas, sizning foydalanuvchi nomingiz) ichiga nusxalaydi, uning nomini "Mening soatim" deb o'zgartiradi, uni yoqadi va qobiqni o'rnatilgandan sizning nusxangizga o'tkazadi, mavjud panel vidjetining pozitsiyasi va sozlamalarini saqlab qoladi. Yangi katalogni darhol `$EDITOR` ingizda ochish uchun `--edit` qo'shing, menyuning _Sozlash > Plaginlar > Klonlash_ i siz uchun aynan shuni qiladi.

Foydalanuvchi nomi prefiksi kloningiz id'sini sizniki qilib saqlaydi, shuning uchun uni ulashish boshqa hech kimnikiga to'qnashmaydi. `omarchy.clock` ga ishora qilgan har qanday narsa kloningizga yo'naltiriladi, shuning uchun boshqa hech narsani yangilash kerak emas. Va agar siz uni buzib qo'ysangiz, `omarchy plugin remove dhh.clock` o'rnatilganini qaytaradi.

`~/.config/omarchy/plugins/` ostidagi istalgan joyda faylni saqlash plaginni avtomatik ravishda qayta yuklaydi, shuning uchun siz muharrirni ochiq qoldirib, o'zgarishlaringiz qanday qo'llanilishini tomosha qilishingiz mumkin.

## O'zingiznikini yozish

Plagin — bu `manifest.json` va bir oz QML, Quickshell interfeyslari yoziladigan til, bo'lgan katalog. Manifest `schemaVersion: 1`, `id`, `name`, `version`, bir yoki bir nechta `kinds` hamda har bir tur uchun QML faylga ishora qiluvchi `entryPoints` obyektini e'lon qiladi:

| Tur | Bu nima |
|------|------------|
| `bar-widget` | Faol panel bir bo'limga tashlay oladigan komponent |
| `panel` | Doimiy yoki chaqiriladigan suzuvchi oyna |
| `overlay` | To'liq ekranli qatlam |
| `menu` | Chaqiriladigan menyu yuzasi |
| `service` | UI'siz boshqarilmaydigan singleton |
| `bar` | O'rnatilganini almashtiradigan to'liq panel |

Plagin bir vaqtning o'zida bir nechta turni e'lon qilishi mumkin: media plagini ham `service`, ham `bar-widget` dir. Panel vidjetlari ko'rsatiladigan nom, toifa, ixtiyoriy `defaultSection` hamda panelda bittadan ko'p bo'lishi mantiqiymi yoki yo'qligini aytadigan `allowMultiple` bilan qo'shimcha `barWidget` blokini oladi. Ko'pchilik vidjetlar uni `false` qilib belgilaydi; oraliq ajratuvchilar va indikatorlar uni `true` qilib belgilaydi.

Hech narsani nashr qilishdan oldin uni tekshiring:

```
omarchy plugin validate ./my-plugin
```

Bu qobiq yuklash vaqtida bajaradigan xuddi shu tekshiruvlarni amalga oshiradi: sxema versiyasi, majburiy maydonlar, zaxira qilinmagan id, xavfsiz nisbiy yo'llar bo'lgan va haqiqatan ham mavjud bo'lgan kirish nuqtalari, siz da'vo qilgan har bir tur uchun kirish nuqtasi hamda papka ichida hech qayerda symlink'lar yo'qligi.

Plagin ishlab chiqish uchun [qobiq ma'lumotnomasi](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) va [birinchi tomon plaginlari katalogi](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md) ga qarang.

### Uchinchi tomon plaginlari nima qila oladi va nima qila olmaydi

- Uchinchi tomon plagini autentifikatsiya xizmatlariga to'g'ridan-to'g'ri kirishsiz, o'z xizmati va hayot sikliga mo'ljallangan interfeysni oladi. Vizual plaginlar hamon qobiqning QML sahnasini baham ko'radi va barcha plagin kodi foydalanuvchi hisobingiz yeta oladigan hamma narsa bilan ishlaydi.
- O'rnatilganining kloni faqat asl nusxaga kerak bo'lgan konfiguratsiya va UI chaqiruvlarini saqlaydi.
- O'rnini bosuvchi panel o'rnatilgan vidjetlarni ko'rsatishi mumkin, lekin o'z fon xizmatiga bog'liq uchinchi tomon vidjeti u yerda qisqartirilgan funksionallikka ega bo'lishi mumkin, chunki panelga boshqa plaginning jonli xizmatini so'rashga ruxsat berilmaydi. Agar bunday vidjetga hamroh xizmati kerak bo'lsa, o'rnatilgan `omarchy.bar` ga qayting.

### Yoqilgan holat qanday saqlanadi

Yoqilgan holat `~/.config/omarchy/shell.json` da saqlanadi. Uchinchi tomon plagini uning id'si shu faylning biror joyida paydo bo'lganda aynan yoqilgan bo'ladi: panel joylashuvi yozuvi sifatida, `plugins[]` dagi yozuv sifatida yoki `bar.id` sifatida. Panel vidjetlari bo'lmagan o'rnatilgan plaginlar aksincha: ular sukut bo'yicha yoqilgan va faqat `disabledPlugins[]` da ro'yxatga olinish orqali o'chadi.

## O'zingiznikini dunyo bilan ulashish

Yoqtirgan narsangizni yaratganingizdan so'ng, uni ommaviy git repozitoriyiga joylashtiring. Butun tarqatish mexanizmi shundan iborat: har kim keyin sizning URL manzilingizga nisbatan `omarchy plugin add` ni ishga tushirishi va uni soniyalarda ishga tushirishi mumkin.

Odamlarga uni haqiqatan ham topishga yordam berish uchun uni [plugins.omarchy.org](https://plugins.omarchy.org) da ro'yxatga kiriting. Bu, shuningdek, siz yozmoqchi bo'lgan vidjetni kimdir allaqachon yaratganmi deb o'ylayotganingizda birinchi qaraydigan joy. Boshlashdan oldin uni ko'rib chiqing!
