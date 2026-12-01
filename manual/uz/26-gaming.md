# O'yinlar

Omarchy faqat _pRoDUcTiVItY_ uchun emas, u mazza qilish uchun ham mo'ljallangan, o'yin o'ynashdan ko'ra mazaliroq nima bor? Omarchy o'yin imkoniyatlarining butun to'plami bilan birga keladi — mahalliy va retro o'yinlar uchun Steam va RetroArch, Steam bo'lmagan do'konlar uchun Epic Games Launcher, Battle.net, Lutris va Heroic, PC strimingi uchun Moonlight, bulutli o'yinlar uchun Xbox Cloud Gaming + NVIDIA GeForce NOW, shuningdek hech qachon eskirmaydigan Minecraft.

Valve'ning [proton moslik qatlami](https://en.wikipedia.org/wiki/Proton_(software)) ustidagi aql bovar qilmas ishi tufayli, hozir Linuxda o'ynash mumkin bo'lgan o'n minglab zamonaviy o'yinlar mavjud. Ha, aytgancha, [Steam Deck](https://store.steampowered.com/steamdeck/) aslida Archda ishlashini bilarmidingiz!

Barcha o'yin o'rnatuvchilari Omarchy menyusidagi (`Super + Space`) _O'rnatish > O'yinlar_ ostida joylashgan. Agar birortasini bekor qilmoqchi bo'lsangiz, _O'chirish > O'yinlar_ dan foydalaning. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris va Heroic faqat x86 mashinalarida taklif etiladi.

## Steam

