# Tezkor tugmalar

Bu — Omarchy sozlaydigan har bir tezkor tugma bo‘yicha ma’lumotnoma. Uni yodlab olish shart emas: `Super + K` ekranda barcha asosiy tezkor tugmalarni ko‘rsatadi (`Super + Alt + K` Tmux tugmalari uchun va `Super + Ctrl + K` Herdr tugmalari uchun). Agar endi boshlayotgan bo‘lsangiz, avval [oynalar va ish maydonlari](08-navigation.md) ni o‘qing.

Super — PC klaviaturasidagi Windows tugmasi, Mac klaviaturasidagi esa Command tugmasidir.

## Tezkor tugmalar qanday joylashgan

Har bir tezkor tugma o‘z modifikatorlari bilan belgilanadigan qatlamda joylashgan va har bir qatlamning bitta vazifasi bor. Tezkor tugmalarning bir-biri bilan aralashib ketmasligi shu bilan ta’minlanadi va bu odatda biror narsa qayerda ekanini taxmin qila olishingizni anglatadi.

| Qatlam | U yerda nimalar joylashgan | Misollar |
| --- | --- | --- |
| `Super + key` | Tizim: oynalar, ish maydonlari, joylashuvlar va asosiy menyular | `Super + Space` Omarchy menyusi, `Super + W` oynani yopish, `Super + F` to‘liq ekran |
| `Super + Shift + key` | Ilovalar | `Super + Shift + B` brauzer, `Super + Shift + E` elektron pochta, `Super + Shift + N` muharrir |
| `Super + Ctrl + key` | Panellar va tizim menyulari | `Super + Ctrl + A` audio, `Super + Ctrl + N` tarmoq, `Super + Ctrl + C` tasvirga olish menyusi |
| `Super + Ctrl + Alt + key` | Tezkor amallar va xabarnomalar | `Super + Ctrl + Alt + T` vaqtni ko‘rsatish, `Super + Ctrl + Alt + B` batareya, `Super + Ctrl + Alt + C` skrinshot |

Tezkor tugmaga `Alt` qo‘shish sizga xuddi shu narsaning variantini beradi, hech qachon aloqasiz narsani emas:

- `Super + Shift + B` brauzerni ochadi; `Super + Shift + Alt + B` maxfiy oynani ochadi
- `Super + Shift + E` elektron pochtani ochadi; `Super + Shift + Alt + E` yangisini boshlaydi
- `Super + F` to‘liq ekranga o‘tadi; `Super + Alt + F` to‘liq kenglikka o‘tadi
- `Super + Ctrl + C` tasvirga olish menyusini ochadi; `Super + Ctrl + Alt + C` menyuni o‘tkazib yuboradi va skrinshot oladi

Yangi tezkor tugma qo‘shayotganda:

1. U nima qilishiga qarab qatlamni tanlang, keyin tugmani tanlang.
2. Joy bo‘shatish uchun mavjud tezkor tugmani ko‘chirmang. To‘g‘ri qatlamda bo‘sh tugmani toping.
3. `Alt` ni faqat usiz bo‘lgan tezkor tugmaning varianti uchun ishlating.

Bir nechta tezkor tugma qulay bo‘lgani uchun bu qoidalarni buzadi. Strelka yoki `Tab` bilan `Shift` ilova ochish o‘rniga ko‘chiradi yoki teskari yo‘nalishda bajaradi, `Print`, media tugmalari, `Alt + Tab` va `Ctrl + Alt + Del` esa hamma joyda qanday ishlasa, shunday ishlaydi. Bular istisnolar, ko‘chirish uchun namuna emas.

Agar standart variant sizga mos kelmasa (aytaylik, Windows dagi kabi skrinshotlar uchun `Super + Shift + S` ni istaysiz), uni Omarchy menyusida _Setup > Keyboard > Keybindings_ ostida qayta bog‘lang.

## Navigatsiya

Bular bo‘yicha amaliy tanishuv uchun [oynalar va ish maydonlari](08-navigation.md) ga qarang.

