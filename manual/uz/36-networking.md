# Tarmoq

Wi-Fi’ga ulanish uchun [yuqori panel](09-the-top-bar.md)dagi tarmoq belgisini bosing yoki `Super + Ctrl + N` tugmalarini bosing. O‘sha panel Wi-Fi tarmoqlarini qidiradi, signal kuchini ko‘rsatadi va ulanadi. Ethernet uchun hech narsa kerak emas: kabelni ulang va u ishlaydi.

Agar terminalda qolishni afzal ko‘rsangiz, `nmtui` xuddi shu boshqaruv vositalarini beradi, shuningdek `omarchy network` buyruqlar guruhi ham bor, u [quyida](#networking-from-the-terminal) yoritilgan. Bularning barchasi ortida standart Linux tarmoq xizmati — NetworkManager turadi.

## Mehmonxona va aeroport Wi-Fi tarmog‘iga kirish

Mehmonxonalar, aeroportlar va qahvaxonalar ko‘pincha Wi-Fi’lariga ulanishga ruxsat beradi, lekin veb-sahifada kirishingiz yoki shartlarini qabul qilishingizdan oldin internetni bloklab qo‘yadi. Omarchy tarmoq shunday qilayotganini sezadi.

1. Tarmoq panelidan (`Super + Ctrl + N`) odatdagidek tarmoqqa ulaning.
2. Tarmoq _Kirish talab qilinadi_ deb belgilanadi va panelda _Tarmoqqa kirish_ tugmasi ko‘rsatiladi. Uni bosing.
3. Tarmoqning kirish sahifasi kichik suzuvchi oynada ochiladi. Kiring yoki shartlarni qabul qiling.
4. Onlayn bo‘lishingiz bilan oyna o‘z-o‘zidan yopiladi.

Agar siz [Tailscale](#tailscale) chiqish tugunidan foydalansangiz, Omarchy siz kirayotganingizda uni pauza qiladi, chunki kirish sahifasiga tunnel orqali yetib bo‘lmaydi, va onlayn bo‘lishingiz bilan o‘sha chiqish tugunini qayta yoqadi. Bildirishnoma ikkalasini ham qachon qilayotganini aytib beradi.

Agar panel o‘rniga _Internetga ulanish cheklangan_ desa, tarmoqda taklif qiladigan kirish sahifasi yo‘q. U ulangan, lekin uning ortidagi internet javob bermayapti.

## Wi-Fi’ingizni ulashish

Uzun parolni ovoz chiqarib o‘qib berish o‘rniga, Wi-Fi’da bo‘lganingizda Omarchy menyusida (`Super + Space`) _Sozlash > Tarmoq > QR Code_ ni ishga tushiring. Bu ekranga QR kod qo‘yadi, uni istalgan telefon kamerasi ulanish uchun skanerlay oladi. Bu borligini bilganingizdan keyin kutilganidan ko‘proq ishlatadigan narsalardan biri.

Agar sizga aynan parolning o‘zi kerak bo‘lsa, `omarchy network password <interface>` uni chiqarib beradi.

## Ish va universitet Wi-Fi tarmog‘i

eduroam yoki ish Wi-Fi tarmog‘i uchun muassasangizning Linux uchun sozlash ko‘rsatmalariga amal qiling. U taqdim etgan ulanish profilidan foydalaning yoki NetworkManager’da u ko‘rsatgan autentifikatsiya usuli, ishonchli sertifikat va server nomini sozlang.

Omarchy tarmoq paneli va uning Wi-Fi buyrug‘i foydalanuvchi nomi va parol iborasidan PEAP/MSCHAPv2 profilini yaratishi mumkin. Ikkalasi ham server sertifikati sozlamalarini bo‘sh qoldiradi, shuning uchun kompyuteringiz tarmoq muassasangizga tegishli ekanini tekshira olmaydi.

## Yashirin tarmoqlar

Nomini efirga uzatmaydigan tarmoq ro‘yxatda bo‘lmaydi, shuning uchun unga terminaldan nomi bo‘yicha ulanasiz:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Agar so‘ralsa, Wi-Fi parolini kiriting. NetworkManager ulanishni keyingi safar uchun saqlaydi.

## Ethernet’da statik IP

Ethernet manzilini avtomatik oladi. Agar sizga qat’iy manzil kerak bo‘lsa, masalan server uchun yoki DHCP’siz tarmoq uchun, uni terminaldan o‘rnating:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` avtomatik manzil tayinlashni tiklaydi, `omarchy network ethernet status` esa ulanish tezligi va joriy manzilni ko‘rsatadi. Agar DNS’ni `--dns` bilan o‘rnatsangiz, simli profil o‘sha sozlamani saqlab qoladi. Butun tizim bo‘yicha avtomatik DNS’ni tiklash uchun _Sozlash > Tarmoq > DNS > DHCP_ ni tanlang.

## Terminaldan tarmoq bilan ishlash

Tarmoq paneli qiladigan hamma narsaning buyrug‘i bor, sizning agentingiz ham o‘shalarni ishlatadi:

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy network wifi status` | Radio, ulanish, signal, diapazon va IP |
| `omarchy network wifi list --rescan` | Yaqindagi tarmoqlar (saqlanganlari uchun `--known`) |
| `omarchy network wifi connect <ssid>` | Tarmoqqa ulanish |
| `omarchy network wifi disconnect` | Joriy tarmoqdan chiqish |
| `omarchy network wifi forget <ssid>` | Saqlangan tarmoqni o‘chirish |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radiosi |
| `omarchy network ethernet status` | Simli interfeyslar, ulanish tezligi va IP |
| `omarchy network ethernet static`, `dhcp` | Qat’iy yoki avtomatik manzil |

Ularning aksariyatiga skript o‘qiy oladigan chiqish uchun `--json` qo‘shing.

## DNS

Omarchy tarmog‘ingiz DHCP orqali beradigan DNS’dan foydalanadi. Buni butun mashina uchun _Sozlash > Tarmoq > DNS_ ostida o‘zgartirishingiz mumkin, u yerda Cloudflare va Google bir bosish narida. O‘z serverlaringizni kiritish uchun _Maxsus_ ni tanlang.

Terminaldan `omarchy dns` joriy provayderni chiqaradi va `omarchy dns Cloudflare` bittasini o‘rnatadi.

## Wi-Fi diapazonini mahkamlash

Agar router’ingiz 2.4GHz, 5GHz va 6GHz’ni bitta tarmoq nomiga qo‘ysa, noutbukingiz ba’zan sekiniga yopishib qoladi. `omarchy network band` qaysi diapazonda ekaningizni ko‘rsatadi, `omarchy network band 5` esa uni mahkamlaydi. Unga yana o‘zi tanlashiga ruxsat berish uchun `auto` dan foydalaning.

Bu ma’lum bir kirish nuqtasini emas, diapazonni mahkamlaydi, shuning uchun siz AP’lar o‘rtasida odatdagidek rouming qilishda davom etasiz.

## Tezligi qancha?

_Trigger > Tezlik sinovi > Tarmoq tezligi sinovi_ bir juft siferblat bilan haqiqiy yuqoriga va pastga tezligingizni o‘lchaydi. Terminaldan bu `omarchy network speedtest down` yoki `up`. U Omarchy’ning o‘z xizmatiga nisbatan o‘lchaydi va faqat o‘zining sinov uzatishlarini hisoblaydi, shuning uchun bir vaqtda ishlayotgan boshqa yuklab olishlar natijani sekinlashtirishi mumkin, lekin unga qo‘shilmaydi. (Agar boshqa tor joyni benchmark qilayotgan bo‘lsangiz, o‘sha menyuda uning yonida disk tezligi sinovi ham bor.)

## Kompyuteringiz nomini o‘zgartirish

Kompyuteringiz nomi — boshqa mashinalar tarmoqda va Tailscale’da ko‘radigan nom. Siz uni sozlash paytida tanlagansiz va uni Omarchy menyusidagi _Sozlash > Tarmoq > Host nomi_ bilan yoki terminalda `omarchy setup hostname workshop` bilan o‘zgartirasiz.

Nom harflar, raqamlar va defislardan foydalanishi mumkin, uzunligi 63 belgigacha bo‘lishi mumkin va defis bilan boshlanishi yoki tugashi mumkin emas.

## Firewall

Firewall sukut bo‘yicha yoqilgan va kiruvchi barcha trafikni bloklaydi, bitta istisno bilan: 53317-port, shuning uchun LocalSend fayl almashish (qarang [GUI’lar](20-guis.md)) qutidan chiqqan holda ishlaydi.

SSH, bu mashinaga masofadan kirish uchun, siz uni _Sozlash > Xavfsizlik > SSH > SSH orqali kirishga ruxsat berish_ bilan yoqmaguningizcha o‘chiq bo‘ladi, bu xizmatni ishga tushiradi, 22-portni brute force’ga qarshi tezligi cheklangan holda ochadi va kalitga ruxsat beradi. Docker ham qulflangan, shuning uchun konteynerlar tasodifan o‘zlarini dunyoga ochib qo‘ya olmaydi. Butun hikoya uchun qarang [xavfsizlik](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) — internet orqali barcha kompyuterlaringiz va serverlaringizga yetishni oddiy va xavfsiz qiladigan mesh VPN. Uni _O‘rnatish > Xizmat > Tailscale_ bilan o‘rnating.

Bu sizga yuqori panelda Tailscale panelini beradi, u tailnet’ingizni (Tailscale’ning mashinalaringizning shaxsiy tarmog‘i uchun nomi) ulaydi va uzadi, akkauntlarni almashtiradi va chiqish tugunini tanlaydi. O‘z mashinalaringiz ham, Mullvad mintaqalari ham o‘sha ro‘yxatda ko‘rinadi.

Panel mashinalaringizni ham ko‘rib chiqadi va Taildrop, Tailscale’ning fayl yuborishi, o‘sha yerda joylashgan:

| Tugma | Tanlangan mashinada |
| --- | --- |
| `s` | Unga fayllar yuborish |
| `c` | Uning IP manzilini nusxalash |
| `n` | Uning nomini nusxalash |
| `d` | Uning to‘liq DNS nomini nusxalash |

Terminaldagi muqobili `omarchy tailscale send <machine> [file...]`. Sizga yuborilgan fayllar avtomatik ravishda `~/Downloads` ga tushadi va kelganini e’lon qiladigan bildirishnoma uni bosib ochmaguningiz yoki yopmaguningizcha kutadi, shuning uchun siz yo‘qligingizda kelgan fayl qaytib kelganingizda ham o‘sha yerda bo‘ladi.

Uni o‘rnatish Tailscale admin konsoli uchun veb-ilova ham qo‘shadi.

## Boshqa VPN’lar

Tailscale va NordVPN’ning _O‘rnatish > Xizmat_ ostida o‘rnatuvchilari bor (qarang [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md)). Ish beruvchingiz yoki provayderingiz sizga konfiguratsiya fayli sifatida beradigan VPN uchun NetworkManager’dan to‘g‘ridan-to‘g‘ri terminaldan foydalanasiz. Tarmoq paneli VPN ulanishlarini ro‘yxatga olmaydi, shuning uchun ularni yoqish va o‘chirish ham o‘sha yerda bo‘ladi.

**WireGuard** hech narsa o‘rnatishni talab qilmaydi. Sizga berilgan `.conf` fayl bilan:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ulanish fayl nomi bilan ataladi. NetworkManager import qilingan tunnel uchun avtomatik ulanishni yoqadi. Qo‘lda ishga tushirmoqchi bo‘lgan ulanish uchun `nmcli connection modify work connection.autoconnect no` ni ishga tushiring. Asl konfiguratsiya faylini shaxsiy saqlang, chunki unda shaxsiy kalitingiz bor.

**OpenVPN** avval NetworkManager plaginini talab qiladi, u oldindan o‘rnatilmagan:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` VPN ularni xohlasa, foydalanuvchi nomi va parolni so‘raydi. `nmtui` ham ikkala turni ham _Ulanishni faollashtirish_ ostida yoqishi va o‘chirishi mumkin.

## Ishlashdan to‘xtab qolganda

Qayta yuklashdan oldin, buzilgan qismni o‘zini alohida qayta ishga tushirib ko‘ring: Omarchy menyusida _Yangilash > Uskuna > Wi-Fi_. Qarang [muammolarni bartaraf etish](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Wi-Fi va Bluetooth uskunasi umuman ishlayotganini tekshirish uchun `omarchy rollcall` ni ishga tushiring. Qarang [barcha uskunam ishlayaptimi?](50-troubleshooting.md#is-all-my-hardware-working).
