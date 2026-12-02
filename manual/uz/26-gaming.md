# O‘yinlar

Omarchy faqat _pRoDUcTiVItY_ uchun emas, u ko‘ngil ochish uchun ham, o‘yin o‘ynashdan ko‘ra qiziqarliroq nima bor? Omarchy o‘yin imkoniyatlarining butun to‘plami bilan keladi — native va retro o‘yinlar uchun Steam va RetroArch, Epic Games Launcher, Battle.net, Lutris va Steam bo‘lmagan do‘konlar uchun Heroic, PC strimingi uchun Moonlight, bulutli o‘yinlar uchun Xbox Cloud Gaming + NVIDIA GeForce NOW, shuningdek doimo dolzarb Minecraft.

Valve’ning [Proton moslik qatlami](https://en.wikipedia.org/wiki/Proton_(software)) ustidagi ajoyib ishi tufayli, hozir Linux’da o‘ynash mumkin bo‘lgan o‘n minglab zamonaviy o‘yinlar bor. Oh, va [Steam Deck](https://store.steampowered.com/steamdeck/) aslida Arch’da ishlashini bilarmidingiz!

Barcha o‘yin o‘rnatuvchilari Omarchy menyusidagi _O‘rnatish > O‘yinlar_ ostida joylashgan (`Super + Space`). Agar birortasini bekor qilmoqchi bo‘lsangiz, _Olib tashlash > O‘yinlar_ dan foydalaning. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris va Heroic faqat x86 mashinalarida taklif etiladi.

## Steam

[Steam](https://store.steampowered.com/) ni Omarchy menyusidan (`Super + Space`) _O‘rnatish > O‘yinlar > Steam_ ni tanlab o‘rnating.

O‘rnatganingizdan so‘ng, Steam ni `Super + Space` bilan ishga tushira olasiz.

E’tibor bering, Steam ishga tushishi 10-20 soniya davom etishi mumkin va u yuklanayotgani haqida hech qanday vizual bildirish bermaydi.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) ni Omarchy menyusidan (`Super + Space`) _O‘rnatish > O‘yinlar > Epic Games_ ni tanlab o‘rnating. Bu Epic’ning o‘zining native Linux launcheri, hali ham preview bosqichida, va Windows o‘yini unga birinchi marta kerak bo‘lganda Proton ni o‘zi sozlaydi. Fortnite kabi anti-cheat’ga tayanadigan o‘yinlar hali Linux’da ishlamaydi.

## RetroArch

[RetroArch](https://www.retroarch.com/) ni Omarchy menyusidan (`Super + Space`) _O‘rnatish > O‘yinlar > RetroArch_ ni tanlab o‘rnating. U libretro yadrolarining to‘liq to‘plami bilan keladi, shuning uchun barcha klassik tizimlar qamrab olingan.

RetroArch o‘sha mukammal retro ko‘rinish uchun chiroyli CRT Royale shaderi bilan to‘liq oldindan sozlangan.

Boshlash uchun:

1. BIOS fayllaringizni `~/Games/bios` ga va ROM’laringizni `~/Games/roms` ga tashlang.
2. RetroArch ni `Super + Space` bilan ishga tushiring va `retro` deb yozing.
3. `~/Games/roms` katalogini skanerlang va o‘ynashga tayyorsiz.

Sevimli o‘yiningizga _O‘rnatish > O‘yinlar > RetroArch Game Launcher_ yordamida ilova ishga tushirgichida alohida yozuv ham berishingiz mumkin, bu sizga yadro va ROM tanlash va `Super + Space` dan to‘g‘ridan-to‘g‘ri o‘yinga o‘tish imkonini beradi.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming veb-ilovasini Omarchy menyusidan (`Super + Space`) _O‘rnatish > O‘yinlar > Xbox Cloud Gaming_ ni tanlab o‘rnating. Bu xizmat uchun "shunchaki" veb-ilova, lekin u tez ishga tushadi va 1080p’da ajoyib ishlaydi.

Agar sizda allaqachon Xbox Game Pass bo‘lsa, bu Fortnite va Linux’da native tarzda ishga tushirib bo‘lmaydigan boshqa o‘yinlarni o‘ynashning mustahkam usuli.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Bulutli o‘yin xizmati [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ni Omarchy menyusidan (`Super + Space`) _O‘rnatish > O‘yinlar > NVIDIA GeForce NOW_ ni tanlab o‘rnating. Linux’da native tarzda mavjud bo‘lmagan o‘yinlarni o‘ynashning yana bir ajoyib usuli.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraft ni Omarchy menyusidan (`Super + Space`) _O‘rnatish > O‘yinlar > Minecraft_ ni tanlab o‘rnating.

Steam kabi, e’tibor bering, tizimga kirganingizdan yoki ishga tushirganingizdan keyin keyingi ekran paydo bo‘lishi biroz vaqt olishi mumkin va siz kutayotganingizda hech qanday bildirish olmaysiz.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Bluetooth Xbox controllerlari uchun qo‘llab-quvvatlashni Omarchy menyusidan (`Super + Space`) _O‘rnatish > O‘yinlar > Xbox Controllers_ ni tanlab o‘rnating. Controllerlarni Bluetooth orqali ulang (`Super + Ctrl + B`) va ular barcha o‘yinlaringizda ishlaydi. Agar controllingizni USB-C kabeli bilan ulayotgan bo‘lsangiz, bunga hojat yo‘q.

## Moonlight (PC’dan o‘yin strimingi)

[Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ni Omarchy menyusidan (`Super + Space`) _O‘rnatish > O‘yinlar > Moonlight_ ni tanlab o‘rnating va siz [Sunshine](https://app.lizardbyte.dev/Sunshine/) ishlayotgan Windows PC’dan o‘yinlarni strim qilishingiz mumkin.

Agar Omarchy mashinangiz ham, uzoqdagi o‘yin PC ham sim bilan ulangan bo‘lsa, tajriba mahalliy o‘ynashdan farq qilmaydi. Rezolyutsiyani native darajaga ko‘taring, yangilanish tezligini 120Hz ga sozlang va bitrate ni maksimumga chiqaring — bu Linux’da Fortnite kabi raqobatbardosh shooterlarni o‘ynashning eng yaxshi usuli.

Omarchy mashinasini `omarchy install service sunshine` ni ishga tushirib hostga aylantirishingiz ham mumkin, bu Sunshine ni o‘rnatadi va LAN hamda Tailscale uchun Moonlight striming portlarini ochadi.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) ni Omarchy menyusidan (`Super + Space`) _O‘rnatish > O‘yinlar > Battle.net_ ni tanlab o‘rnating. Bu sizga Diablo, Starcraft va World of Warcraft kabi o‘yinlarni GE-Proton ostida ishlaydigan alohida o‘rnatma sifatida beradi — Steam, Lutris yoki Heroic kerak emas.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows o‘yinlari)

[Lutris](https://lutris.net/) ni Omarchy menyusidan (`Super + Space`) _O‘rnatish > O‘yinlar > Lutris_ ni tanlab o‘rnating. Lutris — yuqorida o‘z o‘rnatuvchisiga ega bo‘lmagan EA va Ubisoft Connect kabi do‘konlardan Windows o‘yinlarini o‘ynash usuli.

O‘rnatish biroz noqulay va ba’zida hech narsa bo‘lmayotgandek tuyuladi — shunchaki sabr qiling, u fonda ishlayapti.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) ni Omarchy menyusidan (`Super + Space`) _O‘rnatish > O‘yinlar > Heroic Launcher_ ni tanlab o‘rnating. Heroic — GOG va Amazon Prime Gaming o‘yinlari uchun ochiq manbali launcher va u Epic Games kutubxonangizni ham ishga tushira oladi.

Lutris kabi, o‘yinlarni o‘rnatayotganda sekin va noqulay tuyulishi mumkin. Unga vaqt bering.
