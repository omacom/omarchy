# Klaviatura, Sichqoncha, Trackpad

Klaviatura tartiblari va kiritish tillari Omarchy menyusidan (`Super + Space`), _Sozlash > Klaviatura_ ostida tanlanadi. Klaviatura takrorlanish tezligi, ko‘rsatkich sezgirligi, tabiiy aylantirish va trackpad imo-ishoralari kabi nozikroq narsalarning barchasi _Sozlash > Uskuna > Kiritish_ ostida belgilanadi, bu sizning kiritish sozlamalaringizni muharriringizda ochadi. U yerda belgilagan har qanday narsangiz Omarchy standart sozlamalarining o‘rnini egallaydi.

## Klaviatura tartiblari

Yozishda ishlatadigan tartiblaringizni, masalan ingliz va fransuz tartiblarini, _Sozlash > Klaviatura > Tartiblar_ ostida tanlang. Tanlovlar o‘rnatuvchi taklif qilgan tanlovlar bilan bir xil. Bir nechta tartib bo‘lsa, ular orasida almashish uchun `Super + I` ni bosing va orqaga qaytish uchun `Super + Shift + I` ni bosing yoki yuqori panelning o‘ng tomonida paydo bo‘ladigan klaviatura ko‘rsatkichidan foydalaning.

## Klaviatura, sichqoncha va trackpadni sozlash

