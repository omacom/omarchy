# Qobiq vositalari

Standart Linux vositalaridan tashqari, Omarchy terminalda yozadigan buyruq satri — qobiq uchun bir qator takomillashtirilgan vositalarni ham o'z ichiga oladi. Mana asosiylari.

| Vosita | Nima qiladi |
| --- | --- |
| `ff` (fzf) | Fayllarni taxminiy qidirish |
| `cd` (Zoxide) | Tashrif buyurgan kataloglaringizga o'tish |
| `rg` (ripgrep) | Fayllar tarkibini qidirish |
| `ls` (eza) | Kataloglarni ro'yxatlash |
| `fd` | Fayllarni nomi bo'yicha topish |
| `bat` | Faylni sintaksis yoritilishi bilan ko'rsatish |
| `tldr` | Har qanday buyruq uchun qisqa misollar |
| `yt-dlp` | Videoni yuklab olish |
| `try` | Dasturlash tajribalarini tartibda saqlash |

## fzf

[fzf](https://junegunn.github.io/fzf/) sizga `ff` taxallusi orqali fayllarni taxminiy qidirish imkonini beradi. Har qanday katalogga o'ting, `ff` deb yozing, shunda o'ng tomonda toraytirib borayotgan fayllaringizning oldindan ko'rinishini ko'rib turib, o'sha daraxtdagi istalgan faylga taxminiy qidiruv orqali yo'l topa olasiz.

`Ctrl + R` yordamida fzf orqali buyruqlar tarixingizni taxminiy qidirishingiz mumkin.

Neovim'da ham xuddi shunday taxminiy fayl qidiruvchi `Space Space` da o'rnatilgan.

To'liq qo'llanmani `man fzf` orqali topishingiz mumkin.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) — cd o'rnini bosuvchi vosita. U siz tashrif buyurgan kataloglarni eslab qoladi, shunda keyingi safar ularga osonroq o'ta olasiz. Aytaylik, bir marta `cd ~/.config/omarchy` qilasiz. Keyingi safar shunchaki `cd omarchy` (hatto faqat `cd oma`) qilsangiz kifoya, Zoxide sizni to'g'ridan-to'g'ri o'sha yerga olib boradi.

To'liq qo'llanmani `man zoxide` orqali topishingiz mumkin.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) `rg <pattern> <path>` yordamida fayllar tarkibini qidiradi, masalan, app katalogidagi `Controller` ning barcha eslatmalarini topish uchun `rg Controller app/`.

Ushbu vositadan Neovim ham siz `Space S G` deb yozganingizda foydalanadi.

To'liq qo'llanmani `man rg` orqali topishingiz mumkin.

## eza

[eza](https://eza.rocks/) — ls o'rnini bosuvchi vosita. U sizga katalog ro'yxatlarini ko'proq ma'lumot, ranglar va piktogrammalar bilan beradi. Sukut bo'yicha eza ls sifatida taxallus qilingan. Shuningdek, ikki daraja chuqurlikdagi ichki joylashuv ro'yxatini olish uchun `lt` dan foydalanishingiz mumkin. `lsa` sizga yashirin fayllarni ham o'z ichiga olgan ro'yxatni beradi. `lta` esa yashirin fayllar bilan ichki joylashgan ro'yxatni beradi.

To'liq qo'llanmani `man eza` orqali topishingiz mumkin.

## fd

[fd](https://github.com/sharkdp/fd) — `find` ning foydalanish osonroq bo'lgan o'rnini bosuvchisi. Joriy daraxt ichida `person.rb` nomli faylni topish uchun `fd person.rb` dan foydalaning. `fd person.rb /` butun fayl tizimini qidiradi. `fd person.rb / -H` butun fayl tizimini, jumladan yashirin kataloglarni ham qidiradi.

To'liq qo'llanmani `man fd` orqali topishingiz mumkin.

## bat

[bat](https://github.com/sharkdp/bat) — sintaksisni yoritish, qator raqamlari va sahifalash imkoniyatiga ega `cat`. `bat somefile.rb` ni ishga tushiring, shunda nima uchun ortga qaytish qiyinligini ko'rasiz. U boshqa joylarda ham siz uchun jimgina ishlamoqda: man sahifalaringizni (siz `man` bilan ochadigan qo'llanmalarni) bo'yaydigan ham, `ff` dagi oldindan ko'rishlarni chiqaradigan ham aynan u.

To'liq qo'llanmani `man bat` orqali topishingiz mumkin.

## tldr

[tldr](https://tldr.sh/) — sizga bitta misol ko'rsatishdan oldin uch ekran tarix bilan ochiladigan man sahifalariga qarshi dori. `tldr tar` sizga aslida istagan bir hovuch chaqiruvlaringizni beradi.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) YouTube va yuzlab boshqa saytlardan video yuklab oladi. `yt-dlp <url>` mavjud eng yaxshi sifatni joriy katalogga tortib oladi.

To'liq qo'llanmani `man yt-dlp` orqali topishingiz mumkin.

## try

[try](https://github.com/tobi/try) sana muhri bosilgan kataloglar bilan dasturlash tajribalarini boshqarishni osonlashtiradi. Barcha tajribalar `~/Work/tries` da yashaydi va ularga `try` orqali kirishingiz mumkin.

## Loyihaning bin kataloglari

Omarchy loyihaning `bin/` katalogini `PATH` ga avtomatik qo'shmaydi. Ishonchli loyihaga oid mahalliy vositalarni `bin/rails` yoki `./bin/dev` kabi aniq nisbiy yo'l bilan ishga tushiring.