### Menyular va yordam

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + Space` | Omarchy menyusi (ilovalar va boshqalar hammasi) |
| `Super + Alt + Space` | Ilovalar panjarasi |
| `Super + D` | Omavoice bilan gaplashishni boshlash yoki to‘xtatish (tugatish uchun "stop" deng) |
| `Super + Escape` | Tizim menyusi (kutish rejimi, qayta ishga tushirish va hokazo) |
| `Super + Ctrl + L` | Kompyuterni qulflash |
| `Super + K` | Barcha tezkor tugmalarni ko‘rsatish |
| `Super + Alt + K` | tmux tezkor tugmalarini ko‘rsatish |
| `Super + Ctrl + K` | herdr tezkor tugmalarini ko‘rsatish |
| `Super + I` | Kiritish tilini almashtirish (bir nechta joylashuv yoki kiritish usuli bo‘lganda) |
| `Super + Shift + I` | Kiritish tilini orqaga almashtirish |

### Oynalar va fokus

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + W` or `Super + Q` | Oynani yopish |
| `Ctrl + Alt + Del` | Barcha oynalarni yopish |
| `Super + M` | Oynani dokka kichraytirish |
| `Super + T` | Oynani plitkalash/suzuvchi rejim o‘rtasida almashtirish |
| `Super + J` | Oyna holatini almashtirish (gorizontal/vertikal) |
| `Super + O` | Chiqib turuvchi oynani sticky'n'floating rejimiga o‘tkazish yoki qaytarish |
| `Super + F` | To‘liq ekranga o‘tish |
| `Super + Alt + F` | To‘liq kenglikka o‘tish |
| `Super + Ctrl + F` | Oyna ichida to‘liq ekranga o‘tish |
| `Super + Arrow` | Fokusni strelka yo‘nalishidagi oynaga ko‘chirish, ekran chetida o‘sha tomondagi monitorga o‘tish |
| `Super + Shift + Arrow` | Oynani strelka yo‘nalishidagi boshqa oyna bilan almashtirish, shu jumladan o‘sha tomondagi monitordagi oyna bilan |
| `Super + Left Mouse` | Oynani sudrab yurish |
| `Super + Right Mouse` | Oyna o‘lchamini o‘zgartirish |
| `Alt + Tab` | Faol ish maydonidagi oynalar bo‘ylab oldinga aylanish |
| `Alt + Shift + Tab` | Faol ish maydonidagi oynalar bo‘ylab orqaga aylanish |

### Joylashuvlar

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + L` | dwindle, floating va scrolling joylashuvlari bo‘ylab aylanish |
| `Super + Alt + L` | Joylashuvlar bo‘ylab teskari yo‘nalishda aylanish |

### Ish maydonlari

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + 1…9/0` | Fokusdagi monitorda muayyan ish maydoniga o‘tish (0 — bu 10) |
| `Super + Tab` | Fokusdagi monitorda keyingi ish maydoniga o‘tish |
| `Super + Shift + Tab` | Fokusdagi monitorda oldingi ish maydoniga o‘tish |
| `Super + Ctrl + Tab` | Fokusdagi monitorda avvalgi ish maydoniga o‘tish |
| `Super + Shift + 1…9/0` | Oynani fokusdagi monitordagi ish maydoniga ko‘chirish |
| `Super + Shift + Alt + 1…9/0` | Oynani fokusdagi monitordagi ish maydoniga ortidan bormasdan ko‘chirish |
| `Super + Scroll Wheel` | Fokusdagi monitorda ish maydonlari bo‘ylab aylantirish |
| `Super + S` | To‘liq scratchpad ni yoqish/o‘chirish |
| `Super + Alt + S` | Oynani to‘liq scratchpad ga ko‘chirish |
| `Super + U` | Agentlar sizga xalaqit bermasdan ishlaydigan agent ish maydonini ko‘rsatish yoki yashirish |
| `Super + the key above Tab` (grave on US layouts) | Quake konsolini yoqish/o‘chirish |
| `Super + Shift + the key above Tab` (grave on US layouts) | Oynani Quake konsoliga ko‘chirish |

Sensor panelda uch va to‘rt barmoqli surishlar ish maydonlarini almashtiradi, oynalarni ko‘chiradi hamda menyu va Quake konsolini ochadi; ishoralar uchun [klaviatura, sichqoncha va trekpad](35-keyboard-mouse-trackpad.md) ga qarang.

