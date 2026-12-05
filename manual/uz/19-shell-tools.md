# Shell vositalari

Standart Linux vositalaridan tashqari, Omarchy bir qator takomillashtirilgan shell vositalari bilan ham keladi. Mana asosiylari.

## fzf

[fzf](https://junegunn.github.io/fzf/) `ff` taxallusi orqali fayllarni noaniq qidirish imkonini beradi. Istalgan katalogga o'ting, `ff` deb yozing va o'ng tomonda torayib borayotgan fayllar oldindan ko'rinishini ko'rib turgan holda, shu daraxtdagi istalgan faylni noaniq qidiruv bilan topa olasiz.

Buyruqlar tarixingizni fzf bilan noaniq qidirish uchun `Ctrl + R` dan foydalanishingiz mumkin.

Neovimda xuddi shunday noaniq fayl qidiruvchisi `Space Space` da o'rnatilgan.

To'liq qo'llanmani `man fzf` orqali topishingiz mumkin.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) — cd o'rnini bosuvchi vosita. U siz bo'lgan kataloglarni eslab qoladi, shuning uchun keyingi safar ularga osonroq o'ta olasiz. Aytaylik, bir marta `cd ~/.config/omarchy` qilasiz. Keyingi safar shunchaki `cd omarchy` (yoki hatto `cd oma`) qilsangiz kifoya, Zoxide sizni to'g'ridan-to'g'ri o'sha yerga olib boradi.

To'liq qo'llanmani `man zoxide` orqali topishingiz mumkin.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) `rg <pattern> <path>` yordamida fayllar mazmunini qidiradi, masalan, app katalogidagi `Controller` ning barcha tilga olinishini topish uchun `rg Controller app/`.

Bu vositadan Neovimda `Space S G` yozganingizda ham foydalaniladi.

To'liq qo'llanmani `man rg` orqali topishingiz mumkin.

## eza

[eza](https://eza.rocks/) — ls o'rnini bosuvchi vosita. U sizga ko'proq ma'lumot, rang va piktogrammalarga ega katalog ro'yxatlarini beradi. Standart holatda eza ls sifatida taxallus qilingan. Ikki daraja chuqurlikdagi ichki joylashuv ro'yxatini olish uchun `lt` dan ham foydalanishingiz mumkin. `lsa` sizga yashirin fayllarni ham o'z ichiga olgan ro'yxatni beradi. `lta` esa yashirin fayllar bilan ichki joylashgan ro'yxatni beradi.

To'liq qo'llanmani `man eza` orqali topishingiz mumkin.

## fd

[fd](https://github.com/sharkdp/fd) — foydalanish osonroq bo'lgan `find` o'rnini bosuvchi vosita. Joriy daraxt ichida `person.rb` nomli faylni topish uchun `fd person.rb` dan foydalaning. `fd person.rb /` butun fayl tizimini qidiradi. `fd person.rb / -H` butun fayl tizimini, jumladan, yashirin kataloglarni ham qidiradi.

To'liq qo'llanmani `man fd` orqali topishingiz mumkin.

## bat

[bat](https://github.com/sharkdp/bat) — sintaksisni ajratib ko'rsatish, qator raqamlari va sahifalashga ega `cat`. `bat somefile.rb` ni ishga tushiring, shunda nima uchun orqaga qaytish qiyinligini tushunasiz. U boshqa joylarda ham siz uchun jimgina ishlamoqda: man sahifalaringizni ranglaydigan ham, `ff` dagi oldindan ko'rinishlarni chizadigan ham o'sha.

To'liq qo'llanmani `man bat` orqali topishingiz mumkin.

## tldr

[tldr](https://tldr.sh/) — bitta ham misol ko'rsatishdan oldin uch ekran tarix bilan ochiladigan man sahifalariga qarshi dori. `tldr tar` sizga aslida istagan bir hovuch chaqiruvlaringizni beradi.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) YouTube va yana yuzlab boshqa saytlardan video yuklab oladi. `yt-dlp <url>` mavjud eng yaxshi sifatni joriy katalogga tortib oladi.

To'liq qo'llanmani `man yt-dlp` orqali topishingiz mumkin.

## try

[try](https://github.com/tobi/try) sana belgisi qo'yilgan kataloglar bilan dasturlash tajribalarini boshqarishni osonlashtiradi. Barcha tajribalar `~/Work/tries` da yashaydi va ularga `try` orqali kirishingiz mumkin.

Omarchy loyihaning `bin/` katalogini `PATH` ga avtomatik qo'shmaydi. Ishonchli loyihaga oid mahalliy vositalarni `bin/rails` yoki `./bin/dev` kabi aniq nisbiy yo'l bilan ishga tushiring.
