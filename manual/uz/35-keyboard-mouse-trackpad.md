# Klaviatura, Sichqoncha, Trekpad

Klaviatura tartiblari va kiritish tillari Omarchy menyusidan (`Super + Space`) _Setup > Keyboard_ boʻlimi ostida tanlanadi. Klaviatura takrorlanish tezligi, koʻrsatkich sezgirligi, tabiiy aylantirish va trekpad imo-ishoralari kabi nozikroq sozlamalarning barchasi _Setup > Input_ boʻlimi ostida oʻrnatiladi, u kiritish sozlamalaringizni muharriringizda ochadi. U yerda oʻrnatgan har qanday sozlamangiz Omarchyʼning standart sozlamalari oʻrnini bosadi.

## Klaviatura tartiblari

Siz yozadigan tartiblarni, masalan, inglizcha va fransuzchani, _Setup > Keyboard > Layouts_ boʻlimi ostida tanlang. Tanlovlar oʻrnatuvchi taklif qilganlari bilan bir xil. Bir nechta tartib boʻlsa, ular orasida almashish uchun `Super + I` ni bosing va orqaga qaytish uchun `Super + Shift + I` ni bosing yoki yuqori panelning oʻng tomonida paydo boʻladigan klaviatura koʻrsatkichidan foydalaning.

## Klaviatura, sichqoncha va trekpadni sozlash

Hyprland barcha kiritish qurilmalaringizni batafsil sozlash imkonini beradi. Klaviatura takrorlanishini tovush tezligidan ham tez qilishingiz yoki trekpadni tabiiy aylantirishdan foydalanadigan qilishingiz mumkin. _Setup > Input_ boʻlimi ostiga nima kiritish kerakligiga misol:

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

