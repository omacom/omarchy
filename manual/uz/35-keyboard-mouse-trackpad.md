# Klaviatura, Sichqoncha, Trekpad

Klaviatura tartiblari va kiritish tillari Omarchy menyusidan (`Super + Space`) _Setup > Keyboard_ ostida tanlanadi. Klaviatura takrorlanish tezligi, ko‘rsatkich sezgirligi, tabiiy aylantirish va trekpad harakatlari kabi nozikroq sozlamalarning barchasi muharriringizda kiritish sozlamalaringizni ochadigan _Setup > Input_ ostida o‘rnatiladi. U yerda o‘rnatgan har qanday narsangiz Omarchy ning standart sozlamalarini almashtiradi.

## Klaviatura tartiblari

_Setyup > Keyboard > Keyboard Inputs_ ostida Ingliz va Fransuz kabi yozadigan tartiblaringizni tanlang. Tanlovlar o‘rnatuvchi taklif qilganlari bilan bir xil. Bir nechta tartib bo‘lsa, ular o‘rtasida aylanish uchun `Super + I` ni va orqaga qaytish uchun `Super + Shift + I` ni bosing yoki yuqori panelning o‘ng tomonida paydo bo‘ladigan klaviatura ko‘rsatkichidan foydalaning.

## Klaviatura, sichqoncha va trekpadni sozlash

Hyprland barcha kiritish qurilmalaringizni juda batafsil sozlash imkonini beradi. Klaviatura takrorlanishini tovush tezligidan ham tez qilishingiz yoki trekpadni tabiiy aylantirishdan foydalanishga majbur qilishingiz mumkin. _Setup > Input_ ostiga nima qo‘yish kerakligiga misol:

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

