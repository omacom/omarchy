# Tarmoq

Wi-Fi ga ulanish uchun [yuqori panel](09-the-top-bar.md)dagi tarmoq belgisini bosing yoki `Super + Ctrl + N` tugmalarini bosing. Ushbu panel Wi-Fi tarmoqlarni qidiradi, signal kuchini ko‘rsatadi va ulanadi. Ethernet uchun hech narsa kerak emas: kabelni ulang, shunda darhol ishlaydi.

Terminalda qolishni afzal ko‘rsangiz, `nmtui` sizga xuddi shu boshqaruv vositalarini beradi, shuningdek `omarchy network` buyruqlar guruhi ham bor, u [quyida](#networking-from-the-terminal) yoritilgan. Bularning barchasi ortida standart Linux tarmoq xizmati — NetworkManager turadi.

## Mehmonxona va aeroport Wi-Fi tarmog‘iga kirish

Mehmonxonalar, aeroportlar va qahvaxonalar ko‘pincha ularning Wi-Fi tarmog‘iga qo‘shilishingizga ruxsat beradi, lekin veb-sahifada tizimga kirmaguningiz yoki ularning shartlarini qabul qilmaguningizcha internetni bloklab turadi. Omarchy tarmoq shunday qilayotganini payqaydi.

1. Tarmoq panelidan (`Super + Ctrl + N`) odatdagidek tarmoqqa ulaning.
2. Tarmoq _Sign-in required_ deb belgilanadi va panelda _Sign into network_ tugmasi ko‘rsatiladi. Uni bosing.
3. Tarmoqning kirish sahifasi kichkina suzuvchi oynada ochiladi. Tizimga kiring yoki shartlarni qabul qiling.
4. Internetga ulanganingizdan so‘ng oyna o‘zi yopiladi.

Agar siz [Tailscale](#tailscale) exit node-dan foydalansangiz, Omarchy siz kirish paytida uni pauza qiladi, chunki kirish sahifasiga tunnel orqali kirib bo‘lmaydi, va internetga ulanganingizdan so‘ng xuddi shu exit node-ni qayta yoqadi. U har ikki holatda ham sizga bildirishnoma orqali xabar beradi.

Agar panel o‘rniga _Limited internet access_ desa, tarmoqda taqdim etadigan kirish sahifasi yo‘q. U ulangan, lekin uning ortidagi internet javob bermayapti.

## Wi-Fi tarmog‘ingizni ulashish

Uzoq parolni ovoz chiqarib o‘qish o‘rniga, Wi-Fi ga ulanganingizda Omarchy menyusida (`Super + Space`) _Setup > Network > QR Code_ bo‘limini ishga tushiring. Bu ekranga istalgan telefon kamerasi skanerlab qo‘shila oladigan QR kodni chiqaradi. Bu — borligini bilganingizdan keyin kutganingizdan ham ko‘proq foydalanadigan narsalardan biri.

Agar sizga aynan parolning o‘zi kerak bo‘lsa, `omarchy network password <interface>` uni chiqarib beradi.

## Ish va universitet Wi-Fi tarmog‘i

eduroam yoki ish Wi-Fi tarmog‘i uchun muassasangizning Linux uchun sozlash ko‘rsatmalariga amal qiling. U taqdim etgan ulanish profilidan foydalaning yoki NetworkManager-da u ko‘rsatgan autentifikatsiya usuli, ishonchli sertifikat va server nomini sozlang.

Omarchy tarmoq paneli va uning Wi-Fi buyrug‘i foydalanuvchi nomi va parol iborasidan PEAP/MSCHAPv2 profilini yaratishi mumkin. Ikkalasi ham server sertifikati sozlamalarini bo‘sh qoldiradi, shuning uchun kompyuteringiz tarmoq muassasangizga tegishli ekanini tekshira olmaydi.

## Yashirin tarmoqlar

Nomini efirga uzatmaydigan tarmoq ro‘yxatda bo‘lmaydi, shuning uchun terminaldan unga nomi bo‘yicha qo‘shilasiz:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Agar so‘ralsa, Wi-Fi parolini kiriting. NetworkManager ulanishni keyingi safar uchun saqlaydi.

## Ethernet uchun statik IP

Ethernet manzilini avtomatik oladi. Agar sizga qattiq belgilangan manzil kerak bo‘lsa, masalan server uchun yoki DHCP-siz tarmoq uchun, uni terminaldan o‘rnating:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` avtomatik manzillashni tiklaydi, `omarchy network ethernet status` esa ulanish tezligi va joriy manzilni ko‘rsatadi. Agar DNS-ni `--dns` bilan o‘rnatsangiz, simli profil ushbu sozlamani saqlab qoladi. Butun tizim bo‘ylab avtomatik DNS-ni tiklash uchun _Setup > Network > DNS > DHCP_ ni tanlang.

## Terminaldan tarmoq bilan ishlash

Tarmoq paneli bajaradigan hamma narsaning buyrug‘i bor, bu sizning agentingiz ham foydalanadigan narsadir:

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy network wifi status` | Radio, ulanish, signal, diapazon va IP |
| `omarchy network wifi list --rescan` | Yaqindagi tarmoqlar (saqlanganlari uchun `--known`) |
| `omarchy network wifi connect <ssid>` | Tarmoqqa qo‘shilish |
| `omarchy network wifi disconnect` | Joriy tarmoqdan chiqish |
| `omarchy network wifi forget <ssid>` | Saqlangan tarmoqni o‘chirish |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radiosi |
| `omarchy network ethernet status` | Simli interfeyslar, ulanish tezligi va IP |
| `omarchy network ethernet static`, `dhcp` | Qattiq belgilangan yoki avtomatik manzil |

Ularning aksariyatiga skript o‘qiy oladigan chiqish uchun `--json` qo‘shing.

## DNS

Omarchy tarmog‘ingiz DHCP orqali beradigan DNS-dan foydalanadi. Buni butun mashina uchun _Setup > Network > DNS_ ostida bekor qilishingiz mumkin, u yerda Cloudflare va Google bir marta bosish masofasida. O‘zingizning serverlaringizni kiritish uchun _Custom_ ni tanlang.

Terminaldan `omarchy dns` joriy provayderni chiqaradi, `omarchy dns Cloudflare` esa uni o‘rnatadi.

## Wi-Fi diapazonini mahkamlash

Agar routeringiz 2.4GHz, 5GHz va 6GHz ni bitta tarmoq nomiga joylashtirsa, noutbukingiz ba’zida sekiniga yopishib qoladi. `omarchy network band` qaysi diapazonda ekanligingizni ko‘rsatadi, `omarchy network band 5` esa uni mahkamlaydi. Tanlashni yana avtomatik qilish uchun `auto` dan foydalaning.

Bu muayyan kirish nuqtasini emas, aynan diapazonni mahkamlaydi, shuning uchun siz AP-lar orasida odatdagidek rouming qilishda davom etasiz.

## Qanchalik tez?

_Trigger > Speed Test > Network Speed Test_ bir juft o‘lchagich bilan haqiqiy kirish va chiqish tezligingizni o‘lchaydi. Terminaldan bu `omarchy network speedtest down` yoki `up`. U Omarchy-ning o‘z xizmatiga nisbatan o‘lchaydi va faqat o‘zining sinov uzatishlarini hisobga oladi, shuning uchun bir vaqtning o‘zida ishlayotgan boshqa yuklab olishlar natijani sekinlashtirishi mumkin, lekin unga qo‘shilmaydi. (Agar siz boshqa tor joyni benchmark qilmoqchi bo‘lsangiz, ushbu menyuda uning yonida disk tezligi testi ham bor.)

## Kompyuteringiz nomini o‘zgartirish

Kompyuteringiz nomi — boshqa mashinalar tarmoqda va Tailscale-da ko‘radigan nomdir. Siz uni sozlash paytida tanlagansiz va uni Omarchy menyusidagi _Setup > Network > Hostname_ orqali yoki terminalda `omarchy setup hostname workshop` bilan o‘zgartirasiz.

Nom harflar, raqamlar va defislardan foydalanishi mumkin, uzunligi 63 belgigacha bo‘lishi mumkin va defis bilan boshlanishi yoki tugashi mumkin emas.

## Fayrvol

Fayrvol sukut bo‘yicha yoqilgan va bitta istisnodan tashqari barcha kiruvchi trafikni bloklaydi: 53317-port, shuning uchun LocalSend fayl almashinuvi (qarang [GUIs](20-guis.md)) qutidan chiqqan holda ishlaydi.

SSH, ushbu mashinaga masofadan kirish uchun, siz uni _Setup > Security > SSH > Allow SSH Logins_ orqali yoqmaguningizcha o‘chiq turadi; bu xizmatni ishga tushiradi, 22-portni brute force-dan tezlik cheklovi bilan ochadi va kalitga ruxsat beradi. Docker ham qulflangan, shuning uchun konteynerlar tasodifan o‘zlarini dunyoga ochib yubora olmaydi. To‘liq ma’lumot uchun [xavfsizlik](49-security.md#the-firewall) ga qarang.

## Tailscale

[Tailscale](https://tailscale.com/) — internet orqali barcha kompyuterlaringiz va serverlaringizga yetib borishni sodda va xavfsiz qiladigan mesh VPN. Uni _Install > Service > Tailscale_ orqali o‘rnating.

Bu sizga yuqori panelda Tailscale panelini beradi, u tailnet-ingizni (Tailscale-ning mashinalaringiz xususiy tarmog‘i uchun nomi) ulaydi va uzadi, hisoblarni almashtiradi va exit node-ni tanlaydi. O‘zingizning mashinalaringiz ham, Mullvad hududlari ham ushbu ro‘yxatda ko‘rinadi.

Panel shuningdek mashinalaringizni ko‘rib chiqadi va Taildrop, ya’ni Tailscale-ning fayl yuborishi ham shu yerda joylashgan:

| Tugma | Tanlangan mashinada |
| --- | --- |
| `s` | Unga fayllar yuborish |
| `c` | Uning IP-sini nusxalash |
| `n` | Uning nomini nusxalash |
| `d` | Uning to‘liq DNS nomini nusxalash |

Terminaldagi muqobili `omarchy tailscale send <machine> [file...]`. Sizga yuborilgan fayllar avtomatik ravishda `~/Downloads` ga tushadi va kelganini e’lon qiladigan bildirishnoma siz uni ochish uchun bosguningizcha yoki rad etguningizcha kutadi, shuning uchun siz yo‘qligingizda kelgan fayl qaytib kelganingizda ham u yerda turadi.

Uni o‘rnatish Tailscale administrator konsoli uchun veb-ilovani ham qo‘shadi.

### Boshqa tailnet tarmog‘iga ulanish

Tailscale bir vaqtning o‘zida bitta tailnet-da bo‘ladi, shuning uchun uy tailnet-ingizdan ish mashinalariga yetib borish oldinga va orqaga almashishni anglatadi. Ko‘prik sizni bundan qutqaradi. Tailscale panelida boshqa ulanishni tanlang va `b` ni bosing (yoki uning ko‘prik tugmasini), brauzerda unga kiring va Tailscale turgan joyida qolganda uning mashinalari ssh orqali `<machine>.<tailnet>.local` manzilida javob beradi:

```
ssh server.example.com.local
```

Bu ssh orqali o‘tadigan barcha narsalarni qamrab oladi, masalan git, rsync, scp va masofaviy terminallar. Uning veb-saytlari Chromium, Chrome va Brave-da o‘z nomlari bilan ochiladi, masalan `https://server.example.com` yoki mashinaning `ts.net` nomi, brauzer ko‘prik o‘rnatilgandan keyin qayta ishga tushgandan so‘ng, Omarchy buni siz uchun qilishni taklif qiladi. Ko‘prik ishlamay turganda, ushbu saytlar to‘g‘ridan-to‘g‘ri ulanadi, shuning uchun Tailscale o‘zi ushbu tailnet-da bo‘lganda ham ular ochilishda davom etadi. Ko‘prik boshqa tailnet-da o‘z mashinasi sifatida ko‘rinadi, ushbu mashina nomi bilan atalgan va oxiriga `-bridge` qo‘shilgan, va siz `b` ni yana bir marta bosguningizcha har bir kirishda qayta ishga tushadi. Bu uni tizimdan chiqaradi, bu esa kimdir uni administrator konsolida o‘chirib tashlamaguncha uni boshqa tailnet-ning mashinalar ro‘yxatida oflayn sifatida qoldiradi. Uning mashinalari paneldagi Machines ostida ham ko‘rinadi, ssh ularga yetib boradigan nom bilan, va Taildrop u yerdagi o‘z qurilmalaringiz bilan har ikki yo‘nalishda ham ishlaydi: paneldan ularga fayllar yuboring va ular ko‘prikka yuborgan narsalar boshqalar kabi `~/Downloads` ga tushadi. Terminaldagi muqobili `omarchy tailscale bridge add|remove|list`.

## Boshqa VPN-lar

Tailscale va NordVPN _Install > Service_ ostida o‘rnatuvchilarga ega (qarang [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md)). Ish beruvchingiz yoki provayderingiz sizga konfiguratsiya fayli sifatida beradigan VPN uchun NetworkManager-dan to‘g‘ridan-to‘g‘ri terminaldan foydalanasiz. Tarmoq paneli VPN ulanishlarini ro‘yxatga olmaydi, shuning uchun ularni yoqish va o‘chirish ham u yerda amalga oshiriladi.

**WireGuard** hech narsa o‘rnatishni talab qilmaydi. Sizga berilgan `.conf` fayli bilan:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ulanish fayl nomi bilan ataladi. NetworkManager import qilingan tunnel uchun avtomatik ulanishni yoqadi. Qo‘lda ishga tushirmoqchi bo‘lgan ulanish uchun `nmcli connection modify work connection.autoconnect no` ni ishga tushiring. Asl konfiguratsiya faylini maxfiy saqlang, chunki unda sizning shaxsiy kalitingiz bor.

**OpenVPN** avval NetworkManager plaginini talab qiladi, u oldindan o‘rnatilmagan:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask`, agar VPN ularni talab qilsa, foydalanuvchi nomi va parolni so‘raydi. `nmtui` har ikki turini ham _Activate a connection_ ostida yoqishi va o‘chirishi mumkin.

## Ishlamay qolganda

Qayta yuklashdan oldin, muammo tug‘dirayotgan qismni o‘zini qayta ishga tushirib ko‘ring: Omarchy menyusidagi _Update > Hardware > Wi-Fi_. Qarang [muammolarni bartaraf etish](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Wi-Fi va Bluetooth uskunasi umuman ishlayotganini tekshirish uchun `omarchy rollcall` ni ishga tushiring. Qarang [barcha uskunam ishlayaptimi?](50-troubleshooting.md#is-all-my-hardware-working).