### Monitorlar va masshtab

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Oynani o‘sha yo‘nalishdagi monitorga ko‘chirish |
| `Super + Shift + Alt + Arrows` | Ish maydonini o‘sha yo‘nalishdagi monitorga ko‘chirish |
| `Ctrl + Alt + Tab`| Monitorlar bo‘ylab fokusni oldinga aylantirish |
| `Ctrl + Alt + Shift + Tab`| Monitorlar bo‘ylab fokusni orqaga aylantirish |
| `Super + /` | Monitor masshtabi variantlari bo‘ylab oldinga o‘tish |
| `Super + Alt + /` | Monitor masshtabi variantlari bo‘ylab orqaga o‘tish |
| `Super + Ctrl + Z` | Ekranni yaqinlashtirish (ko‘proq yaqinlashtirish uchun takrorlang) |
| `Super + Ctrl + Alt + Z` | Ekrandan to‘liq uzoqlashish |

### Oynalar o‘lchamini o‘zgartirish

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + Minus` | Oynani chapga kengaytirish |
| `Super + Equal` | Oynani chapdan qisqartirish |
| `Super + Shift + Minus` | Oynani yuqoriga qisqartirish |
| `Super + Shift + Equal` | Oynani pastga kengaytirish |
| `Super + Alt + Minus/Equal` | Xuddi shu o‘lcham o‘zgartirish kichikroq qadamlar bilan |
| `Super + Ctrl + Minus/Equal` | Xuddi shu o‘lcham o‘zgartirish kattaroq qadamlar bilan |
| `Super + Alt + Home` | Oyna kengligini saqlash |
| `Super + Home` | Saqlangan oyna kengligini tiklash |

O‘lcham o‘zgartirish 0 ning o‘ng tomonidagi ikkita tugmadan foydalanadi, klaviaturangizda ularga nima bosilganidan qat’i nazar: AQSh klaviaturalarida `-` va `=`, Daniya va Shvetsiya klaviaturalarida `+` va `´`, Norvegiya klaviaturasida `+` va `\`, Nemis klaviaturasida `ß` va `´`, Ispan klaviaturasida `'` va `¡`, Yapon (JIS) klaviaturasida esa `-` va `^`. `Super + K` ularni klaviaturangizda qanday bosilgan bo‘lsa, shunday ro‘yxatlaydi. JIS da `Super + ^` — bu `Super + Equal`, `Super + Shift + -` esa (u `=` yozadi) `Super + Shift + Minus` dir. Monitor masshtabi va parol menejeri `/` dan foydalanadi; `/` ni faqat Shift bilan yozadigan joylashuvlarda, aksariyat Yevropa joylashuvlaridagi kabi, ular o‘ng Shift ning chap tomonidagi tugmadan foydalanadi (Daniya va Nemis klaviaturalarida `-`).

### Oyna guruhlari

| Tezkor tugma | Vazifasi |
| --- | --- |
| `Super + G` | Oynalarni guruhlashni yoqish/o‘chirish |
| `Super + Alt + G` | Oynani guruhdan chiqarish |
| `Super + Alt + Tab` | Guruhdagi oynalar o‘rtasida aylanish |
| `Super + Alt + Shift + Tab` | Guruhdagi oynalar o‘rtasida orqaga aylanish |
| `Super + Alt + Scroll Wheel` | Guruhdagi oynalar o‘rtasida aylanish |
| `Super + Alt + 1/2/3/4/5` | Guruhdagi muayyan oynaga o‘tish |
| `Super + Alt + Arrow` | Oynani strelka yo‘nalishi bo‘yicha guruhga ko‘chirish, shu jumladan o‘sha tomondagi monitordagi oynani |
| `Super + Ctrl + Left/Right` | Plitka guruhi ichidagi oynalar o‘rtasida harakatlanish |

