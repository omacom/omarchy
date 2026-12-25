# Shell plaginlari

Omarchy ish stolida ko‘radigan deyarli hamma narsa plagin: yuqori panel va undagi har bir vidjet, undan tushadigan panellar, emoji tanlagich va bufer menejeri kabi to‘liq ekranli qatlamlar, Omarchy menyusining o‘zi, qulf ekrani hamda batareyangizni kuzatib turadigan va tunda ekraningizni isitadigan fon xizmatlari. Ularning barchasi Quickshell asosida qurilgan `omarchy-shell` deb nomlangan bitta uzoq ishlaydigan dastur ichida ishlaydi.

Bu siz uchun muhim, chunki bu sizga Omarchy manba kodining bironta ham satriga tegmasdan ish stolining qismlarini o‘chirib qo‘yish, ularni almashtirish, boshqalar yaratganlarini qo‘shish yoki o‘zingiznikini yozish imkonini beradi.

Ularning ikki turi bor:

- **O‘rnatilgan plaginlar** Omarchy bilan birga keladi va `$OMARCHY_PATH/shell/plugins/` ichida joylashgan. Ularning barchasining id si `omarchy.` bilan boshlanadi, masalan `omarchy.clock`, `omarchy.network` va `omarchy.notifications`. Bu prefiks band qilingan, shuning uchun boshqa hech kimning plagini unga da’vo qila olmaydi.
- **Uchinchi tomon plaginlari** — bu siz o‘zingiz qo‘shadigan har qanday narsa, o‘z tajribalaringiz yoki internetdan topgan biror narsangiz. Ular `~/.config/omarchy/plugins/` ichida joylashadi va o‘rnatilganlariga qaraganda shell'ning cheklanganroq ko‘rinishiga ega bo‘ladi.

## Sizda nimalar borligini ko‘rish

```
omarchy plugin list
```

Bu har bir plaginni uning id si, yoqilgan-yoqilmaganligi, o‘rnatilgan yoki uchinchi tomon ekanligi, turlari va ko‘rsatiladigan nomi bilan birga chop etadi. Agar uni boshqa biror narsaga uzatayotgan bo‘lsangiz, `--json` ni qo‘shing.

## Ularni yoqish va o‘chirish

Omarchy menyusidagi (`Super + Space`) _Setup > Plugins_ dan foydalaning, unda Enable, Disable, Add, Clone va Remove mavjud bo‘lib, ularning har birida faqat shu amal uchun mantiqan to‘g‘ri keladigan plaginlarni taklif qiladigan tanlagich bor. Yoki terminaldan:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Panelning o‘zi o‘chirish holatiga ega bo‘lmagan plagin. Har doim aynan bitta panel bo‘ladi, shuning uchun siz uni boshqa birini yoqish orqali almashtirasiz. Vidjetlar panelda qayerda joylashishi [yuqori panel](09-the-top-bar.md) da yoritilgan.

## Boshqa birov yaratgan plaginni qo‘shish