Hyprland wikiʼsida [barcha kiritish parametrlarini koʻrishingiz](https://wiki.hypr.land/Configuring/Basics/Variables/#input) mumkin.

### Compose tugmasi

CapsLock odatdagi Caps Lock sifatida ishlaydi, `Shift + CapsLock` esa compose tugmasi boʻlib, u [tezkor emojilar](10-hotkeys.md#quick-emojis) va [boshqa toʻldirishlar](10-hotkeys.md#quick-completions)ni boshlaydigan tugmadir. Agar compose tugmasi boshqa joyda boʻlishini istasangiz, `kb_options` dagi `omarchy:shift_caps_compose` ni almashtiring. Masalan, bu compose tugmasini Right Alt ga koʻchiradi:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt ni Super sifatida ishlatish

Baʼzi klaviaturalarda Windows yoki Cmd tugmasini Super sifatida ishlatish qulay emas. Uni quyidagi oʻzgartirish bilan Alt ga almashtirishingiz mumkin:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funksiya tugmalari

Noutbuk klaviaturasining yuqori qatori standart boʻyicha media tugmalarini (ovoz balandligi, yorqinlik va boshqalar) yuboradi, `Fn` ni bosib turish esa F1-F12 ni beradi. `Fn + Esc` uni yana bosguningizcha teskari tartibda qulflaydi.

Koʻpchilik klaviaturalar bu qulfni oʻzlari eslab qoladi. ASUS noutbuklari va Apple uslubidagi klaviaturalar uni Linux ga qoldiradi, Linux esa ularni har bir yuklanishda media tugmalarida ishga tushiradi. Buning oʻrniga ular F1-F12 da boshlanishi uchun `omarchy device keyboard toprow fnkeys` ni ishga tushiring (orqaga qaytish uchun `omarchy device keyboard toprow mediakeys` ni). Baʼzi noutbuklarda u qayta yuklangandan keyin kuchga kiradi. Apple Silicon Mac lar oʻz sozlamalarini saqlaydi.

## Trekpad imo-ishoralari

Ish stolida harakatlanish uchun trekpadni suring:

| Imo-ishora | Amal |
| --- | --- |
| Uch barmoq chapga / oʻngga | Oldingi / keyingi ish maydoni, boʻshlarini ham qoʻshib |
| Uch barmoq yuqoriga | AI konsolini yoqish/oʻchirish |
| Uch barmoq pastga | Omarchy menyusini ochish |
| Toʻrt barmoq chapga / oʻngga | Faol oynani oldingi / keyingi ish maydoniga koʻchirish |
| Toʻrt barmoq pastga | Toʻliq ekranni yoqish/oʻchirish |

Birini oʻzgartirish uchun, oʻzingizning [sensor panel imo-ishorangizni](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) qoʻshishdan oldin uni _Setup > Input_ boʻlimi ostida bekor qiling, chunki Hyprland bir xil barmoqlar va yoʻnalishda ikkita imo-ishorani qabul qilmaydi:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchyʼning barcha imo-ishoralarini oʻchirish uchun Omarchyʼning standart sozlamalari yuklanishidan oldin `~/.config/hypr/hyprland.lua` faylining yuqori qismiga yaqin joyda `omarchy_default_gestures = false` ni oʻrnating.

Haptik sensor panelli Dell XPS noutbuklarida bosish kuchini _Trigger > Hardware > Touchpad Haptics_ boʻlimi ostida past, oʻrta yoki yuqori qilib ham oʻrnatishingiz mumkin.

## Xitoycha, yaponcha va koreyscha yozish

Bu tillar kiritish usuli orqali yoziladi: siz odatdagi klaviaturada tovushlar yoki chiziqlarni yozasiz, kiritish usuli esa ularni belgilarga aylantiradi. Omarchy siz uchun bittasini sozlaydi va har bir tilga bir xil almashtirish tezkor tugmalarini beradi.

### Uni sozlash

Oʻrnatishda oʻrnatuvchi klaviaturangizni soʻraganda yaponcha, koreyscha, xitoycha (Simplified, Pinyin), Taiwan (Zhuyin) yoki Hong Kong (Cangjie) ni tanlang. Omarchy klaviaturani va mos kiritish usulini avtomatik sozlaydi, shu jumladan oflayn birinchi yuklash sozlamasi paytida ham.

| Oʻrnatuvchi tanlovi | Kiritish usuli |
| --- | --- |
| Yaponcha | Mozc |
| Yaponcha (US keyboard) | US klaviatura tartibiga ega Mozc |
| Koreyscha | Standart ikki toʻplamli Hangul |
| Xitoycha (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, uning standart Zhuyin tartibida |
| Hong Kong (Cangjie) | Cangjie, Hong Kong belgi shakllari bilan |

Oʻrnatishdan keyin _Setup > Keyboard > Input Methods_ boʻlimi ostida kiritish usullarini qoʻshing yoki olib tashlang. _Layouts_ kabi, tanlovchi Omarchy menyusi ichida hozirgi tanlovlaringiz belgilangan holda ochiladi. Tanlovni yoqish/oʻchirish uchun bosing yoki `Enter` ni bosing, har bir oʻzgartirish darhol qoʻllaniladi. Kiritish usulini tanlovdan chiqarish uni oʻchirmasdan turib sikldan olib tashlaydi va klaviatura tartibi mavjud boʻlib qoladi.

Kiritish tilini tanlash ish stoli tilini oʻzgartirmaydi. Aksincha, _Setup > Region > Language_ boʻlimi ostida yaponcha, koreyscha yoki xitoychani tanlash, sizda hali hech biri boʻlmasa, uning kiritish usulini qoʻshadi.

### Yozayotganingizda almashtirish

Yozish lotin rejimida boshlanadi.

| Tugma | U nima qiladi |
| --- | --- |
| `Super + I` | Keyingi kiritish usuli yoki klaviatura tartibiga oʻtadi |
| `Super + Shift + I` | Orqaga oʻtadi, shuning uchun uchtasi sozlangan boʻlsa, ikkita qoʻshni oʻrtasida harakatlanishingiz mumkin |
| `Shift` ni oʻzini bir marta bosing | Pinyin kabi kiritish usulidan lotin harflariga chiqadi va keyingi bosishda yana qaytadi, Sogou, Microsoft Pinyin va macOS ishlagani kabi. `Shift` plus harf hali ham katta harf yozadi. |
| 全角/半角 (yaponcha klaviaturalar) | Yaponcha kiritishni yoqadi/oʻchiradi |
| 変換 / 無変換 (yaponcha klaviaturalar) | Yaponcha kiritishni yoqadi / oʻchiradi |
| 한/영 (koreyscha) | Hangul ni yoqadi va oʻchiradi |
| 한자 (koreyscha) | Hanja ga oʻgiradi |

Koreyschada 한/영 va 한자 klaviaturangizda alohida tugmalar boʻladimi yoki koʻplab noutbuklar qilgani kabi ular uchun Right Alt va Right Ctrl yuboradimi, ishlayveradi. Shuning uchun Right Alt va Right Ctrl u yerda oddiy oʻzgartiruvchi tugmalar emas va diktovka buning oʻrniga `Alt + Space` bilan yoqiladi/oʻchiriladi.

Klaviatura koʻrsatkichi sizda birdan ortiq klaviatura tartibi yoki kiritish usuli boʻlgach, yuqori panelning oʻng tomonida paydo boʻladi. Kiritish tillarini almashtirish uchun uni bosing; yaponcha hiragana uchun あ ni koʻrsatadi. Agar sizda bir nechta klaviatura tartibi ham boʻlsa, ularni almashtirish uchun koʻrsatkichni oʻng tugma bilan bosing.

Yaponcha belgi tanlovlari orasidan tanlash uchun yaponchaga oʻting, `nihongo` kabi soʻzni yozing, keyin `Space` ni ikki marta bosing. Tanlovingizni qabul qilish uchun `Enter` ni bosing.

### Bilish foydali

- Hangul, Zhuyin va Cangjie tugmalari lotin harflarini Dvorak, Colemak yoki AZERTY bilan yozganingizda ham standart oʻrinlarida qoladi. Agar siznikilar qolmasa, chunki siz Omarchyʼning eski versiyasida Hangul yoki Chewing ni qoʻshgansiz, uning tugmalarini u yerga koʻchirish uchun uni _Setup > Keyboard > Input Methods_ boʻlimi ostida tanlovdan chiqaring va qayta tanlang. Omarchy siz allaqachon yozayotgan dvigatelni oʻz holicha qoldiradi.
- `Ctrl + Space` Tmux va Herdr uchun mavjud boʻlib qoladi, `Shift + CapsLock` esa compose tugmasi boʻlib qoladi.
- `Super + I` siz allaqachon ishlatadigan har qanday Fcitx almashtirish tugmalari bilan birga ishlaydi va sizning maxsus almashtirish tugmalaringiz saqlanadi. Tezkor tugmani _Setup > Keyboard > Keybindings_ boʻlimi ostida bekor qilishingiz mumkin.
- Quick, Boshiamy va Array Cangjie bilan bir xil paketda keladi va _Input Methods_ tanlovchisida paydo boʻladi.
- Kiritish usullari va compose tugmasi ikkalasi ham har bir sessiyada allaqachon ishlayotgan [Fcitx5](https://fcitx-im.org/) xizmatida ishlaydi. Muqobil dvigatel tartiblari yoki tugmalari uchun uning sozlamalar vositasini `omarchy pkg add fcitx5-configtool` bilan oʻrnating va uni terminaldan ishga tushiring.

### Terminaldan

`omarchy setup keyboard` va `omarchy setup input` menyudagi bilan bir xil tanlovchilarni ochadi. Bitta tilni toʻgʻridan-toʻgʻri qoʻshish uchun `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` yoki `cangjie5` dan foydalaning.