Hyprland barcha kiritish qurilmalaringizni juda batafsil sozlash imkonini beradi. Klaviatura takrorlanishini tovushdan tezroq qilishingiz yoki trackpadda tabiiy aylantirishdan foydalanishingiz mumkin. _Sozlash > Uskuna > Kiritish_ ostiga kiritiladigan narsaga misol:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Barcha kiritish parametrlarini Hyprland wiki-sida [ko‘rishingiz mumkin](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Tuzish tugmasi

CapsLock odatdagi Caps Lock sifatida ishlaydi, `Shift + CapsLock` esa tuzish tugmasi bo‘lib, bu tugma [tezkor emojilarni](10-hotkeys.md#quick-emojis) va [boshqa to‘ldirishlarni](10-hotkeys.md#quick-completions) boshlaydi. Agar tuzish tugmasi boshqa joyda bo‘lishini xohlasangiz, `kb_options` dagi `omarchy:shift_caps_compose` ni almashtiring. Masalan, quyidagisi tuzish tugmasini Right Alt ga ko‘chiradi:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt ni Super sifatida ishlatish

Ba’zi klaviaturalarda Windows yoki Cmd tugmasini Super sifatida ishlatish qulay emas. Uni quyidagi o‘zgartirish bilan Alt ga almashtirishingiz mumkin:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funksiya tugmalari

Noutbuk klaviaturasining yuqori qatori standart holatda media tugmalarini (ovoz balandligi, yorqinlik va boshqalar) yuboradi, `Fn` ni bosib turish esa F1-F12 ni beradi. `Fn + Esc` uni yana bosmaguningizcha teskari holatda qulflaydi.

Aksariyat klaviaturalar bu qulfni o‘zlari eslab qoladi. ASUS noutbuklari va Apple uslubidagi klaviaturalar uni Linux ga qoldiradi, Linux esa har bir yuklanishda ularni media tugmalari bilan boshlaydi. Ularning o‘rniga F1-F12 bilan boshlanishi uchun `omarchy device keyboard toprow fnkeys` ni ishga tushiring (orqaga qaytish uchun `omarchy device keyboard toprow mediakeys`). Ba’zi noutbuklarda bu qayta yuklashdan keyin kuchga kiradi. Apple Silicon Mac lar o‘z sozlamalarini saqlaydi.

## Trackpad imo-ishoralari

Ish stoli atrofida harakatlanish uchun trackpadda suring:

| Imo-ishora | Amal |
| --- | --- |
| Uch barmoq chapga / o‘ngga | Oldingi / keyingi ish maydoni, bo‘shlari ham kiradi |
| Uch barmoq yuqoriga | AI konsolini yoqish-o‘chirish |
| Uch barmoq pastga | Omarchy menyusini ochish |
| To‘rt barmoq chapga / o‘ngga | Faol oynani oldingi / keyingi ish maydoniga ko‘chirish |
| To‘rt barmoq pastga | To‘liq ekranni yoqish-o‘chirish |

Birortasini o‘zgartirish uchun avval _Sozlash > Uskuna > Kiritish_ ostida uni bekor qiling, so‘ng o‘zingizning [touchpad imo-ishorangizni](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) qo‘shing, chunki Hyprland bir xil barmoqlar va bir xil yo‘nalishdagi ikkita imo-ishorani qabul qilmaydi:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy ning barcha imo-ishoralarini o‘chirish uchun Omarchy standart sozlamalari yuklanishidan oldin `~/.config/hypr/hyprland.lua` faylining yuqori qismiga yaqin joyda `omarchy_default_gestures = false` ni o‘rnating.

Sezgir trackpadga ega Dell XPS noutbuklarida _Trigger > Uskuna > Touchpad taktil javobi_ ostida bosish kuchini past, o‘rta yoki yuqori qilib ham belgilashingiz mumkin.

## Xitoy, yapon va koreys tillarida yozish

Bu tillar kiritish usuli orqali yoziladi: siz oddiy klaviaturada tovushlar yoki chiziqlarni yozasiz, kiritish usuli esa ularni belgilarga aylantiradi. Omarchy siz uchun bittasini sozlaydi va har bir tilga bir xil almashish tezkor tugmalarini beradi.

### Uni sozlash

O‘rnatish vaqtida o‘rnatuvchi klaviaturangiz haqida so‘raganda yapon, koreys, xitoy (soddalashtirilgan, Pinyin), Tayvan (Zhuyin) yoki Hong Kong (Cangjie) ni tanlang. Omarchy klaviaturani va mos kiritish usulini avtomatik sozlaydi, shu jumladan oflayn birinchi yuklash sozlamasi vaqtida ham.

| O‘rnatuvchi tanlovi | Kiritish usuli |
| --- | --- |
| Yapon | Mozc |
| Yapon (US klaviaturasi) | US klaviatura tartibi bilan Mozc |
| Koreys | Standart ikki to‘plamli Hangul |
| Xitoy (soddalashtirilgan, Pinyin) | Pinyin |
| Tayvan (Zhuyin) | Chewing, uning standart Zhuyin tartibida |
| Hong Kong (Cangjie) | Cangjie, Hong Kong belgi shakllari bilan |

O‘rnatishdan keyin _Sozlash > Klaviatura > Kiritish usullari_ ostida kiritish usullarini qo‘shing yoki olib tashlang. _Tartiblar_ kabi, tanlovchi Omarchy menyusi ichida joriy tanlovlaringiz belgilangan holda ochiladi. Tanlovni almashtirish uchun bosing yoki `Enter` ni bosing va har bir o‘zgarish darhol qo‘llaniladi. Kiritish usulining tanlovini bekor qilish uni o‘chirib tashlamasdan almashish siklidan olib tashlaydi va klaviatura tartibi mavjud bo‘lib qoladi.

Kiritish tilini tanlash ish stoli tilini o‘zgartirmaydi. Aksincha, _Sozlash > Hudud > Til_ ostida yapon, koreys yoki xitoy tilini tanlash, hali birortasi bo‘lmasa, uning kiritish usulini qo‘shadi.

### Yozayotganda almashish

Yozish lotin rejimida boshlanadi.

| Tugma | Nima qiladi |
| --- | --- |
| `Super + I` | Keyingi kiritish usuli yoki klaviatura tartibiga o‘tadi |
| `Super + Shift + I` | Orqaga o‘tadi, shuning uchun uchta sozlangan bo‘lsa, ikkita qo‘shni orasida harakatlanishingiz mumkin |
| Faqat `Shift` ni bosish | Pinyin kabi kiritish usulidan lotin harflariga chiqadi va keyingi bosishda yana qaytadi, Sogou, Microsoft Pinyin va macOS ishlagani kabi. `Shift` va harf hali ham bosh harf yozadi. |
| 全角/半角 (yapon klaviaturalari) | Yapon kiritishini almashtiradi |
| 変換 / 無変換 (yapon klaviaturalari) | Yapon kiritishini yoqadi / o‘chiradi |
| 한/영 (Korean) | Hangul ni yoqadi va o‘chiradi |
| 한자 (Korean) | Hanja ga aylantiradi |

Koreys tilida 한/영 va 한자 klaviaturada maxsus tugmalar bo‘lsa ham, ko‘plab noutbuklar qilgani kabi ular uchun Right Alt va Right Ctrl yuborilsa ham ishlaydi. Shuning uchun u yerda Right Alt va Right Ctrl oddiy modifikatorlar emas va diktant buning o‘rniga `Alt + Space` bilan almashadi.

Bir nechta klaviatura tartibi yoki kiritish usulingiz bo‘lgandan keyin klaviatura ko‘rsatkichi yuqori panelning o‘ng tomonida paydo bo‘ladi. Kiritish tillarini almashtirish uchun uni bosing; yapon tili hiragana uchun あ ni ko‘rsatadi. Agar bir nechta klaviatura tartibingiz ham bo‘lsa, ular orasida almashish uchun ko‘rsatkichni o‘ng tugma bilan bosing.

Yapon belgi tanlovlari orasidan tanlash uchun yapon tiliga o‘ting, `nihongo` kabi so‘zni yozing, so‘ng `Space` ni ikki marta bosing. Tanlovingizni qabul qilish uchun `Enter` ni bosing.

### Bilish foydali

- Hangul, Zhuyin va Cangjie tugmalari lotin harflarini Dvorak, Colemak yoki AZERTY bilan yozsangiz ham standart joylarida qoladi. Agar sizinkida qolmasa, chunki Hangul yoki Chewing ni Omarchy ning eski versiyasida qo‘shgansiz, tugmalarini u yerga ko‘chirish uchun _Sozlash > Klaviatura > Kiritish usullari_ ostida uni bekor qilib, qayta tanlang. Omarchy siz allaqachon yozayotgan mexanizmga tegmaydi.
- `Ctrl + Space` Tmux va Herdr uchun mavjud bo‘lib qoladi va `Shift + CapsLock` tuzish tugmasi bo‘lib qoladi.
- `Super + I` siz allaqachon ishlatadigan har qanday Fcitx almashish tugmalari bilan birga ishlaydi va sizning maxsus almashish tugmalaringiz saqlanadi. Tezkor tugmani _Sozlash > Klaviatura > Tugmalar birikmalari_ ostida bekor qilishingiz mumkin.
- Quick, Boshiamy va Array Cangjie bilan bir paketda keladi va _Kiritish usullari_ tanlovchisida paydo bo‘ladi.
- Kiritish usullari va tuzish tugmasi ikkalasi ham har bir sessiyada allaqachon ishlayotgan [Fcitx5](https://fcitx-im.org/) xizmatida ishlaydi. Muqobil mexanizm tartiblari yoki tugmalari uchun uning sozlamalar vositasini `omarchy pkg add fcitx5-configtool` bilan o‘rnating va uni terminaldan ishga tushiring.

### Terminaldan

`omarchy setup keyboard` va `omarchy setup input` menyudagi tanlovchilar bilan bir xil tanlovchilarni ochadi. Bitta tilni to‘g‘ridan-to‘g‘ri qo‘shish uchun `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` yoki `cangjie5` dan foydalaning.