[plugins.omarchy.org](https://plugins.omarchy.org) dan boshlang, bu Omarchy shell plaginlari uchun bozor. Uchinchi tomon plagini shunchaki ildizida `manifest.json` bo‘lgan git repozitoriysidir, shuning uchun siz uni _Setup > Plugins > Add_ orqali yoki terminaldan uning URL manzili bilan qo‘shasiz:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

U biror narsa qilishdan oldin sizga URL manzilini ko‘rsatadi va tasdiqlashingizni so‘raydi. Bunga jiddiy yondashing: plagin — bu sizning ish stolingiz ichida, foydalanuvchi hisobingiz yeta oladigan hamma narsa bilan ishlaydigan izolyatsiya qilinmagan kod. Omarchy o‘zining autentifikatsiya xizmatlarini uchinchi tomon plagini eta olmaydigan joyda saqlaydi, lekin bu yagona devor. Faqat ishga tushirishga tayyor bo‘lgan repozitoriylarnigina qo‘shing va ularni yoqishdan oldin o‘qib chiqing.

Plagin qo‘shish faqat fayllarni nusxalaydi. U repozitoriyni yuklab oladi, uning yaroqli plagin ekanligini tekshiradi, agar boshqa plagin allaqachon xuddi shu id ga da’vo qilgan bo‘lsa rad etadi va uni `~/.config/omarchy/plugins/<id>/` ichiga ko‘chiradi. U hech qachon plagindan biror narsani ishga tushirmaydi, hech qachon o‘rnatish hukini bajarmaydi va hech qachon sudo so‘ramaydi. `--enable` siz u hozir uni yoqishni xohlaysizmi deb so‘raydi, siz esa yo‘q deyishingiz va avval borib kodni o‘qib chiqishingiz mumkin.

Panel vidjeti qayerga borishini aytish uchun unga joylashuv bering: `--section tray`, `--index 2` yoki boshqa vidjetdan `--before`/`--after`. Bu uni so‘ramasdan o‘sha joyning o‘zida yoqadi.

### Yangilash

```
omarchy plugin update acme.weather
omarchy plugin update
```

Id siz u git dan qo‘shgan har bir plaginni yangilaydi. U qo‘llashdan oldin sizga diff ni ko‘rsatadi, agar sizda u fast-forward qilib o‘ta olmaydigan lokal o‘zgarishlar bo‘lsa yangilashni rad etadi va agar yangi versiya tekshiruvdan o‘ta olmasa orqaga qaytaradi.

### Olib tashlash

```
omarchy plugin remove acme.weather
```

Olib tashlash avval plaginni o‘chiradi, keyin agar u git dan kelgan bo‘lsa uni o‘chirib tashlaydi (repozitoriy hali ham onlayn), agar u symlink bo‘lsa uning bog‘lanishini uzadi. Git repozitoriysi bo‘lmagan qo‘lda yaratilgan plagin papkasi batamom o‘chirib tashlanish o‘rniga plaginlar katalogi ichidagi vaqt belgisi qo‘yilgan zaxira nusxaga ko‘chiriladi.

## O‘zgartirish uchun o‘rnatilgan plaginni klonlash

Bu mening eng sevimli qismim. Agar o‘rnatilgan vidjet qanday ishlashini o‘zgartirmoqchi bo‘lsangiz, `$OMARCHY_PATH` ostidagi fayllarni tahrirlamang. Ular paketga tegishli va keyingi yangilanish ularning ustiga yozib yuboradi. Buning o‘rniga uni klonlang:

```
omarchy plugin clone omarchy.clock
```

Bu butun plaginni `~/.config/omarchy/plugins/dhh.clock` ga nusxalaydi (mening emas, sizning foydalanuvchi nomingiz), uning nomini "Mening soatim" deb o‘zgartiradi, uni yoqadi va mavjud panel vidjetining o‘rni va sozlamalarini saqlab qolgan holda shell ni o‘rnatilganidan sizning nusxangizga o‘tkazadi. Yangi katalogni darhol `$EDITOR` ingizda ochish uchun `--edit` ni qo‘shing, menyuning _Setup > Plugins > Clone_ i siz uchun aynan shuni qiladi.

Foydalanuvchi nomi prefiksi kloningizning id sini sizniki qilib saqlaydi, shuning uchun uni ulashish boshqa hech kimnikiga to‘qnash kelmaydi. `omarchy.clock` ga murojaat qilgan har qanday narsa kloningizga yo‘naltiriladi, shuning uchun boshqa hech narsani yangilash kerak emas. Va agar siz uni chalkashtirib yuborsangiz, `omarchy plugin remove dhh.clock` o‘rnatilganini qaytarib qo‘yadi.

`~/.config/omarchy/plugins/` ostidagi istalgan joyda faylni saqlash plaginni avtomatik ravishda qayta yuklaydi, shuning uchun siz muharrirni ochiq qoldirib, o‘zgarishlaringiz qanday kuchga kirishini kuzatishingiz mumkin.

## O‘zingiznikini yozish

Plagin — bu `manifest.json` va bir oz QML ga ega katalog, QML — Quickshell interfeyslari yoziladigan til. Manifest `schemaVersion: 1`, `id`, `name`, `version`, bir yoki bir nechta `kinds` va har bir tur uchun QML fayliga ishora qiluvchi `entryPoints` obyektini e’lon qiladi:

| Tur | Bu nima |
|------|------------|
| `bar-widget` | Faol panel bo‘limga tashlay oladigan komponent |
| `panel` | Doimiy yoki chaqiriladigan suzuvchi oyna |
| `overlay` | To‘liq ekranli qatlam |
| `menu` | Chaqiriladigan menyu yuzasi |
| `service` | UI ga ega bo‘lmagan boshsiz singleton |
| `bar` | O‘rnatilganini almashtiradigan to‘liq panel |

Plagin bir vaqtning o‘zida bir nechta turni e’lon qilishi mumkin: media plagini ham `service`, ham `bar-widget` dir. Panel vidjetlari ko‘rsatiladigan nom, toifa, ixtiyoriy `defaultSection` va panelda bittadan ko‘p bo‘lishi mantiqan to‘g‘rimi yoki yo‘qligini aytadigan `allowMultiple` ga ega qo‘shimcha `barWidget` blokini oladi. Ko‘pchilik vidjetlar uni `false` qilib belgilaydi; ajratkichlar va indikatorlar uni `true` qilib belgilaydi.

Biror narsani e’lon qilishdan oldin uni tekshiring:

```
omarchy plugin validate ./my-plugin
```

Bu shell yuklanish vaqtida bajaradigan xuddi o‘sha tekshiruvlarni ishga tushiradi: sxema versiyasi, majburiy maydonlar, band qilinmagan id, xavfsiz nisbiy yo‘llar bo‘lgan va haqiqatan ham mavjud bo‘lgan kirish nuqtalari, siz da’vo qilgan har bir tur uchun kirish nuqtasi va papka ichidagi hech qayerda symlink lar yo‘qligi.

Plagin ishlab chiqish uchun [shell ma’lumotnomasi](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) va [birinchi tomon plaginlari katalogi](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md) ga qarang.

### Uchinchi tomon plaginlari nimalarni qila oladi va nimalarni qila olmaydi

- Uchinchi tomon plagini autentifikatsiya xizmatlariga to‘g‘ridan-to‘g‘ri kirishsiz, o‘z xizmati va hayot sikli bilan chegaralangan interfeysni oladi. Vizual plaginlar hanuz shell ning QML sahnasini baham ko‘radi va barcha plagin kodi foydalanuvchi hisobingiz yeta oladigan hamma narsa bilan ishlaydi.
- O‘rnatilgan plaginning kloni faqat uning asl nusxasiga kerak bo‘lgan konfiguratsiya va UI chaqiruvlarini saqlab qoladi.
- Almashtiruvchi panel o‘rnatilgan vidjetlarni ko‘rsatishi mumkin, lekin o‘z fon xizmatiga bog‘liq bo‘lgan uchinchi tomon vidjeti u yerda qisqartirilgan funksionallikka ega bo‘lishi mumkin, chunki panelga boshqa plaginning jonli xizmatini so‘rashga ruxsat berilmagan. Agar shunday vidjetga uning hamroh xizmati kerak bo‘lsa, o‘rnatilgan `omarchy.bar` ga qayting.

### Yoqilgan holat qanday saqlanadi

Yoqilgan holat `~/.config/omarchy/shell.json` da yashaydi. Uchinchi tomon plagini aynan uning id si o‘sha faylning biror joyida paydo bo‘lganda yoqilgan hisoblanadi: panel tartibi yozuvi sifatida, `plugins[]` dagi yozuv sifatida yoki `bar.id` sifatida. Panel vidjetlari bo‘lmagan o‘rnatilgan plaginlarda buning aksi: ular sukut bo‘yicha yoqilgan va faqat `disabledPlugins[]` da ro‘yxatga olinish orqali o‘chadi.

## O‘zingiznikini dunyo bilan ulashish

Sizga yoqadigan biror narsa yaratganingizdan so‘ng, uni ommaviy git repozitoriyga joylashtiring. Butun tarqatish mexanizmi mana shu: shundan so‘ng har kim sizning URL manzilingizga qarshi `omarchy plugin add` ni ishga tushirishi va uni soniyalar ichida ishlatishi mumkin.

Odamlar uni haqiqatan ham topishiga yordam berish uchun uni [plugins.omarchy.org](https://plugins.omarchy.org) da ro‘yxatga kiriting. Bu, shuningdek, siz yozmoqchi bo‘lgan vidjetni kimdir allaqachon yaratganmi yoki yo‘qligini bilmoqchi bo‘lganingizda qaraydigan birinchi joy. Boshlashdan oldin uni ko‘rib chiqing!
