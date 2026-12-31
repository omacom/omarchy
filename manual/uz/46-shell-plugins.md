# Shell plaginlari

Omarchy ish stolida ko'rib turgan deyarli hamma narsa plagin hisoblanadi: yuqori panel va undagi har bir vidjet, undan tushadigan panellar, emojilarni tanlash vositasi va almashuv buferi menejeri kabi to'liq ekranli qatlamlar, Omarchy menyusining o'zi, qulflash ekrani hamda kechasi batareyangizni kuzatadigan va ekraningizni isitadigan fon xizmatlari. Ularning barchasi Quickshell asosida yaratilgan `omarchy-shell` nomli bitta uzoq ishlaydigan dastur ichida ishlaydi.

Bu siz uchun muhim, chunki bu ish stolining qismlarini Omarchy manba kodining bironta satriga tegmasdan o'chirib qo'yishingiz, ularni almashtirishingiz, boshqa odamlar yaratganlarini qo'shishingiz yoki o'zingiznikini yozishingiz mumkinligini anglatadi.

Ikki xil turi mavjud:

- **O'rnatilgan plaginlar** Omarchy bilan birga keladi va `$OMARCHY_PATH/shell/plugins/` ichida joylashgan. Ularning id lari hammasi `omarchy.` bilan boshlanadi, masalan `omarchy.clock`, `omarchy.network` va `omarchy.notifications`. Bu prefiks zaxira qilingan, shuning uchun boshqa hech kimning plagini uni da'vo qila olmaydi.
- **Uchinchi tomon plaginlari** — o'zingiz qo'shadigan barcha narsa, o'z tajribalaringiz yoki internetdan topgan biror narsangiz. Ular `~/.config/omarchy/plugins/` ichida joylashadi va o'rnatilganlarga qaraganda shell'ning cheklanganroq ko'rinishiga ega bo'ladi.

## Sizda nimalar borligini ko'rish

```
omarchy plugin list
```

Bu har bir plaginni uning id si, yoqilganligi, o'rnatilgan yoki uchinchi tomon ekanligi, turlari va ko'rsatiladigan nomi bilan birga chop etadi. Agar uni boshqa narsaga uzatayotgan bo'lsangiz, `--json` ni qo'shing.

## Ularni yoqish va o'chirish

Omarchy menyusidagi _Setup > Plugins_ dan foydalaning (`Super + Space`), unda Yoqish, O'chirish, Qo'shish, Klonlash va Olib tashlash mavjud bo'lib, ularning har birida faqat o'sha amal uchun mantiqan to'g'ri keladigan plaginlarni taklif qiladigan tanlagich bor. Yoki terminaldan:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Panelning o'zi o'chirish holatiga ega bo'lmagan plagindir. Har doim aynan bitta panel bo'ladi, shuning uchun uni boshqasini yoqish orqali almashtirasiz. Vidjetlar panelda qayerda joylashishi [yuqori panel](09-the-top-bar.md) da yoritilgan.

Omarchy ish stoli avtorizatsiya so'rovlari (Polkit) qulfdan chiqarilganingizni tasdiqlash uchun qulflash ekraniga muhtoj. Agar siz ishlaydigan o'rnini bosuvchisiz `omarchy.lock` ni o'chirib qo'ysangiz, ish stoli siz ish stolidan foydalanib turganingizda ham so'rovlarni ko'rsatmasdan rad etadi. `omarchy plugin enable omarchy.lock` ni ishga tushiring va amalni qayta urinib ko'ring. Bu terminalda `sudo` qanday ishlashini o'zgartirmaydi.

## Boshqa odam yaratgan plaginni qo'shish