## Tizim boshqaruvlari

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Audio paneli    |
| `Super + Ctrl + B`           | Bluetooth paneli    |
| `Super + Ctrl + N`           | Wi-Fi/tarmoq paneli    |
| `Super + Ctrl + D`           | Displey paneli    |
| `Super + Ctrl + P`           | Quvvat paneli    |
| `Super + Ctrl + X`           | Agentlar paneli    |
| `Super + Ctrl + Alt + D`           | Kalendar paneli    |
| `Super + Ctrl + Alt + E`           | Jahon soati paneli    |
| `Super + Ctrl + 1-9`           | Bar panelini o‘rni bo‘yicha yoqish/o‘chirish    |
| `Super + Ctrl + S` | Ulashish menyusi (LocalSend orqali) |
| `Super + Ctrl + C` | Tasvirga olish menyusi (skrinshot, yozib olish, rang tanlagich) |
| `Super + Ctrl + O` | Yoqish/o‘chirish menyusi |
| `Super + Ctrl + H` | Uskuna menyusi |
| `Super + Ctrl + E` | Emoji tanlagich |
| `Super + Ctrl + .` | Mediani transkodlash |
| `Super + Shift + Ctrl + A` | Standart agentingizni ishga tushirish |
| `Power` key | Tizim menyusi |
| `Super + Shift + Copilot` key | Omarchy menyusi |

## Sozlashlar

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Eng yuqori ekran yorqinligi |
| `Shift + Brightness Down` | Eng past ekran yorqinligi |
| `Alt + Brightness Up/Down` | 1% aniqlikdagi yorqinlik o‘zgarishlari |
| `Alt + Volume Up/Down` | 1% aniqlikdagi ovoz o‘zgarishlari |
| `Keyboard Brightness Up/Down` | Klaviatura yoritgichini yorqinroq/xiraroq qilish |
| `Keyboard Backlight` | Klaviatura yoritgichi darajalarini aylantirish |
| `Ctrl + Brightness Up/Down` | O‘z tugmalari bo‘lmagan klaviaturalarda klaviatura yoritgichini yorqinroq/xiraroq qilish |
| `Mic Mute` | Mikrofonni o‘chirish |
| `Shift + Mute` | Audio chiqishini almashtirish |
| `Touchpad Toggle` | Sensor panelni yoqish yoki o‘chirish |
| `Display` key | Ish maydoni joylashuvini aylantirish |
| `Alt + Play` | Keyingi trek |
| `Alt + Shift + Play` | Oldingi trek |

## Ilovalarni ishga tushirish