Steamni Omarchy menyusidan (`Super + Space`) _O'rnatish > O'yinlar > Steam_ ni tanlab, [Steam](https://store.steampowered.com/) ni o'rnating.

Uni o'rnatganingizdan so'ng, Steamni `Super + Space` bilan ishga tushira olasiz.

E'tibor bering, Steam ishga tushishi 10-20 soniya vaqt olishi mumkin va u yuklanayotgani haqida hech qanday vizual ishora bermaydi.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) ni Omarchy menyusidan (`Super + Space`) _O'rnatish > O'yinlar > Epic Games Launcher_ ni tanlab o'rnating. Bu Epic'ning o'zining mahalliy Linux ishga tushirgichi bo'lib, hali preview bosqichida, va Windows o'yiniga birinchi marta kerak bo'lganda Protonni o'zi sozlab beradi. Fortnite kabi anti-cheatga tayanadigan o'yinlar Linuxda hali ishlamaydi.

## RetroArch

[RetroArch](https://www.retroarch.com/) ni Omarchy menyusidan (`Super + Space`) _O'rnatish > O'yinlar > RetroArch_ ni tanlab o'rnating. U libretro yadrolarining to'liq to'plami bilan birga keladi, shuning uchun barcha klassik tizimlar qamrab olingan.

RetroArch o'sha mukammal retro ko'rinish uchun chiroyli CRT Royale shaderi bilan to'liq oldindan sozlangan.

Boshlash uchun:

1. BIOS fayllaringizni `~/Games/bios` ga va ROMlaringizni `~/Games/roms` ga tashlang.
2. RetroArchni `Super + Space` bilan ishga tushiring va `retro` deb yozing.
3. `~/Games/roms` katalogini skanerlang va o'ynashga tayyorsiz.

Sevimli o'yiningizga ilovalarni ishga tushirgichda _O'rnatish > O'yinlar > RetroArch Game Launcher_ orqali alohida yozuv ham berishingiz mumkin, bu sizga yadro va ROM tanlash va `Super + Space` dan to'g'ridan-to'g'ri o'yinga sakrash imkonini beradi.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming veb-ilovasini Omarchy menyusidan (`Super + Space`) _O'rnatish > O'yinlar > Xbox Cloud Gaming_ ni tanlab o'rnating. Bu xizmat uchun "shunchaki" veb-ilova, lekin u tez ishga tushadi va 1080p da ajoyib ishlaydi.

Agar sizda allaqachon Xbox Game Pass bo'lsa, bu Fortnite va Linuxda mahalliy tarzda o'ynab bo'lmaydigan boshqa nomlarni o'ynashning mustahkam usuli.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Bulutli o'yin xizmati [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ni Omarchy menyusidan (`Super + Space`) _O'rnatish > O'yinlar > NVIDIA GeForce NOW_ ni tanlab o'rnating. Linuxda mahalliy tarzda mavjud bo'lmagan nomlarni o'ynashning yana bir ajoyib usuli.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraftni Omarchy menyusidan (`Super + Space`) _O'rnatish > O'yinlar > Minecraft_ ni tanlab o'rnating.

Steam kabi, e'tibor bering, tizimga kirgandan yoki ishga tushgandan so'ng keyingi ekran paydo bo'lguncha biroz vaqt ketishi mumkin va siz kutayotganingizda hech qanday ishora olmaysiz.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox kontrollerlari

Bluetooth Xbox kontrollerlari uchun yordamni Omarchy menyusidan (`Super + Space`) _O'rnatish > O'yinlar > Xbox Controllers_ ni tanlab o'rnating. Kontrollerlarni Bluetooth (`Super + Ctrl + B`) orqali ulang va ular barcha o'yinlaringizda ishlaydi. Agar kontrolleringizni USB-C kabeli bilan shunchaki simli ulayotgan bo'lsangiz, bu sizga kerak emas.

## Moonlight (PCdan o'yin strimingi)

[Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ni Omarchy menyusidan (`Super + Space`) _O'rnatish > O'yinlar > Moonlight_ ni tanlab o'rnating va siz [Sunshine](https://app.lizardbyte.dev/Sunshine/) ishlayotgan Windows PCdan o'yinlarni strim qilishingiz mumkin.

Agar Omarchy mashinangiz ham, masofaviy o'yin PC ham simli ulangan bo'lsa, tajribani mahalliy o'ynashdan farqlab bo'lmaydi. Ruxsatni mahalliy darajagacha ko'taring, yangilanishni 120Hz ga qo'ying va bitrateni maksimumga chiqaring — bu Linuxda Fortnite kabi raqobatbardosh shooterlarni o'ynashning eng yaxshi usuli.

Omarchy mashinasini `omarchy install service sunshine` buyrug'ini ishlatish orqali hostga ham aylantirishingiz mumkin, bu Sunshine ni o'rnatadi va LAN hamda Tailscale uchun Moonlight striming portlarini ochadi.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) ni Omarchy menyusidan (`Super + Space`) _O'rnatish > O'yinlar > Battle.net_ ni tanlab o'rnating. Bu sizga Diablo, Starcraft va World of Warcraft kabi nomlarni GE-Proton ostida ishlaydigan mustaqil o'rnatma sifatida beradi — Steam, Lutris yoki Heroic kerak emas.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows o'yinlari)

[Lutris](https://lutris.net/) ni Omarchy menyusidan (`Super + Space`) _O'rnatish > O'yinlar > Lutris_ ni tanlab o'rnating. Lutris — yuqorida o'z o'rnatuvchisi bo'lmagan EA va Ubisoft Connect kabi do'konlardan Windows o'yinlarini o'ynash usuli.

O'rnatish biroz noqulay va ba'zida hech narsa bo'lmayotgandek ko'rinadi — shunchaki sabr qiling, u fonda ishlamoqda.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) ni Omarchy menyusidan (`Super + Space`) _O'rnatish > O'yinlar > Heroic Launcher_ ni tanlab o'rnating. Heroic — GOG va Amazon Prime Gaming o'yinlari uchun ochiq manbali ishga tushirgich bo'lib, u Epic Games kutubxonangizni ham ishlata oladi.

Lutris kabi, u o'yinlarni o'rnatishda sekin va noqulay tuyulishi mumkin. Unga vaqt bering.