[plugins.omarchy.org](https://plugins.omarchy.org) dan boshlang, bu Omarchy shell plaginlari uchun bozor. Uchinchi tomon plagini shunchaki ildizida `manifest.json` bo'lgan git repo hisoblanadi, shuning uchun siz uni uning URL manzili bilan, _Setup > Plugins > Add_ dan yoki terminaldan qo'shasiz:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

U biror narsa qilishdan oldin, sizga URL manzilini ko'rsatadi va tasdiqlashingizni so'raydi. Buni jiddiy qabul qiling: plagin — bu sizning ish stolingiz ichida ishlaydigan, foydalanuvchi hisobingiz yeta oladigan hamma narsaga ega bo'lgan, qum qutiga olinmagan kod. Omarchy o'zining autentifikatsiya xizmatlarini uchinchi tomon plaginining qo'li yetmaydigan joyda saqlaydi, lekin bu yagona devor. Faqat ishga tushirishga tayyor bo'lgan repolarni qo'shing va ularni yoqishdan oldin o'qib chiqing.

Plaginni qo'shish faqat fayllarni nusxalaydi. U reponi yuklab oladi, uning yaroqli plagin ekanligini tekshiradi, agar boshqa plagin allaqachon xuddi shu id ni da'vo qilgan bo'lsa rad etadi va uni `~/.config/omarchy/plugins/<id>/` ichiga ko'chiradi. U plagindan hech qachon hech narsa ishga tushirmaydi, hech qachon o'rnatish hukini bajarmaydi va hech qachon sudo so'ramaydi. `--enable` siz u sizdan uni hozir yoqishni xohlaysizmi deb so'raydi, siz yo'q deyishingiz va avval kodni o'qib chiqishingiz mumkin.

Panel vidjeti qayerda bo'lishini aytish uchun unga joylashuv bering: `--section tray`, `--index 2` yoki boshqa vidjetga nisbatan `--before`/`--after`. Bu uni so'ramasdan o'sha yerda yoqadi.

### Yangilash

```
omarchy plugin update acme.weather
omarchy plugin update
```

Id siz u git dan qo'shgan har bir plaginni yangilaydi. U qo'llashdan oldin sizga diff ni ko'rsatadi va mahalliy tahrirlarni yoki e'tiborga olinmagan fayllarni ustiga yozadigan yangilanishlarni rad etadi. U o'rnatilgan nusxani o'zgartirishdan oldin yangilanishni saqlanib qolgan har qanday mahalliy tahrirlar bilan birga tekshiradi. Agar tekshirish muvaffaqiyatsiz bo'lsa, o'rnatilgan versiya va mahalliy tahrirlar avvalgidek qoladi.

### Olib tashlash

```
omarchy plugin remove acme.weather
```

Olib tashlash avval plaginni o'chiradi, keyin agar u git dan kelgan bo'lsa uni o'chiradi (repo hali ham onlayn), yoki agar u simvolik havola bo'lsa uni uzadi. Git reposi bo'lmagan, qo'lda yasalgan plagin papkasi to'g'ridan-to'g'ri o'chirilish o'rniga plaginlar katalogi ichidagi vaqt belgisi qo'yilgan zaxiraga ko'chiriladi.

## O'zgartirish uchun o'rnatilgan plaginni klonlash

Bu mening eng sevimli qismim. Agar siz o'rnatilgan vidjet qanday ishlashini o'zgartirmoqchi bo'lsangiz, `$OMARCHY_PATH` ostidagi fayllarni tahrirlamang. Ular paketga tegishli va keyingi yangilanish ularning ustiga yozadi. Buning o'rniga uni klonlang:

```
omarchy plugin clone omarchy.clock
```

Bu butun plaginni `~/.config/omarchy/plugins/dhh.clock` ichiga nusxalaydi (mening emas, sizning foydalanuvchi nomingiz), uning nomini "Mening soatim" deb o'zgartiradi, yoqadi va shell ni o'rnatilgandan sizning nusxangizga o'tkazadi, mavjud panel vidjetining o'rni va sozlamalarini saqlab qoladi. Yangi katalogni darhol `$EDITOR` ingizda ochish uchun `--edit` qo'shing, menyuning _Setup > Plugins > Clone_ i siz uchun aynan shuni qiladi.

Foydalanuvchi nomi prefiksi kloningiz id sini sizniki qilib saqlaydi, shuning uchun uni ulashish boshqa hech kimnikiga to'qnash kelmaydi. `omarchy.clock` ga murojaat qilgan har qanday narsa kloningizga yo'naltiriladi, shuning uchun boshqa hech narsani yangilash kerak emas. Agar siz uni buzib qo'ysangiz, `omarchy plugin remove dhh.clock` o'rnatilganni qayta tiklaydi.

`~/.config/omarchy/plugins/` ostidagi istalgan joyda faylni saqlash plaginni avtomatik ravishda qayta yuklaydi, shuning uchun tahrirlovchini ochiq qoldirishingiz va o'zgarishlaringiz qo'llanishini kuzatishingiz mumkin.

## O'zingiznikini yozish

Plagin — bu `manifest.json` va bir oz QML bo'lgan katalog, Quickshell interfeyslari yoziladigan til. Manifest `schemaVersion: 1`, `id`, `name`, `version`, bir yoki bir nechta `kinds` va har bir tur uchun QML faylga ishora qiladigan `entryPoints` obyektini e'lon qiladi:

| Tur | Bu nima |
|------|------------|
| `bar-widget` | Faol panel biror bo'limga tashlay oladigan komponent |
| `panel` | Doimiy yoki chaqiriladigan suzuvchi oyna |
| `overlay` | To'liq ekranli qatlam |
| `menu` | Chaqiriladigan menyu yuzasi |
| `service` | UI siz boshsiz singleton |
| `bar` | O'rnatilganni almashtiradigan to'liq panel |

Plagin bir vaqtning o'zida bir nechta turni e'lon qilishi mumkin: media plagini ham `service`, ham `bar-widget` hisoblanadi. Panel vidjetlari ko'rsatiladigan nom, kategoriya, ixtiyoriy `defaultSection` va barda bittadan ko'p bo'lishi mantiqan to'g'ri keladimi-yo'qligini aytadigan `allowMultiple` bilan qo'shimcha `barWidget` blokini oladi. Ko'pchilik vidjetlar uni `false` deb belgilaydi; oraliq ajratuvchilar va indikatorlar uni `true` deb belgilaydi.

Hech narsani nashr qilishdan oldin, uni tekshiring:

```
omarchy plugin validate ./my-plugin
```

Bu shell yuklash vaqtida bajaradigan xuddi shu tekshiruvlarni ishga tushiradi: sxema versiyasi, majburiy maydonlar, zaxira qilinmagan id, xavfsiz nisbiy yo'llar bo'lgan va haqiqatan ham mavjud bo'lgan kirish nuqtalari, da'vo qilgan har bir turingiz uchun kirish nuqtasi va papka ichidagi hech qayerda simvolik havolalar yo'qligi.

Plagin ishlab chiqish uchun [shell ma'lumotnomasi](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) va [birinchi tomon plaginlar katalogi](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md) ga qarang.

### Uchinchi tomon plaginlari nima qila oladi va nima qila olmaydi

- Uchinchi tomon plagini to'g'ridan-to'g'ri autentifikatsiya xizmatlariga kirishsiz, o'z xizmati va hayot sikliga doiralangan interfeysni oladi. Vizual plaginlar hamon shell'ning QML sahnasini bo'lishadi va barcha plagin kodlari foydalanuvchi hisobingiz yeta oladigan hamma narsa bilan ishlaydi.
- O'rnatilgan plaginning kloni faqat asl nusxasiga kerak bo'lgan konfiguratsiya va UI chaqiruvlarini saqlaydi.
- O'rnini bosuvchi panel o'rnatilgan vidjetlarni ko'rsatishi mumkin, lekin o'z fon xizmatiga bog'liq uchinchi tomon vidjeti u yerda qisqartirilgan funksionallikka ega bo'lishi mumkin, chunki panelga boshqa plaginning jonli xizmatini so'rashga ruxsat berilmaydi. Agar bunday vidjetga uning hamroh xizmati kerak bo'lsa, o'rnatilgan `omarchy.bar` ga qayting.

### Yoqilgan holat qanday saqlanadi

Yoqilgan holat `~/.config/omarchy/shell.json` da yashaydi. Uchinchi tomon plagini aynan uning id si o'sha faylning biror joyida paydo bo'lganda yoqilgan hisoblanadi: panel joylashuvi yozuvi sifatida, `plugins[]` dagi yozuv sifatida yoki `bar.id` sifatida. Panel vidjetlari bo'lmagan o'rnatilgan plaginlar aksincha: ular sukut bo'yicha yoqilgan va faqat `disabledPlugins[]` da ro'yxatga olinish orqali o'chadi.

## Siznikini dunyo bilan ulashish

Yoqtirgan biror narsangizni yaratganingizdan so'ng, uni ommaviy git repo ga joylashtiring. Butun tarqatish mexanizmi ana shu: har kim keyin sizning URL manzilingizga qarshi `omarchy plugin add` ni ishga tushirib, uni soniyalarda ishga tushirishi mumkin.

Odamlar uni haqiqatan ham topishiga yordam berish uchun uni [plugins.omarchy.org](https://plugins.omarchy.org) da ro'yxatga oling. Bu, shuningdek, siz yozmoqchi bo'lgan vidjetni kimdir allaqachon yaratganmi-yo'qmi deb qiziqqaningizda qaraydigan birinchi joy. Boshlashdan oldin uni ko'rib chiqing!
