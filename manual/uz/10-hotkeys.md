# Tezkor tugmalar

Bu — Omarchy o'rnatadigan barcha tezkor tugmalar bo'yicha ma'lumotnoma. Uni yodlab olish shart emas: `Super + K` ekranda asosiy tezkor tugmalarni ko'rsatadi (`Super + Alt + K` — Tmux tugmalari uchun va `Super + Ctrl + K` — Herdr tugmalari uchun). Agar endi boshlayotgan bo'lsangiz, avval [oynalar va ish maydonlari](08-navigation.md) ni o'qing.

Super — PC klaviaturasidagi Windows tugmasi, Mac klaviaturasida esa Command tugmasi.

## Tezkor tugmalar qanday tartibga solingan

Har bir tezkor tugma modifikatorlari bilan belgilanadigan tekislikda joylashadi va har bir tekislikning o'z vazifasi bor. Tezkor tugmalar bir-biri bilan chalkashib ketmasligining sababi ham shunda va odatda biror narsa qayerda joylashganini taxmin qila olasiz.

| Tekislik | U yerda nimalar joylashadi | Misollar |
| --- | --- | --- |
| `Super + key` | Tizim: oynalar, ish maydonlari, maketlar va asosiy menyular | `Super + Space` Omarchy menyusi, `Super + W` oynani yopish, `Super + F` to'liq ekran |
| `Super + Shift + key` | Ilovalar | `Super + Shift + B` brauzer, `Super + Shift + E` elektron pochta, `Super + Shift + N` muharrir |
| `Super + Ctrl + key` | Panellar va tizim menyulari | `Super + Ctrl + A` audio, `Super + Ctrl + N` tarmoq, `Super + Ctrl + C` suratga olish menyusi |
| `Super + Ctrl + Alt + key` | Tezkor amallar va xabarnomalar | `Super + Ctrl + Alt + T` vaqtni ko'rsatish, `Super + Ctrl + Alt + B` batareya, `Super + Ctrl + Alt + C` skrinshot |

Tezkor tugmaga `Alt` qo'shish sizga xuddi shu narsaning variantini beradi, hech qachon aloqasiz boshqa narsani emas:

- `Super + Shift + B` brauzerni ochadi; `Super + Shift + Alt + B` maxfiy oynani ochadi
- `Super + Shift + E` elektron pochtani ochadi; `Super + Shift + Alt + E` yangisini boshlaydi
- `Super + F` to'liq ekranga o'tadi; `Super + Alt + F` to'liq kenglikka o'tadi
- `Super + Ctrl + C` suratga olish menyusini ochadi; `Super + Ctrl + Alt + C` menyuni o'tkazib yuboradi va skrinshot oladi

Yangi tezkor tugma qo'shayotganda:

1. U nima qilishiga qarab tekislikni tanlang, keyin tugmani tanlang.
2. Joy bo'shatish uchun mavjud tezkor tugmani ko'chirmang. To'g'ri tekislikda bo'sh tugmani toping.
3. `Alt` ni faqat usiz bo'lgan tezkor tugmaning varianti uchun ishlating.

Bir nechta tezkor tugma qulay bo'lgani uchun bu qoidalarni buzadi. Strelka yoki `Tab` bilan `Shift` ilovani ochish o'rniga ko'chiradi yoki teskari yo'nalishda harakatlanadi, `Print`, media tugmalari, `Alt + Tab` va `Ctrl + Alt + Del` esa hamma joyda qanday ishlasa, shunday ishlaydi. Bular istisnolar, nusxa olish uchun naqshlar emas.

Agar standart variant sizga mos kelmasa (masalan, Windows dagi kabi skrinshotlar uchun `Super + Shift + S` ni xohlasangiz), uni Omarchy menyusida _Setup > Keyboard > Keybindings_ ostida qayta bog'lang.

## Navigatsiya

Bular bo'yicha batafsil ma'lumot uchun [oynalar va ish maydonlari](08-navigation.md) ga qarang.

### Menyular va yordam