Hyprland vikisida [barcha kiritish sozlamalarini ko‘rishingiz](https://wiki.hypr.land/Configuring/Basics/Variables/#input) mumkin.

### Compose tugmasi

CapsLock oddiy Caps Lock sifatida ishlaydi va `Shift + CapsLock` compose tugmasi bo‘lib, [tezkor emojilarni](10-hotkeys.md#quick-emojis) va [boshqa to‘ldirishlarni](10-hotkeys.md#quick-completions) boshlaydigan tugmadir. Agar compose tugmasi boshqa joyda bo‘lishini istasangiz, `kb_options` dagi `omarchy:shift_caps_compose` ni almashtiring. Masalan, bu compose tugmasini Right Alt ga ko‘chiradi:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt dan Super sifatida foydalanish

Ba’zi klaviaturalarda Windows yoki Cmd tugmasini Super sifatida ishlatish qulay emas. Uni Alt bilan quyidagi o‘zgartirish orqali almashtirishingiz mumkin:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funksiya tugmalari

Noutbuk klaviaturasining yuqori qatori standart bo‘yicha media tugmalarini (ovoz, yorqinlik va boshqalar) yuboradi va `Fn` ni ushlab turish F1-F12 ni beradi. `Fn + Esc` uni yana bosguningizcha teskari holatda qulflaydi.

Ko‘pchilik klaviaturalar o‘sha qulfni o‘zlari eslab qoladi. ASUS noutbuklari va Apple uslubidagi klaviaturalar uni Linux ga qoldiradi, bu esa ularni har bir yuklanishda media tugmalarida boshlaydi. Ularning o‘rniga F1-F12 da boshlanishini istasangiz, `omarchy device keyboard toprow fnkeys` ni ishga tushiring (va orqaga qaytish uchun `omarchy device keyboard toprow mediakeys`). Ba’zi noutbuklarda u qayta yuklangandan keyin kuchga kiradi. Apple Silicon Mac lar o‘z sozlamalarini saqlab qoladi.

## Trekpad harakatlari

Ish stoli bo‘ylab harakatlanish uchun trekpadda suring:

| Harakat | Amal |
| --- | --- |
| Uch barmoq chapga / o‘ngga | Oldingi / keyingi ish maydoni, bo‘shlari ham |
| Uch barmoq yuqoriga | AI konsolini yoqish/o‘chirish |
| Uch barmoq pastga | Omarchy menyusini ochish |
| To‘rt barmoq chapga / o‘ngga | Faol oynani oldingi / keyingi ish maydoniga ko‘chirish |
| To‘rt barmoq pastga | To‘liq ekranni yoqish/o‘chirish |

Birini o‘zgartirish uchun, o‘zingizning [trekpad harakatingizni](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) qo‘shishdan oldin uni _Setup > Input_ ostida bekor qiling, chunki Hyprland bir xil barmoqlar va yo‘nalishdagi ikkita harakatni qabul qilmaydi:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy ning barcha harakatlarini o‘chirish uchun, Omarchy ning standart sozlamalari yuklanishidan oldin, `~/.config/hypr/hyprland.lua` ning yuqori qismiga yaqin joyda `omarchy_default_gestures = false` ni o‘rnating.

Haptik trekpadga ega Dell XPS noutbuklarida bosish kuchini _Trigger > Hardware > Touchpad Haptics_ ostida past, o‘rta yoki yuqori qilib ham o‘rnatishingiz mumkin.

## Xitoy, Yapon va Koreys tillarida yozish

Bu tillar kiritish usuli orqali yoziladi: siz oddiy klaviaturada tovushlar yoki chiziqlarni yozasiz va kiritish usuli ularni belgilarga aylantiradi. Omarchy siz uchun bittasini sozlaydi va har bir tilga bir xil almashtirish tezkor tugmalarini beradi.

### Uni sozlash

O‘rnatishda o‘rnatuvchi klaviaturangizni so‘raganda Yapon, Koreys, Xitoy (Simplified, Pinyin), Taiwan (Zhuyin) yoki Hong Kong (Cangjie) ni tanlang. Omarchy klaviatura va mos kiritish usulini avtomatik sozlaydi, shu jumladan oflayn birinchi yuklash sozlamasi paytida ham.

| O‘rnatuvchida tanlov | Kiritish usuli |
| --- | --- |
| Yapon | Mozc |
| Yapon (US keyboard) | US klaviatura tartibi bilan Mozc |
| Koreys | Standart ikki to‘plamli Hangul |
| Xitoy (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, uning standart Zhuyin tartibida |
| Hong Kong (Cangjie) | Cangjie, Hong Kong belgi shakllari bilan |

O‘rnatilgandan keyin, _Setup > Keyboard > Input Methods_ ostida kiritish usullarini qo‘shing yoki olib tashlang. _Keyboard Inputs_ kabi, tanlovchi Omarchy menyusi ichida joriy tanlovlaringiz belgilangan holda ochiladi. Tanlovni yoqish/o‘chirish uchun bosing yoki `Enter` ni bosing va har bir o‘zgartirish darhol qo‘llanadi. Kiritish usulini tanlovdan olib tashlash uni o‘chirmasdan aylanishdan chiqaradi va klaviatura tartibi mavjud bo‘lib qoladi.

Kiritish tilini tanlash ish stoli tilini o‘zgartirmaydi. Aksincha, _Setup > Region > Language_ ostida Yapon, Koreys yoki Xitoy tilini tanlash, hali hech biringiz bo‘lmasa, uning kiritish usulini qo‘shadi.

### Yozayotganda almashtirish

Yozish Lotin rejimida boshlanadi.

| Tugma | Nima qiladi |
| --- | --- |
| `Super + I` | Keyingi kiritish usuli yoki klaviatura tartibiga aylanadi |
| `Super + Shift + I` | Orqaga aylanadi, shuning uchun uchtasi sozlangan bo‘lsa, ikkita qo‘shni o‘rtasida harakatlanishingiz mumkin |
| `Shift` ni o‘zini bosish | Pinyin kabi kiritish usulidan Lotin harflariga chiqadi va keyingi bosishda yana qaytadi, Sogou, Microsoft Pinyin va macOS ishlagani kabi. `Shift` va harf hali ham bosh harf yozadi. |
| 全角/半角 (Yapon klaviaturalari) | Yapon kiritishini yoqadi/o‘chiradi |
| 変換 / 無変換 (Yapon klaviaturalari) | Yapon kiritishini yoqadi / o‘chiradi |
| 한/영 (Koreys) | Hangul ni yoqadi va o‘chiradi |
| 한자 (Koreys) | Hanja ga o‘giradi |

Koreys tilida, 한/영 va 한자 klaviaturangizda maxsus tugmalar bo‘ladimi yoki ko‘plab noutbuklar kabi ular uchun Right Alt va Right Ctrl yuboradimi, ishlaydi. Shuning uchun Right Alt va Right Ctrl u yerda oddiy o‘zgartiruvchilar emas va diktovka o‘rniga `Alt + Space` bilan yoqiladi/o‘chiriladi.

Klaviatura ko‘rsatkichi bir nechta klaviatura tartibi yoki kiritish usuli bo‘lgandan keyin yuqori panelning o‘ng tomonida paydo bo‘ladi. Kiritish tillarini almashtirish uchun uni bosing; Yapon tili hiragana uchun あ ni ko‘rsatadi. Agar sizda bir nechta klaviatura tartibi ham bo‘lsa, ular o‘rtasida aylanish uchun ko‘rsatkichni o‘ng tugma bilan bosing.

Yapon belgi tanlovlari orasidan tanlash uchun Yapon tiliga o‘ting, `nihongo` kabi so‘zni yozing, keyin `Space` ni ikki marta bosing. Tanlovingizni qabul qilish uchun `Enter` ni bosing.

### Bilish foydali

- Hangul, Zhuyin va Cangjie tugmalari, Dvorak, Colemak yoki AZERTY bilan Lotin harflarini yozganingizda ham, standart o‘rinlarida qoladi. Agar sizinkilar qolmasa, chunki siz Omarchy ning eski versiyasida Hangul yoki Chewing ni qo‘shgansiz, uning tugmalarini u yerga ko‘chirish uchun _Setup > Keyboard > Input Methods_ ostida uni tanlovdan olib tashlang va qayta tanlang. Omarchy siz allaqachon yozayotgan mexanizmni o‘z holiga qo‘yadi.
- `Ctrl + Space` Tmux va Herdr uchun mavjud bo‘lib qoladi va `Shift + CapsLock` compose tugmasi bo‘lib qoladi.
- `Super + I` siz allaqachon ishlatadigan har qanday Fcitx almashtirish tugmalari bilan birga ishlaydi va sizning maxsus almashtirish tugmalaringiz saqlanadi. Tezkor tugmani _Setup > Keyboard > Keybindings_ ostida bekor qilishingiz mumkin.
- Quick, Boshiamy va Array Cangjie bilan bir xil paketda keladi va _Input Methods_ tanlovchisida paydo bo‘ladi.
- Kiritish usullari va compose tugmasining ikkalasi ham har bir sessiyada allaqachon ishlayotgan [Fcitx5](https://fcitx-im.org/) xizmatida ishlaydi. Muqobil mexanizm tartiblari yoki tugmalari uchun uning sozlamalar vositasini `omarchy pkg add fcitx5-configtool` bilan o‘rnating va uni terminaldan ishga tushiring.

### Terminaldan

`omarchy setup keyboard` va `omarchy setup input` menyudagi bilan bir xil tanlovchilarni ochadi. Bitta tilni to‘g‘ridan-to‘g‘ri qo‘shish uchun `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` yoki `cangjie5` dan foydalaning.
