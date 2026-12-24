# Tarmoq

Wi-Fi ga ulanish uchun [yuqori paneldagi](09-the-top-bar.md) tarmoq belgisini bosing yoki `Super + Ctrl + N` tugmalarini bosing. O‘sha panel Wi-Fi tarmoqlarini qidiradi, signal kuchini ko‘rsatadi va ulanadi. Ethernet uchun hech narsa kerak emas: kabelni ulang va u ishlaydi.

Agar terminalda qolishni afzal ko‘rsangiz, `nmtui` xuddi shu boshqaruvlarni beradi, shuningdek `omarchy network` buyruqlar guruhi ham bor, u [quyida](#networking-from-the-terminal) yoritilgan. Bularning barchasi ortida standart Linux tarmoq xizmati — NetworkManager turadi.

## Mehmonxona va aeroport Wi-Fi siga kirish

Mehmonxonalar, aeroportlar va qahvaxonalar ko‘pincha Wi-Fi lariga qo‘shilishga ruxsat beradi, lekin veb-sahifada kirishingiz yoki shartlarini qabul qilishingizgacha internetni bloklaydi. Omarchy tarmoq shunday qilganini payqaydi.

1. Tarmoq panelidan (`Super + Ctrl + N`) odatdagidek tarmoqqa ulaning.
2. Tarmoq _Kirish talab qilinadi_ deb belgilanadi va panel _Tarmoqqa kirish_ tugmasini ko‘rsatadi. Uni bosing.
3. Tarmoqning kirish sahifasi kichik suzuvchi oynada ochiladi. Kiring yoki shartlarni qabul qiling.
4. Onlayn bo‘lishingiz bilan oyna o‘zi yopiladi.

Agar siz [Tailscale](#tailscale) chiqish tugunidan foydalansangiz, Omarchy kirish paytida uni to‘xtatib turadi, chunki kirish sahifasiga tunnel orqali yetib bo‘lmaydi, va onlayn bo‘lishingiz bilan o‘sha chiqish tugunini qayta yoqadi. Bildirishnoma ikkala holatda ham sizga xabar beradi.

Agar buning o‘rniga panelda _Internetga kirish cheklangan_ deb yozilsa, tarmoqda taklif qiladigan kirish sahifasi yo‘q. U ulangan, lekin uning ortidagi internet javob bermayapti.

## Wi-Fi ingizni ulashish

Uzoq parolni ovoz chiqarib o‘qish o‘rniga, Wi-Fi da turganingizda Omarchy menyusida (`Super + Space`) _Sozlash > Tarmoq > QR Code_ ni ishga tushiring. Bu ekranga QR kod chiqaradi, uni istalgan telefon kamerasi skanerlab qo‘shilishi mumkin. Bu borligini bilgach, o‘ylaganingizdan ko‘proq ishlatadigan narsalardan biri.

Agar sizga aynan parolning o‘zi kerak bo‘lsa, `omarchy network password <interface>` uni chop etadi.

## Ish va universitet Wi-Fi si

eduroam yoki ish Wi-Fi si uchun muassasangizning Linux uchun sozlash ko‘rsatmalariga amal qiling. U taqdim etgan ulanish profilidan foydalaning yoki NetworkManager da u ko‘rsatgan autentifikatsiya usuli, ishonchli sertifikat va server nomini sozlang.

Omarchy tarmoq paneli va uning Wi-Fi buyrug‘i foydalanuvchi nomi va parol iborasidan PEAP/MSCHAPv2 profili yaratishi mumkin. Ikkalasi ham server sertifikati sozlamalarini bo‘sh qoldiradi, shuning uchun kompyuteringiz tarmoq muassasangizga tegishli ekanini tekshira olmaydi.

## Yashirin tarmoqlar

Nomini efirga uzatmaydigan tarmoq ro‘yxatda bo‘lmaydi, shuning uchun unga terminaldan nomi orqali qo‘shilasiz:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Agar so‘ralsa, Wi-Fi parolini kiriting. NetworkManager ulanishni keyingi safar uchun saqlaydi.

## Ethernet da statik IP

Ethernet manzilini avtomatik oladi. Agar sizga qattiq belgilangan manzil kerak bo‘lsa, masalan server uchun yoki DHCP siz tarmoq uchun, uni terminaldan o‘rnating:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` avtomatik manzillashni tiklaydi, `omarchy network ethernet status` esa ulanish tezligi va joriy manzilni ko‘rsatadi. Agar `--dns` bilan DNS o‘rnatsangiz, simli profil o‘sha sozlamani saqlaydi. Butun tizim bo‘ylab avtomatik DNS ni tiklash uchun _Sozlash > Tarmoq > DNS > DHCP_ ni tanlang.

## Terminaldan tarmoq bilan ishlash

Tarmoq paneli qiladigan hamma narsaning buyrug‘i bor, bu sizning agentingiz ham foydalanadigan narsadir:

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy network wifi status` | Radio, ulanish, signal, diapazon va IP |
| `omarchy network wifi list --rescan` | Yaqin atrofdagi tarmoqlar (saqlanganlari uchun `--known`) |
| `omarchy network wifi connect <ssid>` | Tarmoqqa qo‘shilish |
| `omarchy network wifi disconnect` | Joriy tarmoqdan chiqish |
| `omarchy network wifi forget <ssid>` | Saqlangan tarmoqni o‘chirish |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radiosi |
| `omarchy network ethernet status` | Simli interfeyslar, ulanish tezligi va IP |
| `omarchy network ethernet static`, `dhcp` | Qattiq belgilangan yoki avtomatik manzil |

Ularning ko‘pchiligiga skript o‘qiy oladigan chiqish uchun `--json` qo‘shing.

## DNS

Omarchy tarmog‘ingiz DHCP orqali beradigan DNS dan foydalanadi. Buni butun kompyuter uchun _Sozlash > Tarmoq > DNS_ ostida o‘zgartirishingiz mumkin, u yerda Cloudflare va Google bir marta bosish bilan mavjud. O‘zingizning serverlaringizni kiritish uchun _Maxsus_ ni tanlang.

Terminaldan `omarchy dns` joriy provayderni chop etadi va `omarchy dns Cloudflare` bitta provayderni o‘rnatadi.

## Wi-Fi diapazonini belgilab qo‘yish

Agar router ingiz 2.4GHz, 5GHz va 6GHz ni bitta tarmoq nomiga qo‘ysa, noutbukingiz ba’zan sekiniga yopishib oladi. `omarchy network band` qaysi diapazonda ekaningizni ko‘rsatadi va `omarchy network band 5` uni belgilab qo‘yadi. Unga yana o‘zi tanlashiga ruxsat berish uchun `auto` dan foydalaning.

Bu muayyan kirish nuqtasini emas, diapazonni belgilaydi, shuning uchun siz AP lar orasida odatdagidek rouming qilishda davom etasiz.

## U qanchalik tez?

_Ishga tushirish > Tezlik testi > Tarmoq tezligi testi_ haqiqiy yuklash va yuborish tezligingizni bir juft terish moslamalari bilan o‘lchaydi. Terminaldan bu `omarchy network speedtest down` yoki `up`. U Omarchy ning o‘z xizmatiga nisbatan o‘lchaydi va faqat o‘zining test uzatishlarini hisoblaydi, shuning uchun bir vaqtning o‘zida ishlayotgan boshqa yuklab olishlar natijani sekinlashtirishi mumkin, lekin unga qo‘shilmaydi. (Agar siz boshqa tor joyni taqqoslayotgan bo‘lsangiz, o‘sha menyuda uning yonida disk tezligi testi ham bor.)

## Kompyuteringiz nomini o‘zgartirish

Kompyuteringiz nomi — boshqa kompyuterlar tarmoqda va Tailscale da ko‘radigan nomdir. Siz uni sozlash paytida tanlagansiz va uni Omarchy menyusidagi _Sozlash > Tarmoq > Kompyuter nomi_ bilan yoki terminalda `omarchy setup hostname workshop` bilan o‘zgartirasiz.

Nom harflar, raqamlar va defislardan foydalanishi mumkin, uzunligi 63 belgigacha bo‘lishi mumkin va defis bilan boshlanishi yoki tugashi mumkin emas.

## Firewall

Firewall sukut bo‘yicha yoqilgan va barcha kiruvchi trafikni bloklaydi, bitta istisno bilan: 53317-port, shuning uchun LocalSend fayl almashish (qarang [GUI lar](20-guis.md)) qutidan chiqqan holda ishlaydi.

SSH, ya’ni ushbu kompyuterga masofadan kirish, siz uni _Sozlash > Xavfsizlik > SSH > SSH orqali kirishga ruxsat berish_ bilan yoqmaguningizcha o‘chiq, bu xizmatni ishga tushiradi, 22-portni qo‘pol kuchga qarshi tezlik cheklovi bilan ochadi va kalitga ruxsat beradi. Docker ham qulflangan, shuning uchun konteynerlar tasodifan o‘zlarini dunyoga ochib qo‘ya olmaydi. To‘liq hikoya uchun [xavfsizlik](49-security.md#the-firewall) ga qarang.

## Tailscale

[Tailscale](https://tailscale.com/) — barcha kompyuterlaringiz va serverlaringizga internet orqali yetib borishni oddiy va xavfsiz qiladigan mesh VPN. Uni _O‘rnatish > Xizmat > Tailscale_ bilan o‘rnating.

Bu sizga yuqori panelda Tailscale panelini beradi, u tailnet ingizga (Tailscale ning kompyuterlaringizdan iborat shaxsiy tarmog‘ingiz uchun nomi) ulaydi va uzadi, hisoblarni almashtiradi va chiqish tugunini tanlaydi. O‘zingizning kompyuterlaringiz ham, Mullvad hududlari ham o‘sha ro‘yxatda ko‘rinadi.

Panel shuningdek kompyuterlaringizni ko‘rib chiqadi va Taildrop, ya’ni Tailscale ning fayl yuborish funksiyasi, o‘sha yerda joylashgan:

| Tugma | Tanlangan kompyuterda |
| --- | --- |
| `s` | Unga fayllar yuborish |
| `c` | Uning IP sini nusxalash |
| `n` | Uning nomini nusxalash |
| `d` | Uning to‘liq DNS nomini nusxalash |

Terminaldagi muqobili `omarchy tailscale send <machine> [file...]`. Sizga yuborilgan fayllar avtomatik tarzda `~/Downloads` ga tushadi va kelganini e’lon qiladigan bildirishnoma uni bosib ochmaguningizcha yoki yopmaguningizcha kutadi, shuning uchun siz yo‘g‘ingizda kelgan fayl qaytib kelganingizda ham o‘sha yerda bo‘ladi.

Uni o‘rnatish Tailscale boshqaruv konsoli uchun veb-ilova ham qo‘shadi.

### Boshqa tailnet ga yetib borish

Tailscale bir vaqtning o‘zida bitta tailnet da bo‘ladi, shuning uchun uy tailnet ingizdan ish kompyuterlariga yetib borish oldinga va orqaga almashishni anglatadi. Ko‘prik sizni bundan qutqaradi. Tailscale panelida boshqa ulanishni tanlang va `b` ni bosing (yoki uning ko‘prik tugmasini), brauzerda unga kiring va Tailscale o‘z joyida qolganda uning kompyuterlari ssh orqali `<machine>.<tailnet>.local` da javob beradi:

```
ssh server.example.com.local
```

Bu ssh orqali o‘tadigan hamma narsani qamrab oladi, masalan git, rsync, scp va masofaviy terminallar. `https://server.example.com/app.git` kabi Git masofaviy manzillari ham standart portda ishlaydi. Uning veb-saytlari Chromium, Chrome va Brave da o‘z nomlari bilan ochiladi, masalan `https://server.example.com` yoki kompyuterning `ts.net` nomi, brauzer ko‘prik qurilgandan keyin qayta ishga tushgach, Omarchy buni siz uchun qilishni taklif qiladi. Ko‘prik ishlamay turganda, o‘sha saytlar to‘g‘ridan to‘g‘ri ulanadi, shuning uchun Tailscale o‘zi o‘sha tailnet da bo‘lganda ham ular ochiladi. Ko‘prik boshqa tailnet da o‘z kompyuteri sifatida ko‘rinadi, nomi ushbu kompyuter nomi bilan atalgan va oxiriga `-bridge` qo‘shilgan, va siz `b` ni yana bir marta bosmaguningizcha har safar kirishda qayta ishga tushadi. Bu uni chiqarib yuboradi, bu esa uni boshqa tailnet ning kompyuterlar ro‘yxatida kimdir uni boshqaruv konsolidan olib tashlamaguncha oflayn sifatida qoldiradi. Uning kompyuterlari panelda Kompyuterlar ostida ham ko‘rinadi, ssh ularga yetib boradigan nom bilan, va Taildrop u yerda o‘z qurilmalaringiz bilan ikkala yo‘nalishda ham ishlaydi: ularga paneldan fayllar yuboring va ular ko‘prikka yuborgan narsalar boshqa har qanday kabi `~/Downloads` ga tushadi. Terminaldagi muqobili `omarchy tailscale bridge add|remove|list`.

## Boshqa VPN lar

Tailscale va NordVPN ning _O‘rnatish > Xizmat_ ostida o‘rnatuvchilari bor (qarang [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md)). Ish beruvchingiz yoki provayderingiz sizga konfiguratsiya fayli sifatida beradigan VPN uchun NetworkManager dan to‘g‘ridan to‘g‘ri terminaldan foydalanasiz. Tarmoq paneli VPN ulanishlarini ro‘yxatga olmaydi, shuning uchun ularni yoqish va o‘chirish ham o‘sha yerda amalga oshiriladi.

**WireGuard** hech narsa o‘rnatilishini talab qilmaydi. Sizga berilgan `.conf` fayli bilan:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ulanish fayl nomi bilan ataladi. NetworkManager import qilingan tunnel uchun avtomatik ulanishni yoqadi. Qo‘lda ishga tushirmoqchi bo‘lgan ulanish uchun `nmcli connection modify work connection.autoconnect no` ni ishga tushiring. Asl konfiguratsiya faylini maxfiy saqlang, chunki unda shaxsiy kalitingiz bor.

**OpenVPN** avval NetworkManager plaginini talab qiladi, u oldindan o‘rnatilmagan:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` agar VPN ularni xohlasa, foydalanuvchi nomi va parolni so‘raydi. `nmtui` ham ikkala turni ham _Ulanishni faollashtirish_ ostida yoqishi va o‘chirishi mumkin.

## Ishlamay qolganda

Qayta yuklashdan oldin, aybdor qismni o‘zini qayta ishga tushirib ko‘ring: Omarchy menyusida _Yangilash > Qurilma > Wi-Fi_. Qarang [muammolarni bartaraf etish](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Wi-Fi va Bluetooth qurilmalari umuman ishlayotganini tekshirish uchun `omarchy rollcall` ni ishga tushiring. Qarang [barcha qurilmalarim ishlayaptimi?](50-troubleshooting.md#is-all-my-hardware-working).
