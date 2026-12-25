# Tarmoq

Wi-Fi ga ulanish uchun [yuqori panel](09-the-top-bar.md)dagi tarmoq belgisini bosing yoki `Super + Ctrl + N` tugmalarini bosing. O‘sha panel Wi-Fi tarmoqlarini skanerlaydi, signal kuchini ko‘rsatadi va ulanadi. Ethernet ga hech narsa kerak emas: kabelni ulang va u ishlaydi.

Terminalda qolishni afzal ko‘rsangiz, `nmtui` sizga xuddi shu boshqaruvlarni beradi, shuningdek `omarchy network` buyruqlar guruhi ham bor, u [quyida](#networking-from-the-terminal) yoritilgan. Bularning barchasi ortida standart Linux tarmoq xizmati — NetworkManager turadi.

## Mehmonxona va aeroport Wi-Fi siga kirish

Mehmonxonalar, aeroportlar va qahvaxonalar ko‘pincha Wi-Fi lariga qo‘shilishingizga ruxsat beradi, lekin veb-sahifada tizimga kirmaguningizcha yoki ularning shartlarini qabul qilmaguningizcha internetni bloklaydi. Omarchy tarmoq shunday qilganini payqaydi.

1. Tarmoq panelidan (`Super + Ctrl + N`) odatdagidek tarmoqqa ulaning.
2. Tarmoq _Kirish talab qilinadi_ deb belgilanadi va panelda _Tarmoqqa kirish_ tugmasi ko‘rinadi. Uni bosing.
3. Tarmoqning kirish sahifasi kichkina suzuvchi oynada ochiladi. Tizimga kiring yoki shartlarni qabul qiling.
4. Onlayn bo‘lganingizdan keyin oyna o‘zi yopiladi.

Agar siz [Tailscale](#tailscale) chiqish tugunidan foydalansangiz, Omarchy siz kirib olayotganingizda uni pauza qiladi, chunki kirish sahifasiga tunnel orqali yetib bo‘lmaydi, va onlayn bo‘lganingizdan keyin o‘sha chiqish tugunini yana yoqadi. Bildirishnoma ikkalasini ham qachon qilganini sizga aytadi.

Agar panel o‘rniga _Internetga kirish cheklangan_ desa, tarmoqda taklif qiladigan kirish sahifasi yo‘q. U ulangan, lekin uning ortidagi internet javob bermayapti.

## Wi-Fi ingizni ulashish

Uzun parolni ovoz chiqarib o‘qigandan ko‘ra, Wi-Fi ga ulanganingizda Omarchy menyusida (`Super + Space`) _Sozlash > Tarmoq > QR Code_ ni ishga tushiring. Shunda ekranda har qanday telefon kamerasi skanerlab ulanishi mumkin bo‘lgan QR kod paydo bo‘ladi. Bu — borligini bilganingizdan keyin kutilganidan ko‘proq ishlatadigan narsalardan biri.

Agar sizga aynan parolning o‘zi kerak bo‘lsa, `omarchy network password <interface>` uni chiqarib beradi.

## Ish va universitet Wi-Fi si

eduroam yoki ish Wi-Fi si uchun muassasangizning Linux ni sozlash bo‘yicha ko‘rsatmalariga amal qiling. U taqdim etgan ulanish profilidan foydalaning yoki NetworkManager da u ko‘rsatgan autentifikatsiya usuli, ishonchli sertifikat va server nomini sozlang.

Omarchy tarmoq paneli va uning Wi-Fi buyrug‘i foydalanuvchi nomi va parol iborasidan PEAP/MSCHAPv2 profilini yaratishi mumkin. Ikkalasi ham server sertifikati sozlamalarini bo‘sh qoldiradi, shuning uchun kompyuteringiz tarmoq muassasangizga tegishli ekanini tekshira olmaydi.

## Yashirin tarmoqlar

Nomini efirga uzatmaydigan tarmoq ro‘yxatda bo‘lmaydi, shuning uchun siz unga terminaldan nomi bo‘yicha qo‘shilasiz:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Agar so‘ralsa, Wi-Fi parolini kiriting. NetworkManager ulanishni keyingi safar uchun saqlaydi.

## Ethernet da statik IP

Ethernet manzilini avtomatik oladi. Agar sizga qotirilgan manzil kerak bo‘lsa, masalan server uchun yoki DHCP siz tarmoq uchun, uni terminaldan o‘rnating:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` avtomatik manzillashni tiklaydi va `omarchy network ethernet status` ulanish tezligi va joriy manzilni ko‘rsatadi. Agar DNS ni `--dns` bilan o‘rnatsangiz, simli profil o‘sha sozlamani saqlab qoladi. Butun tizim bo‘ylab avtomatik DNS ni tiklash uchun _Sozlash > Tarmoq > DNS > DHCP_ ni tanlang.

## Terminaldan tarmoq bilan ishlash

Tarmoq paneli qiladigan hamma narsaning buyrug‘i bor, sizning agentingiz ham o‘shandan foydalanadi:

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy network wifi status` | Radio, ulanish, signal, diapazon va IP |
| `omarchy network wifi list --rescan` | Yaqin atrofdagi tarmoqlar (saqlanganlari uchun `--known`) |
| `omarchy network wifi connect <ssid>` | Tarmoqqa qo‘shilish |
| `omarchy network wifi disconnect` | Joriy tarmoqdan chiqish |
| `omarchy network wifi forget <ssid>` | Saqlangan tarmoqni o‘chirish |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radiosi |
| `omarchy network ethernet status` | Simli interfeyslar, ulanish tezligi va IP |
| `omarchy network ethernet static`, `dhcp` | Qotirilgan yoki avtomatik manzil |

Ko‘pchiligiga `--json` ni qo‘shsangiz, skript o‘qiy oladigan chiqish olasiz.

## DNS

Omarchy tarmog‘ingiz DHCP orqali bergan DNS dan foydalanadi. Siz buni butun mashina uchun _Sozlash > Tarmoq > DNS_ ostida bekor qilishingiz mumkin, u yerda Cloudflare va Google bir marta bosish narida turadi. O‘zingizning serverlaringizni yozish uchun _Maxsus_ ni tanlang.

Terminaldan `omarchy dns` joriy provayderni chiqarib beradi va `omarchy dns Cloudflare` bittasini o‘rnatadi.

## Wi-Fi diapazonini qotirib qo‘yish

Agar routeringiz 2.4GHz, 5GHz va 6GHz ni bitta tarmoq nomiga qo‘ysa, noutbukingiz ba’zan sekiniga yopishib qoladi. `omarchy network band` siz qaysi diapazonda ekaningizni ko‘rsatadi va `omarchy network band 5` uni qotirib qo‘yadi. U yana o‘zi tanlashiga ruxsat berish uchun `auto` dan foydalaning.

Bu muayyan kirish nuqtasini emas, aynan diapazonni qotiradi, shuning uchun siz odatdagidek AP lar orasida rouming qilib yuraverasiz.

## U qanchalik tez?

_Trigger > Tezlik testi > Tarmoq_ sizning haqiqiy yuqoriga va pastga tezligingizni bir juft siferblat bilan o‘lchaydi. Terminaldan bu `omarchy network speedtest down` yoki `up`. U Omarchy ning o‘z xizmatiga nisbatan o‘lchaydi va faqat o‘zining test uzatishlarini hisoblaydi, shuning uchun bir vaqtning o‘zida ishlayotgan boshqa yuklab olishlar natijani sekinlashtirishi mumkin, lekin unga qo‘shilmaydi. (Agar siz boshqa tor joyni benchmark qilayotgan bo‘lsangiz, o‘sha menyuda uning yonida disk tezligi testi ham o‘tiribdi.)

## Kompyuteringiz nomini o‘zgartirish

Kompyuteringiz nomi — boshqa mashinalar tarmoqda va Tailscale da ko‘radigan narsadir. Siz uni sozlash paytida tanlagansiz va uni Omarchy menyusidagi _Sozlash > Tarmoq > Xost nomi_ bilan yoki terminalda `omarchy setup hostname workshop` bilan o‘zgartirasiz.

Nom harflar, raqamlar va defislardan foydalanishi mumkin, 63 belgigacha bo‘lishi mumkin va defis bilan boshlanishi yoki tugashi mumkin emas.

## Xavfsizlik devori

Xavfsizlik devori sukut bo‘yicha yoqilgan va bitta istisno bilan barcha kiruvchi trafikni bloklaydi: 53317-port, shuning uchun LocalSend fayl ulashishi (qarang: [GUI lar](20-guis.md)) qutidan chiqqanidayoq ishlaydi.

SSH, ya’ni bu mashinaga masofadan kirish, siz uni _Sozlash > Xavfsizlik > SSH > Kirishlarga ruxsat berish_ bilan yoqmaguningizcha o‘chiq turadi, bu xizmatni ishga tushiradi, 22-portni brute force ga qarshi tezlik cheklovi bilan ochadi va kalitga ruxsat beradi. Docker ham qattiq yopilgan, shuning uchun konteynerlar tasodifan o‘zlarini dunyoga ochib yubora olmaydi. Butun hikoya uchun qarang: [xavfsizlik](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) — barcha kompyuterlaringiz va serverlaringizga internet orqali yetib borishni sodda va xavfsiz qiladigan mesh VPN. Uni _O‘rnatish > Xizmat > Tailscale_ bilan o‘rnating.

Bu sizga yuqori panelda Tailscale panelini beradi, u tailnet ingizni (Tailscale ning mashinalaringizdan iborat shaxsiy tarmog‘ingizga bergan nomi) ulaydi va uzadi, hisoblarni almashtiradi va chiqish tugunini tanlaydi. O‘zingizning mashinalaringiz ham, Mullvad hududlari ham o‘sha ro‘yxatda ko‘rinadi.

Panel mashinalaringizni ham ko‘rib chiqadi va Taildrop, ya’ni Tailscale ning fayl yuborishi, o‘sha yerda yashaydi:

| Tugma | Tanlangan mashinada |
| --- | --- |
| `s` | Unga fayllar yuborish |
| `c` | Uning IP sini nusxalash |
| `n` | Uning nomini nusxalash |
| `d` | Uning to‘liq DNS nomini nusxalash |

Terminaldagi muqobili `omarchy tailscale send <machine> [file...]`. Sizga yuborilgan fayllar avtomatik ravishda `~/Downloads` ga tushadi va kelganini e’lon qiladigan bildirishnoma siz uni ochish uchun bosguningizcha yoki yopib yuborguningizcha kutadi, shuning uchun siz yo‘qligingizda kelib qolgan fayl qaytib kelganingizda hali ham o‘sha yerda bo‘ladi.

Uni o‘rnatish Tailscale admin konsoli uchun veb-ilovani ham qo‘shadi.

### Boshqa tailnet ga yetib borish

Tailscale bir vaqtning o‘zida bitta tailnet da bo‘ladi, shuning uchun uy tailnet ingizdan ish mashinalariga yetib borish oldinga va orqaga almashib turishni anglatadi. Ko‘prik sizni bundan qutqaradi. Tailscale panelida boshqa ulanishni tanlang va `b` ni bosing (yoki uning ko‘prik tugmasini), brauzerda unga kiring va uning mashinalari ssh orqali `<machine>.<tailnet>.local` da javob beradi, Tailscale esa turgan joyida qoladi:

```
ssh server.example.com.local
```

Bu ssh orqali o‘tadigan hamma narsani qamrab oladi, masalan git, rsync, scp va masofaviy terminallar. `https://server.example.com/app.git` kabi Git masofaviy manzillari ham standart portda ishlaydi. Uning veb-saytlari Chromium, Chrome va Brave da o‘z nomlari bilan ochiladi, masalan `https://server.example.com` yoki mashinaning `ts.net` nomi bilan, brauzer ko‘prikdan keyin qayta ishga tushgandan so‘ng, Omarchy buni siz uchun qilishni taklif qiladi. Ko‘prik ishlamay turganda, o‘sha saytlar to‘g‘ridan-to‘g‘ri ulanadi, shuning uchun Tailscale ning o‘zi o‘sha tailnet da bo‘lganda ham ular ochilaveradi. Ko‘prik boshqa tailnet da o‘zining alohida mashinasi sifatida ko‘rinadi, nomi bunikidan olingan va oxiriga `-bridge` qo‘shilgan, va siz `b` ni yana bir marta bosguningizcha u har bir kirishda yana ishga tushadi. Bu uni chiqarib yuboradi, bu esa kimdir uni admin konsolida olib tashlamaguncha uni boshqa tailnet ning mashinalar ro‘yxatida oflayn sifatida qoldiradi. Uning mashinalari paneldagi Mashinalar ostida ham, ssh ularga yetib boradigan nom bilan ko‘rinadi va Taildrop u yerda o‘zingizning qurilmalaringiz bilan ikkala yo‘nalishda ham ishlaydi: paneldan ularga fayllar yuboring va ular ko‘prikka yuborgani boshqa har qanday narsa kabi `~/Downloads` ga tushadi. Terminaldagi muqobili `omarchy tailscale bridge add|remove|list`.

## Boshqa VPN lar

Tailscale va NordVPN ning _O‘rnatish > Xizmat_ ostida o‘rnatuvchilari bor (qarang: [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md)). Ish beruvchingiz yoki provayderingiz sizga konfiguratsiya fayli sifatida bergan VPN uchun siz NetworkManager dan terminaldan to‘g‘ridan-to‘g‘ri foydalanasiz. Tarmoq paneli VPN ulanishlarini ro‘yxatga olmaydi, shuning uchun ularni yoqish va o‘chirish ham o‘sha yerda bo‘ladi.

**WireGuard** hech narsa o‘rnatilishini talab qilmaydi. Sizga berilgan `.conf` fayl bilan:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ulanish fayl nomi bilan ataladi. NetworkManager import qilingan tunnel uchun avtomatik ulanishni yoqadi. Qo‘lda ishga tushirmoqchi bo‘lgan ulanish uchun `nmcli connection modify work connection.autoconnect no` ni ishga tushiring. Asl konfiguratsiya faylini shaxsiy saqlang, chunki unda sizning shaxsiy kalitingiz bor.

**OpenVPN** avval NetworkManager ning plaginini talab qiladi, u oldindan o‘rnatilmagan:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask`, agar VPN ularni xohlasa, foydalanuvchi nomi va parolni so‘raydi. `nmtui` ham ikkala turni ham _Ulanishni faollashtirish_ ostida yoqishi va o‘chirishi mumkin.

## U ishlashdan to‘xtaganda

Qayta yuklashdan oldin, aybdor bo‘lakni o‘zini qayta ishga tushirib ko‘ring: Omarchy menyusida _Yangilash > Uskuna > Wi-Fi_. Qarang: [muammolarni bartaraf etish](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Wi-Fi va Bluetooth uskunasi umuman ishlayaptimi yoki yo‘qligini tekshirish uchun `omarchy rollcall` ni ishga tushiring. Qarang: [barcha uskunam ishlayaptimi?](50-troubleshooting.md#is-all-my-hardware-working).