| Tezkor tugma                  | Vazifasi              |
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
| `Super + Shift + /`           | Parol menejeri (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulyator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, o‘rnatilgandan keyin)    |
| `Super + Shift + T`           | Faollik (btop)    |
| `Super + Shift + N`           | Muharrir (Plain yoki siz tanlagan standart)  |
| `Super + Shift + C`           | Kalendar ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Elektron pochta ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Yangi elektron pochta ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Messenjer (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messenjer (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messenjer (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Yozish (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (yangi post) |
| `Super + Shift + Y`           | YouTube |

Tezkor tugmalarni _Setup > Keyboard > Keybindings_ ostida o‘zgartiring yoki qo‘shing.

Xitoy nashrida materik Xitoyda ishlamaydigan xizmatlar uchun tezkor tugmalar ularning mahalliy muqobillariga o‘tadi: `Super + Shift + A` DeepSeek ni ochadi, `Super + Shift + Alt + A` Qwen ni, `Super + Shift + Y` Bilibili ni, `Super + Shift + S` Amap ni va `Super + Shift + X` Weibo ni. Spotify, Signal, HEY, WhatsApp, Google Messages va Google Photos tezkor tugmalari u yerda bog‘lanmagan holda qoldiriladi.

## Universal almashuv buferi

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Super + A`           | `Ctrl + A` ni qo‘llab-quvvatlaydigan ilovalarda hammasini tanlash    |
| `Super + C`           | Nusxalash    |
| `Super + X`           | Qirqish (terminalda emas)    |
| `Super + V`           | Qo‘yish    |
| `Super + Ctrl + V`           | Almashuv buferi menejeri    |

Bular hamma joyda, shu jumladan terminalda ham ishlaydi. [almashuv buferi](11-unified-clipboard-history.md) ga qarang.

## Tasvirga olish

| Tezkor tugma              | Vazifasi                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skrinshot                      |
| `Super + Ctrl + Alt + C`            | Skrinshot (o‘sha surat, Print Screen tugmasi bo‘lmagan klaviaturalar uchun) |
| `Super + Ctrl + C` | Tasvirga olish menyusi |
| `Alt + Print Screen`            | Ekran yozuvi                     |
| `Super + Shift + Ctrl + Alt + C` | Audiosiz ekran yozuvi, menyuni o‘tkazib yuborib (to‘xtatish uchun yana bosing) |
| `Super + Print Screen` | Rang tanlagich |
| `Super + Ctrl + Print Screen` | Matnni almashuv buferiga ajratib olish |
| `Super + Alt + [` | Yozib olish paytida veb-kamera qoplamasini kichraytirish |
| `Super + Alt + ]` | Yozib olish paytida veb-kamera qoplamasini kattalashtirish |
| `Alt + Shift + L` | Veb-ilova yoki brauzerdan joriy URL ni nusxalash |
| `Alt + Shift + D` | Joriy sahifadagi videoni `~/Videos` ga yuklab olish |
| `Alt + Space` | Diktovkani boshlash/to‘xtatish (_Setup > Defaults > Dictation_ talab qilinadi) |
| `Right Alt` | Diktovka uchun bosib turish (_Setup > Defaults > Dictation_ talab qilinadi) |

Ekran yozuvlarida tezkor tugma avval qaysi audioni istashingizni so‘raydi, keyin yozishni boshlaydi. To‘xtatish uchun uni yana bosing. Batafsil ma’lumot uchun [skrinshotlar va yozib olish](14-screenshots-recording.md) ga qarang.

Tasvirga olishning barcha variantlariga Omarchy menyusidagi (`Super + Space`) _Trigger > Capture_ ostida ham kirish mumkin.

## Bildirishnomalar

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Super + ,` | Eng so‘nggi bildirishnoma bo‘yicha amal bajarish: uni ochish yoki uning yagona tugmasini bosish, variantlaridan tanlash, yoki varianti bo‘lmasa uni yopish  |
| `Super + Shift + ,` | Barcha bildirishnomalarni yopish |
| `Super + Ctrl + ,` | Bildirishnomalarni klaviatura bilan boshqarish  |
| `Super + Alt + ,` | Eng so‘nggi bildirishnomani yopish  |
| `Super + Shift + Alt + ,` | Bildirishnomalar tarixini ochish  |
| `Super + Ctrl + Alt + ,` | Bildirishnomalarni jim qilishni yoqish/o‘chirish  |

## Uslub

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Yangi mavzuni tanlash (shuningdek `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Mavzu fonini tanlash (shuningdek `Super + Ctrl + Space`) |
| `Super + Backspace` | Oynada shaffoflikni yoqish/o‘chirish |
| `Super + Ctrl + Backspace` | Bitta oynali kvadrat nisbatni yoqish/o‘chirish |

Omarchy menyusidagi _Install > Style > Background_ bilan o‘zingizning fon rasmlaringizni qo‘shing.

Uslubning barcha variantlariga Omarchy menyusidagi (`Super + Space`) _Appearance_ ostida ham kirish mumkin.

## Yoqish/o‘chirish

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Harakatsizlikda qulflashni yoqish/o‘chirish |
| `Super + Ctrl + Delete` | Noutbuk displeyini yoqish/o‘chirish |
| `Super + Ctrl + Alt + Delete` | Noutbuk displeyini aks ettirishni yoqish/o‘chirish |
| `Super + Shift + Space` | Yuqori panelni yoqish/o‘chirish  |
| `Shift + Play` | Keyingi media manbasiga o‘tish |
| `Super + Shift + Backspace` | Oyna oraliqlarini yoqish/o‘chirish |
| `Super + Ctrl + Alt + F` | To‘liq ekran ish stolini yoqish/o‘chirish (yuqori panel + oyna oraliqlari) |

## Eslatmalar

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Eslatma o‘rnatish  |
| `Super + Ctrl + Alt + R` | Barcha eslatmalarni ko‘rish  |
| `Super + Ctrl + Shift + R` | Barcha eslatmalarni tozalash  |

## Xabarnomalar

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Vaqtni bildirishnoma sifatida ko‘rsatish  |
| `Super + Ctrl + Alt + B` | Batareyani bildirishnoma sifatida ko‘rsatish  |
| `Super + Ctrl + Alt + W` | Ob-havoni bildirishnoma sifatida yoqish/o‘chirish  |

## Tmux

Aksariyat Tmux tezkor tugmalari prefiks tugmasidan boshlanadi: uni bosing, qo‘yib yuboring, keyin keyingi tugmani bosing. Prefiks — `Ctrl + Space` (`Ctrl + B` ham ishlaydi). Bu tezkor tugmalarni `~/.config/tmux/tmux.conf` da o‘zgartirishingiz mumkin. Tmux nima ekanini bilish uchun [terminal](25-terminal.md#tmux) ga qarang.

### Panellar

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Prefix + v` | Panelni yoniga bo‘lish (vertikal) |
| `Prefix + h` | Panelni pastiga bo‘lish (gorizontal) |
| `Prefix + x` | Panelni yopish |
| `Prefix + z` | Panel masshtabini almashtirish (to‘liq ekran) |
| `Alt + Return` | Panelni pastiga bo‘lish (prefikssiz) |
| `Alt + Shift + Return` | Panelni yoniga bo‘lish (prefikssiz) |
| `Alt + Escape` | Panelni yopish (prefikssiz) |
| `Ctrl + Alt + Arrows` | Panellar o‘rtasida harakatlanish |
| `Ctrl + Alt + Shift + Arrows` | Panellar o‘lchamini o‘zgartirish |

### Oynalar

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Prefix + c` | Yangi oyna |
| `Prefix + k` | Oynani yopish |
| `Prefix + r` | Oyna nomini o‘zgartirish |
| `Alt + 1-9` | Muayyan oynaga o‘tish |
| `Alt + Arrow Left/Right` | Oynalar o‘rtasida harakatlanish |
| `Alt + Shift + Arrow Left/Right` | Oynani chapga/o‘ngga ko‘chirish |

### Sessiyalar

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Prefix + C` | Yangi sessiya |
| `Prefix + K` | Sessiyani tugatish |
| `Prefix + R` | Sessiya nomini o‘zgartirish |
| `Prefix + N` | Keyingi sessiya |
| `Prefix + P` | Oldingi sessiya |
| `Alt + Arrow Up/Down` | Sessiyalar o‘rtasida harakatlanish |
| `Prefix + s` | Sessiyalarni ro‘yxatlash |
| `Prefix + d` | Sessiyadan uzilish |

### Nusxalash rejimi (vi uslubida)

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Prefix + [` | Nusxalash rejimiga kirish |
| `v` | Tanlashni boshlash (nusxalash rejimida) |
| `y` | Tanlovni nusxalash (nusxalash rejimida) |

### Umumiy

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguratsiyani qayta yuklash |
| `Prefix + ?` | Tmux tezkor tugmalarini ko‘rsatish |
| `Prefix + :` | Buyruq satri |

### Tmux joylashuv funksiyalari

Bu funksiyalar Tmux sessiyasi ichida ishga tushirilishi kerak. Har biri qanday ko‘rinishini bilish uchun [Tmux joylashuv funksiyalari](25-terminal.md#tmux-layout-functions) ga qarang.

| Buyruq | Vazifasi |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Muharrir, AI va terminal bilan dasturchilik joylashuvini yaratish |
| `tdlm <ai> [<second_ai>]` | Har bir ichki katalog uchun dasturchilik joylashuvini yaratish |
| `tds` | Muharrir, diff kuzatuvchisi, terminal va opencode bilan dasturchilik kvadratini yaratish |
| `tsl <count> <command>` | Ko‘p panelli swarm joylashuvini yaratish |

## Ghostty Terminal

Ghostty — Omarchy menyusidagi _Install > Terminal_ yordamida o‘rnatishingiz mumkin bo‘lgan [terminallar](25-terminal.md) dan biri.

| Tezkor tugma                  | Vazifasi              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Pastga yangi bo‘linish |
| `Ctrl + Shift + O` | Yoniga yangi bo‘linish |
| `Ctrl + Alt + Arrows` | Bo‘linishlar o‘rtasida harakatlanish |
| `Super + Ctrl + Shift + Arrows` | Bo‘linishni 10 qatarga o‘zgartirish |
| `Super + Ctrl + Shift + Alt + Arrows` | Bo‘linishni 100 qatarga o‘zgartirish |
| `Ctrl + Shift + T` | Yangi varaq  |
| `Ctrl + Shift + Arrows` | Varaqlar o‘rtasida harakatlanish |
| `Alt + Numbers` | Muayyan varaqqa o‘tish |
| `Shift + Pg Up/Down` | Tarixni aylantirish |
| `Ctrl + Left mouse` | Havolani brauzerda ochish |

## Fayl menejeri

| Tezkor tugma              | Vazifasi                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Yo‘lga o‘tish                     |
| `Space`               | Faylni oldindan ko‘rish (strelkalar harakatlanadi) |
| `Alt + Up`       | Yuqoridagi ota katalogga o‘tish        |

## Neovim (lazyvim bilan)

### Navigatsiya

| Tezkor tugma                   | Vazifasi                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Buyruq variantlarini ko‘rsatish            |
| `Space Space`              | Noaniq qidiruv orqali fayl ochish      |
| `Space E`                  | Yon panelni yoqish/o‘chirish                  |
| `Space G G`                | git boshqaruvlarini ko‘rsatish               |
| `Space S G`                | Fayl mazmunini qidirish             |
| `Ctrl + W W`               | Yon panel va muharrir o‘rtasida sakrash |
| `Ctrl + Left/right arrow`  | Yon panel o‘lchamini o‘zgartirish          |
| `Shift + H`                      | Chapdagi fayl varag‘iga o‘tish             |
| `Shift + L`                      | O‘ngdagi fayl varag‘iga o‘tish            |
| `Space B D`                | Fayl varag‘ini yopish                  |

### Yon panelda bo‘lganda

| Tezkor tugma                   | Vazifasi                        |
| ------------------------ | ------------------------------- |
| `A`                        | Ota katalogda yangi fayl qo‘shish      |
| `Shift + A`                | Ota katalogda yangi ichki katalog qo‘shish    |
| `D`                        | Belgilangan fayl/katalogni o‘chirish     |
| `M`                        | Belgilangan fayl/katalogni ko‘chirish       |
| `R`                        | Belgilangan fayl/katalog nomini o‘zgartirish     |
| `?`                        | Barcha buyruqlar uchun yordamni ko‘rsatish      |

[LazyVim tomonidan sozlangan barcha Neovim tezkor tugmalarini ko‘ring](https://www.lazyvim.org/keymaps).

## Tezkor emojilar

To‘liq emoji tanlagichni ko‘rsatish uchun `Super + Ctrl + E` dan foydalanishingiz mumkin, u tanlovingizni turgan ilovangizga to‘g‘ridan-to‘g‘ri yozadi, yoki mana bu tezkor kirish variantlaridan foydalanishingiz mumkin. `Shift + CapsLock` ni bosing, qo‘yib yuboring, keyin keyingi ikkita tugmani yozing.

| Tezkor tugma       | EM | Izoh       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | tabassum      |
| `Shift + CapsLock M C` | 😂 | yig‘lash        |
| `Shift + CapsLock M L` | 😍 | muhabbat       |
| `Shift + CapsLock M V` | ✌️ | g‘alaba    |
| `Shift + CapsLock M H` | ❤️ | yurak      |
| `Shift + CapsLock M Y` | 👍 | ha        |
| `Shift + CapsLock M N` | 👎 | yo‘q         |
| `Shift + CapsLock M F` | 🖕 | so‘kish       |
| `Shift + CapsLock M W` | 🤞 | tilak       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | o‘pish       |
| `Shift + CapsLock M E` | 🙄 | ko‘z aylantirish    |
| `Shift + CapsLock M I` | 😉 | ko‘z qisish       |
| `Shift + CapsLock M P` | 🙏 | duo |
| `Shift + CapsLock M D` | 🤤 | so‘lak oqishi      |
| `Shift + CapsLock M M` | 💰 | pul      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | tost      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | salomlashish |
| `Shift + CapsLock M A` |💪 | qo‘l |
| `Shift + CapsLock M B` |🤯 | portlash |

## Tezkor to‘ldirishlar

| Tezkor tugma       | To‘ldirish       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Ismingiz (sozlashda kiritilganidek)  |
| `Shift + CapsLock Space E` | Elektron pochtangiz (sozlashda kiritilganidek)  |

`~/.XCompose` ni tahrirlash orqali o‘zingiznikilarni ko‘proq qo‘shishingiz mumkin, keyin o‘zgarishlar kuchga kirishi uchun terminalda `omarchy restart xcompose` ni ishga tushiring.