| Tezkor tugma | Funksiya |
| --- | --- |
| `Super + Space` | Omarchy menyusi (ilovalar va qolgan hamma narsa) |
| `Super + Alt + Space` | Ilovalar panjarasi |
| `Super + Escape` | Tizim menyusi (kutish rejimi, qayta ishga tushirish va hokazo) |
| `Super + Ctrl + L` | Kompyuterni qulflash |
| `Super + K` | Barcha tezkor tugmalarni ko'rsatish |
| `Super + Alt + K` | tmux tezkor tugmalarini ko'rsatish |
| `Super + Ctrl + K` | herdr tezkor tugmalarini ko'rsatish |
| `Super + I` | Kiritish tilini almashtirish (bir nechta maket yoki kiritish usuli bo'lganda) |
| `Super + Shift + I` | Kiritish tilini orqaga almashtirish |

### Oynalar va fokus

| Tezkor tugma | Funksiya |
| --- | --- |
| `Super + W` or `Super + Q` | Oynani yopish |
| `Ctrl + Alt + Del` | Barcha oynalarni yopish |
| `Super + M` | Oynani dokka kichraytirish |
| `Super + T` | Oynani plitka/suzuvchi rejimlar orasida almashtirish |
| `Super + J` | Oyna holatini almashtirish (gorizontal/vertikal) |
| `Super + O` | Chiqib turuvchi oynani sticky'n'floating rejimiga o'tkazishni almashtirish |
| `Super + F` | To'liq ekranga o'tish |
| `Super + Alt + F` | To'liq kenglikka o'tish |
| `Super + Ctrl + F` | Oyna ichida to'liq ekranga o'tish |
| `Super + Arrow` | Fokusni strelka yo'nalishidagi oynaga ko'chirish, ekranning chetida o'sha tomondagi monitor­ga o'tish |
| `Super + Shift + Arrow` | Oynani strelka yo'nalishidagi boshqa oyna bilan almashtirish, shu jumladan o'sha tomondagi monitordagi oyna bilan ham |
| `Super + Left Mouse` | Oynani sudrab yurish |
| `Super + Right Mouse` | Oyna o'lchamini o'zgartirish |
| `Alt + Tab` | Faol ish maydonidagi oynalar orasida oldinga aylanish |
| `Alt + Shift + Tab` | Faol ish maydonidagi oynalar orasida orqaga aylanish |

### Maketlar

| Tezkor tugma | Funksiya |
| --- | --- |
| `Super + L` | dwindle, floating va scrolling maketlari orasida aylanish |
| `Super + Alt + L` | Maketlar orasida teskari tartibda aylanish |

### Ish maydonlari

| Tezkor tugma | Funksiya |
| --- | --- |
| `Super + 1…9/0` | Fokusdagi monitorda muayyan ish maydoniga o'tish (0 — bu 10) |
| `Super + Tab` | Fokusdagi monitorda keyingi ish maydoniga o'tish |
| `Super + Shift + Tab` | Fokusdagi monitorda oldingi ish maydoniga o'tish |
| `Super + Ctrl + Tab` | Fokusdagi monitorda avvalgi ish maydoniga o'tish |
| `Super + Shift + 1…9/0` | Oynani fokusdagi monitordagi ish maydoniga ko'chirish |
| `Super + Shift + Alt + 1…9/0` | Oynani fokusdagi monitordagi ish maydoniga ortidan bormasdan ko'chirish |
| `Super + Scroll Wheel` | Fokusdagi monitorda ish maydonlari orasida aylantirish |
| `Super + S` | To'liq scratchpad ni almashtirish |
| `Super + Alt + S` | Oynani to'liq scratchpad ga ko'chirish |
| `Super + the key above Tab` (grave on US layouts) | Quake konsolini almashtirish |
| `Super + Shift + the key above Tab` (grave on US layouts) | Oynani Quake konsoliga ko'chirish |

Sensorli panelda uch va to'rt barmoqli surishlar ish maydonlarini almashtiradi, oynalarni ko'chiradi hamda menyu va Quake konsolini ochadi; imo-ishoralar uchun [klaviatura, sichqoncha va trekpad](35-keyboard-mouse-trackpad.md) ga qarang.

### Monitorlar va masshtab

| Tezkor tugma | Funksiya |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Oynani o'sha yo'nalishdagi monitorga ko'chirish |
| `Super + Shift + Alt + Arrows` | Ish maydonini o'sha yo'nalishdagi monitorga ko'chirish |
| `Ctrl + Alt + Tab`| Monitorlar orasida fokusni oldinga aylantirish |
| `Ctrl + Alt + Shift + Tab`| Monitorlar orasida fokusni orqaga aylantirish |
| `Super + /` | Monitor masshtablash variantlari bo'ylab oldinga qadam tashlash |
| `Super + Alt + /` | Monitor masshtablash variantlari bo'ylab orqaga qadam tashlash |
| `Super + Ctrl + Z` | Ekranni yaqinlashtirish (ko'proq yaqinlashtirish uchun takrorlang) |
| `Super + Ctrl + Alt + Z` | Ekranni to'liq uzoqlashtirish |

### Oynalar o'lchamini o'zgartirish

| Tezkor tugma | Funksiya |
| --- | --- |
| `Super + Minus` | Oynani chapga kengaytirish |
| `Super + Equal` | Oynani chapga qisqartirish |
| `Super + Shift + Minus` | Oynani yuqoriga qisqartirish |
| `Super + Shift + Equal` | Oynani pastga kengaytirish |
| `Super + Alt + Minus/Equal` | Xuddi shu o'lcham o'zgartirish kichikroq qadamlarda |
| `Super + Ctrl + Minus/Equal` | Xuddi shu o'lcham o'zgartirish kattaroq qadamlarda |
| `Super + Alt + Home` | Oyna kengligini saqlash |
| `Super + Home` | Saqlangan oyna kengligini tiklash |

O'lcham o'zgartirish 0 ning o'ng tomonidagi ikkita tugmadan foydalanadi, klaviaturangizda ularga nima yozilganidan qat'i nazar: AQSh klaviaturalarida `-` va `=`, Daniya va Shvetsiya klaviaturalarida `+` va `´`, Norvegiya klaviaturasida `+` va `\`, Nemis klaviaturasida `ß` va `´`, Ispan klaviaturasida `'` va `¡`, Yapon (JIS) klaviaturasida esa `-` va `^`. `Super + K` ularni klaviaturangizda yozilganidek ro'yxatlaydi. JIS da `Super + ^` — bu `Super + Equal`, `Super + Shift + -` esa (u `=` ni yozadi) `Super + Shift + Minus` dir. Monitor masshtabi va parollar menejeri `/` dan foydalanadi; `/` ni faqat Shift bilan yozadigan tartiblarda, aksariyat Yevropa tartiblarida bo'lgani kabi, ular o'rniga o'ng Shift ning chap tomonidagi tugmadan foydalanadi (Daniya va Nemis tartiblarida `-`).

### Oyna guruhlari

| Tezkor tugma | Funksiya |
| --- | --- |
| `Super + G` | Oynalarni guruhlashni almashtirish |
| `Super + Alt + G` | Oynani guruhdan chiqarish |
| `Super + Alt + Tab` | Guruhdagi oynalar orasida aylanish |
| `Super + Alt + Shift + Tab` | Guruhdagi oynalar orasida orqaga aylanish |
| `Super + Alt + Scroll Wheel` | Guruhdagi oynalar orasida aylanish |
| `Super + Alt + 1/2/3/4/5` | Guruhdagi muayyan oynaga o'tish |
| `Super + Alt + Arrow` | Oynani strelka yo'nalishi bo'yicha guruhga ko'chirish, shu jumladan o'sha tomondagi monitordagi oynani ham |
| `Super + Ctrl + Left/Right` | Plitka guruhi ichidagi oynalar orasida harakatlanish |

## Tizim boshqaruvlari

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Audio paneli    |
| `Super + Ctrl + B`           | Bluetooth paneli    |
| `Super + Ctrl + N`           | Wi-Fi/tarmoq paneli    |
| `Super + Ctrl + D`           | Displey paneli    |
| `Super + Ctrl + P`           | Quvvat paneli    |
| `Super + Ctrl + X`           | Agentlar paneli    |
| `Super + Ctrl + Alt + D`           | Kalendar paneli    |
| `Super + Ctrl + Alt + E`           | Jahon soati paneli    |
| `Super + Ctrl + 1-9`           | Panel panelini pozitsiyasi bo'yicha almashtirish    |
| `Super + Ctrl + S` | Ulashish menyusi (LocalSend orqali) |
| `Super + Ctrl + C` | Suratga olish menyusi (skrinshot, yozib olish, rang tanlagich) |
| `Super + Ctrl + O` | Menyuni almashtirish |
| `Super + Ctrl + H` | Uskuna menyusi |
| `Super + Ctrl + E` | Emoji tanlagich |
| `Super + Ctrl + .` | Mediani transkodlash |
| `Super + Shift + Ctrl + A` | Standart agentingizni ishga tushirish |
| `Power` key | Tizim menyusi |
| `Super + Shift + Copilot` key | Omarchy menyusi |

## Sozlashlar

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Ekran yorqinligini maksimumga chiqarish |
| `Shift + Brightness Down` | Ekran yorqinligini minimumga tushirish |
| `Alt + Brightness Up/Down` | Yorqinlikni aniq 1% ga o'zgartirish |
| `Alt + Volume Up/Down` | Ovoz balandligini aniq 1% ga o'zgartirish |
| `Keyboard Brightness Up/Down` | Klaviatura yoritgichini yorqinroq/xiraroq qilish |
| `Keyboard Backlight` | Klaviatura yoritgichi darajalari orasida aylanish |
| `Ctrl + Brightness Up/Down` | O'z tugmalari bo'lmagan klaviaturalarda klaviatura yoritgichini yorqinroq/xiraroq qilish |
| `Mic Mute` | Mikrofonni o'chirish |
| `Shift + Mute` | Audio chiqishini almashtirish |
| `Touchpad Toggle` | Sensorli panelni yoqish yoki o'chirish |
| `Display` key | Ish maydoni maketi orasida aylanish |
| `Alt + Play` | Keyingi trek |
| `Alt + Shift + Play` | Oldingi trek |

## Ilovalarni ishga tushirish

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux terminali |
| `Super + Ctrl + Return` | Herdr (agent menejeri) |
| `Super + Shift + Return` or `Super + Shift + B`  | Brauzer    |
| `Super + Shift + Alt + B`           | Brauzer (maxfiy/inkognito)    |
| `Super + Shift + F`           | Fayl menejeri    |
| `Super + Shift + Alt + F`           | Terminalning cwd sidagi fayl menejeri    |
| `Super + Shift + M`           | Musiqa (Spotify)    |
| `Super + Shift + Alt + M`           | Musiqa (cliamp)    |
| `Super + Shift + /`           | Parollar menejeri (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulyator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, o'rnatilgandan keyin)    |
| `Super + Shift + T`           | Faollik (btop)    |
| `Super + Shift + N`           | Muharrir (Plain, yoki siz tanlagan standart)  |
| `Super + Shift + C`           | Kalendar ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Elektron pochta ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Yangi elektron pochta ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Xabar almashish (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Xabar almashish (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Xabar almashish (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Yozish (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (yangi post) |
| `Super + Shift + Y`           | YouTube |

Tezkor tugmalarni _Setup > Keyboard > Keybindings_ ostida o'zgartiring yoki qo'shing.

Xitoy nashrida, Xitoyning materik qismida ishlamaydigan xizmatlar uchun tezkor tugmalar ularning mahalliy muqobillariga o'tadi: `Super + Shift + A` DeepSeek ni ochadi, `Super + Shift + Alt + A` Qwen ni, `Super + Shift + Y` Bilibili ni, `Super + Shift + S` Amap ni va `Super + Shift + X` Weibo ni ochadi. Spotify, Signal, HEY, WhatsApp, Google Messages va Google Photos tezkor tugmalari u yerda bog'lanmagan holda qoldiriladi.

## Universal almashuv buferi

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` ni qo'llab-quvvatlaydigan ilovalarda hammasini tanlash    |
| `Super + C`           | Nusxalash    |
| `Super + X`           | Kesish (terminalda emas)    |
| `Super + V`           | Qo'yish    |
| `Super + Ctrl + V`           | Almashuv buferi menejeri    |

Bular hamma joyda, shu jumladan terminalda ham ishlaydi. [almashuv buferi](11-unified-clipboard-history.md) ga qarang.

## Suratga olish

| Tezkor tugma              | Funksiya                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skrinshot                      |
| `Super + Ctrl + Alt + C`            | Skrinshot (xuddi shu surat, Print Screen tugmasi bo'lmagan klaviaturalar uchun) |
| `Super + Ctrl + C` | Suratga olish menyusi |
| `Alt + Print Screen`            | Ekranni yozib olish                     |
| `Super + Shift + Ctrl + Alt + C` | Audiosiz ekranni yozib olish, menyuni o'tkazib yuborib (to'xtatish uchun yana bosing) |
| `Super + Print Screen` | Rang tanlagich |
| `Super + Ctrl + Print Screen` | Matnni ajratib almashuv buferiga olish |
| `Super + Alt + [` | Yozib olish paytida veb-kamera qoplamasini kichraytirish |
| `Super + Alt + ]` | Yozib olish paytida veb-kamera qoplamasini kattalashtirish |
| `Alt + Shift + L` | Veb-ilova yoki brauzerdan joriy URL ni nusxalash |
| `Alt + Shift + D` | Joriy sahifadagi videoni `~/Videos` ga yuklab olish |
| `Alt + Space` | Diktovkani boshlash/to'xtatish (_Setup > Defaults > Dictation_ talab qilinadi) |
| `Right Alt` | Diktovka uchun bosib turish (_Setup > Defaults > Dictation_ talab qilinadi) |

Ekran yozuvlarida tezkor tugma avval qaysi audioni xohlashingizni so'raydi, keyin yozib olishni boshlaydi. To'xtatish uchun uni yana bosing. Batafsil ma'lumot uchun [skrinshotlar va yozib olish](14-screenshots-recording.md) ga qarang.

Barcha suratga olish variantlariga Omarchy menyusida (`Super + Space`) _Trigger > Capture_ ostida ham kirish mumkin.

## Bildirishnomalar

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Super + ,` | Eng so'nggi bildirishnoma bo'yicha amal qilish: uni ochish yoki uning yagona tugmasini bosish, variantlaridan tanlash yoki hech biri bo'lmasa uni rad etish  |
| `Super + Shift + ,` | Barcha bildirishnomalarni rad etish |
| `Super + Ctrl + ,` | Bildirishnomalarni klaviatura bilan boshqarish  |
| `Super + Alt + ,` | Eng so'nggi bildirishnomani rad etish  |
| `Super + Shift + Alt + ,` | Bildirishnomalar tarixini ochish  |
| `Super + Ctrl + Alt + ,` | Bildirishnomalarni jim qilishni almashtirish  |

## Uslub

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Yangi mavzuni tanlash (shuningdek `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Mavzu fonini tanlash (shuningdek `Super + Ctrl + Space`) |
| `Super + Backspace` | Oynada shaffoflikni almashtirish |
| `Super + Ctrl + Backspace` | Bitta oyna uchun kvadrat nisbatni almashtirish |

Omarchy menyusida _Install > Style > Background_ orqali o'zingizning fon rasmlaringizni qo'shing.

Barcha uslub variantlariga Omarchy menyusida (`Super + Space`) _Appearance_ ostida ham kirish mumkin.

## Almashtirgichlar

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Bo'sh turganda qulflashni almashtirish |
| `Super + Ctrl + Delete` | Noutbuk displeyini yoqish/o'chirishni almashtirish |
| `Super + Ctrl + Alt + Delete` | Noutbuk displeyini aks ettirishni almashtirish |
| `Super + Shift + Space` | Yuqori panelni almashtirish  |
| `Shift + Play` | Keyingi media manbasiga o'tish |
| `Super + Shift + Backspace` | Oyna bo'shliqlarini almashtirish |
| `Super + Ctrl + Alt + F` | To'liq ekran ish stolini almashtirish (yuqori panel + oyna bo'shliqlari) |

## Eslatmalar

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Eslatma o'rnatish  |
| `Super + Ctrl + Alt + R` | Barcha eslatmalarni ko'rish  |
| `Super + Ctrl + Shift + R` | Barcha eslatmalarni tozalash  |

## Xabarnomalar

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Vaqtni bildirishnoma sifatida ko'rsatish  |
| `Super + Ctrl + Alt + B` | Batareyani bildirishnoma sifatida ko'rsatish  |
| `Super + Ctrl + Alt + W` | Ob-havoni bildirishnoma sifatida ko'rsatishni almashtirish  |

## Tmux

Aksariyat Tmux tezkor tugmalari prefiks tugmasidan boshlanadi: uni bosing, qo'yib yuboring, keyin keyingi tugmani bosing. Prefiks — `Ctrl + Space` (`Ctrl + B` ham ishlaydi). Bu tezkor tugmalarni `~/.config/tmux/tmux.conf` da o'zgartirishingiz mumkin. Tmux nima ekanligi uchun [terminal](25-terminal.md#tmux) ga qarang.

### Panellar

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Prefix + v` | Panelni yoniga bo'lish (vertikal) |
| `Prefix + h` | Panelni pastiga bo'lish (gorizontal) |
| `Prefix + x` | Panelni tugatish |
| `Prefix + z` | Panel masshtabini almashtirish (to'liq ekran) |
| `Alt + Return` | Panelni pastiga bo'lish (prefikssiz) |
| `Alt + Shift + Return` | Panelni yoniga bo'lish (prefikssiz) |
| `Alt + Escape` | Panelni tugatish (prefikssiz) |
| `Ctrl + Alt + Arrows` | Panellar orasida harakatlanish |
| `Ctrl + Alt + Shift + Arrows` | Panellar o'lchamini o'zgartirish |

### Oynalar

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Prefix + c` | Yangi oyna |
| `Prefix + k` | Oynani tugatish |
| `Prefix + r` | Oyna nomini o'zgartirish |
| `Alt + 1-9` | Muayyan oynaga o'tish |
| `Alt + Arrow Left/Right` | Oynalar orasida harakatlanish |
| `Alt + Shift + Arrow Left/Right` | Oynani chapga/o'ngga ko'chirish |

### Sessiyalar

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Prefix + C` | Yangi sessiya |
| `Prefix + K` | Sessiyani tugatish |
| `Prefix + R` | Sessiya nomini o'zgartirish |
| `Prefix + N` | Keyingi sessiya |
| `Prefix + P` | Oldingi sessiya |
| `Alt + Arrow Up/Down` | Sessiyalar orasida harakatlanish |
| `Prefix + s` | Sessiyalarni ro'yxatlash |
| `Prefix + d` | Sessiyadan uzilish |

### Nusxalash rejimi (vi uslubida)

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Prefix + [` | Nusxalash rejimiga kirish |
| `v` | Tanlashni boshlash (nusxalash rejimida) |
| `y` | Tanlovni nusxalash (nusxalash rejimida) |

### Umumiy

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguratsiyani qayta yuklash |
| `Prefix + ?` | Tmux tezkor tugmalarini ko'rsatish |
| `Prefix + :` | Buyruq satri |

### Tmux maket funksiyalari

Bu funksiyalar Tmux sessiyasi ichida ishga tushirilishi kerak. Har biri qanday ko'rinishi uchun [Tmux maket funksiyalari](25-terminal.md#tmux-layout-functions) ga qarang.

| Buyruq | Funksiya |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Muharrir, AI va terminal bilan dasturchilar maketini yaratish |
| `tdlm <ai> [<second_ai>]` | Har bir pastki katalog uchun dasturchilar maketini yaratish |
| `tds` | Muharrir, diff kuzatuvchisi, terminal va opencode bilan dasturchilar kvadratini yaratish |
| `tsl <count> <command>` | Ko'p panelli swarm maketini yaratish |

## Ghostty Terminal

Ghostty — Omarchy menyusida _Install > Terminal_ yordamida o'rnatishingiz mumkin bo'lgan [terminallar](25-terminal.md) dan biri.

| Tezkor tugma                  | Funksiya              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Pastda yangi bo'linish |
| `Ctrl + Shift + O` | Yonida yangi bo'linish |
| `Ctrl + Alt + Arrows` | Bo'linishlar orasida harakatlanish |
| `Super + Ctrl + Shift + Arrows` | Bo'linish o'lchamini 10 qatorga o'zgartirish |
| `Super + Ctrl + Shift + Alt + Arrows` | Bo'linish o'lchamini 100 qatorga o'zgartirish |
| `Ctrl + Shift + T` | Yangi yorliq  |
| `Ctrl + Shift + Arrows` | Yorliqlar orasida harakatlanish |
| `Alt + Numbers` | Muayyan yorliqqa o'tish |
| `Shift + Pg Up/Down` | Tarixni aylantirish |
| `Ctrl + Left mouse` | Havolani brauzerda ochish |

## Fayl menejeri

| Tezkor tugma              | Funksiya                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Yo'lga o'tish                     |
| `Space`               | Faylni oldindan ko'rish (strelkalar bilan navigatsiya) |
| `Alt + Up`       | Ota papkaga yuqoriga o'tish        |

## Neovim (lazyvim bilan)

### Navigatsiya

| Tezkor tugma                   | Funksiya                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Buyruq variantlarini ko'rsatish            |
| `Space Space`              | Faylni noaniq qidiruv orqali ochish      |
| `Space E`                  | Yon panelni almashtirish                  |
| `Space G G`                | git boshqaruvlarini ko'rsatish               |
| `Space S G`                | Fayl mazmunini qidirish             |
| `Ctrl + W W`               | Yon panel va muharrir orasida sakrash |
| `Ctrl + Left/right arrow`  | Yon panel o'lchamini o'zgartirish          |
| `Shift + H`                      | Chap fayl yorlig'iga o'tish             |
| `Shift + L`                      | O'ng fayl yorlig'iga o'tish            |
| `Space B D`                | Fayl yorlig'ini yopish                  |

### Yon panelda bo'lganda

| Tezkor tugma                   | Funksiya                        |
| ------------------------ | ------------------------------- |
| `A`                        | Ota katalogda yangi fayl qo'shish      |
| `Shift + A`                | Ota katalogda yangi pastki katalog qo'shish    |
| `D`                        | Belgilangan fayl/katalogni o'chirish     |
| `M`                        | Belgilangan fayl/katalogni ko'chirish       |
| `R`                        | Belgilangan fayl/katalog nomini o'zgartirish     |
| `?`                        | Barcha buyruqlar uchun yordamni ko'rsatish      |

[LazyVim tomonidan sozlangan barcha Neovim tezkor tugmalarini ko'ring](https://www.lazyvim.org/keymaps).

## Tezkor emojilar

To'liq emoji tanlagichni ko'rsatish uchun `Super + Ctrl + E` dan foydalanishingiz mumkin, u tanlovingizni to'g'ridan-to'g'ri siz turgan ilovaga yozadi, yoki ushbu tezkor kirish variantlaridan foydalanishingiz mumkin. `Shift + CapsLock` ni bosing, qo'yib yuboring, keyin keyingi ikkita tugmani yozing.

| Tezkor tugma       | EM | Ishora       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | tabassum      |
| `Shift + CapsLock M C` | 😂 | yig'lash        |
| `Shift + CapsLock M L` | 😍 | sevgi       |
| `Shift + CapsLock M V` | ✌️ | g'alaba    |
| `Shift + CapsLock M H` | ❤️ | yurak      |
| `Shift + CapsLock M Y` | 👍 | ha        |
| `Shift + CapsLock M N` | 👎 | yo'q         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | tilak       |
| `Shift + CapsLock M R` | 🤘 | rok       |
| `Shift + CapsLock M K` | 😘 | o'pich       |
| `Shift + CapsLock M E` | 🙄 | ko'z aylantirish    |
| `Shift + CapsLock M I` | 😉 | ko'z qisish       |
| `Shift + CapsLock M P` | 🙏 | duo |
| `Shift + CapsLock M D` | 🤤 | so'lak oqishi      |
| `Shift + CapsLock M M` | 💰 | pul      |
| `Shift + CapsLock M X` | 🎉 | bayram |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | tost      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | salomlashish |
| `Shift + CapsLock M A` |💪 | qo'l |
| `Shift + CapsLock M B` |🤯 | portlash |

## Tezkor to'ldirishlar

| Tezkor tugma       | To'ldirish       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (uzun tire)   |
| `Shift + CapsLock Space N` | Ismingiz (o'rnatishda kiritilganidek)  |
| `Shift + CapsLock Space E` | Elektron pochtangiz (o'rnatishda kiritilganidek)  |

`~/.XCompose` ni tahrirlash orqali o'zingiznikilarni ko'proq qo'shishingiz mumkin, keyin o'zgarishlar qabul qilinishi uchun terminalda `omarchy restart xcompose` ni ishga tushiring.
