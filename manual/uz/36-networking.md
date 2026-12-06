# Tarmoq

Wi-Fi’ga ulanish uchun [yuqori panel](09-the-top-bar.md)dagi tarmoq belgisini bosing yoki `Super + Ctrl + N` tugmalarini bosing. O‘sha panel Wi-Fi tarmoqlarini qidiradi, signal kuchini ko‘rsatadi va ulanadi. Ethernet uchun hech narsa kerak emas: kabelni ulang, shu bilan ishlaydi.

Agar terminalda qolishni afzal ko‘rsangiz, `nmtui` sizga xuddi shu boshqaruv vositalarini beradi, shuningdek `omarchy network` buyruqlar guruhi ham bor, u [quyida](#networking-from-the-terminal) yoritilgan. Bularning barchasi ortida standart Linux tarmoq xizmati — NetworkManager turadi.

## Mehmonxona va aeroport Wi-Fi’iga kirish

Mehmonxonalar, aeroportlar va qahvaxonalar ko‘pincha ularning Wi-Fi’iga ulanishga ruxsat beradi, lekin veb-sahifada kirish yoki ularning shartlarini qabul qilguningizcha internetni bloklaydi. Omarchy tarmoq shunday qilayotganini sezadi.

1. Tarmoq panelidan (`Super + Ctrl + N`) odatdagidek tarmoqqa ulaning.
2. Tarmoq _Kirish talab qilinadi_ deb belgilanadi va panel _Tarmoqqa kirish_ tugmasini ko‘rsatadi. Uni bosing.
3. Tarmoqning kirish sahifasi kichik suzuvchi oynada ochiladi. Kiring yoki shartlarni qabul qiling.
4. Onlayn bo‘lganingizdan keyin oyna o‘zi yopiladi.

Agar [Tailscale](#tailscale) chiqish tugunidan foydalansangiz, Omarchy kirish paytida uni pauza qiladi, chunki kirish sahifasiga tunnel orqali kirib bo‘lmaydi, va onlayn bo‘lganingizdan keyin o‘sha chiqish tugunini qayta yoqadi. Xabarnoma ikkala holatda ham sizga ma’lum qiladi.

Agar panel o‘rniga _Internetga kirish cheklangan_ desa, tarmoqda taklif qiladigan kirish sahifasi yo‘q. U ulangan, lekin uning ortidagi internet javob bermayapti.

## Wi-Fi’ingizni ulashish

Uzun parolni ovoz chiqarib o‘qish o‘rniga, Wi-Fi’da bo‘lganingizda Omarchy menyusida (`Super + Space`) _Setup > Network > QR Code_ ni ishga tushiring. Bu ekranga istalgan telefon kamerasi skanerlab ulanishi mumkin bo‘lgan QR kodni chiqaradi. Bu — borligini bilganingizdan keyin kutilganidan ko‘proq ishlatadigan narsalardan biri.

Agar sizga aynan parolning o‘zi kerak bo‘lsa, `omarchy network password <interface>` uni chiqaradi.

## Ish va universitet Wi-Fi’i

eduroam yoki ish Wi-Fi’i uchun muassasangizning Linux uchun o‘rnatish ko‘rsatmalariga amal qiling. U taqdim etgan ulanish profilidan foydalaning yoki NetworkManager’da u ko‘rsatgan autentifikatsiya usuli, ishonchli sertifikat va server nomini sozlang.

Omarchy tarmoq paneli va uning Wi-Fi buyrug‘i foydalanuvchi nomi va parol iborasidan PEAP/MSCHAPv2 profilini yaratishi mumkin. Ikkalasi ham server sertifikati sozlamalarini bo‘sh qoldiradi, shuning uchun kompyuteringiz tarmoq muassasangizga tegishli ekanini tekshira olmaydi.

## Yashirin tarmoqlar

Nomini efirga uzatmaydigan tarmoq ro‘yxatda bo‘lmaydi, shuning uchun unga terminaldan nomi bo‘yicha ulanasiz:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

So‘ralsa, Wi-Fi parolini kiriting. NetworkManager ulanishni keyingi safar uchun saqlaydi.

## Ethernet’da statik IP

Ethernet manzilini avtomatik oladi. Agar sizga qat’iy belgilangan manzil kerak bo‘lsa, masalan server uchun yoki DHCP’siz tarmoq uchun, uni terminaldan o‘rnating:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` avtomatik manzillashni tiklaydi, `omarchy network ethernet status` esa ulanish tezligi va joriy manzilni ko‘rsatadi. Agar `--dns` bilan DNS o‘rnatsangiz, simli profil o‘sha sozlamani saqlaydi. Butun tizim bo‘ylab avtomatik DNS’ni tiklash uchun _Setup > Network > DNS > DHCP_ ni tanlang.

## Terminaldan tarmoq bilan ishlash

Tarmoq paneli qiladigan hamma narsaning buyrug‘i bor, agentingiz ham aynan shundan foydalanadi:

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy network wifi status` | Radio, ulanish, signal, diapazon va IP |
| `omarchy network wifi list --rescan` | Yaqin atrofdagi tarmoqlar (saqlanganlari uchun `--known`) |
| `omarchy network wifi connect <ssid>` | Tarmoqqa ulanish |
| `omarchy network wifi disconnect` | Joriy tarmoqdan chiqish |
| `omarchy network wifi forget <ssid>` | Saqlangan tarmoqni o‘chirish |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radiosi |
| `omarchy network ethernet status` | Simli interfeyslar, ulanish tezligi va IP |
| `omarchy network ethernet static`, `dhcp` | Qat’iy yoki avtomatik manzil |

Ko‘pchiligiga skript o‘qiy oladigan chiqish uchun `--json` qo‘shing.

## DNS

Omarchy tarmog‘ingiz DHCP orqali beradigan DNS’dan foydalanadi. Buni butun mashina uchun _Setup > Network > DNS_ ostida bekor qilishingiz mumkin, u yerda Cloudflare va Google bir marta bosish masofasida. O‘zingizning serverlaringizni kiritish uchun _Custom_ ni tanlang.

Terminaldan `omarchy dns` joriy provayderni chiqaradi va `omarchy dns Cloudflare` uni o‘rnatadi.

## Wi-Fi diapazonini mahkamlash

Agar routeringiz 2.4GHz, 5GHz va 6GHz ni bitta tarmoq nomiga joylashtirsa, noutbukingiz ba’zan sekiniga yopishib qoladi. `omarchy network band` qaysi diapazonda ekaningizni ko‘rsatadi, `omarchy network band 5` esa uni mahkamlaydi. Qayta o‘zi tanlashiga ruxsat berish uchun `auto` dan foydalaning.

Bu muayyan kirish nuqtasini emas, diapazonni mahkamlaydi, shuning uchun siz AP’lar orasida odatdagidek rouming qilishda davom etasiz.

## Qanchalik tez?

_Trigger > Speed Test > Network Speed Test_ haqiqiy yuborish va yuklab olish tezligingizni bir juft siferblat bilan o‘lchaydi. Terminaldan bu `omarchy network speedtest down` yoki `up`. U Omarchy’ning o‘z xizmatiga nisbatan o‘lchaydi va faqat o‘zining test uzatishlarini hisoblaydi, shuning uchun bir vaqtda ishlayotgan boshqa yuklab olishlar natijani sekinlashtirishi mumkin, lekin unga qo‘shilmaydi. (Agar boshqa tor joyni benchmark qilayotgan bo‘lsangiz, o‘sha menyuda uning yonida disk tezligi testi ham bor.)

## Kompyuteringiz nomini o‘zgartirish

Kompyuteringiz nomi — boshqa mashinalar tarmoqda va Tailscale’da ko‘radigan nom. Siz uni o‘rnatish paytida tanlagansiz va uni Omarchy menyusidagi _Setup > Network > Hostname_ bilan yoki terminalda `omarchy setup hostname workshop` bilan o‘zgartirasiz.

Nom harflar, raqamlar va defislardan foydalanishi mumkin, uzunligi 63 belgigacha bo‘lishi mumkin va defis bilan boshlanishi yoki tugashi mumkin emas.

## Xavfsizlik devori

Xavfsizlik devori sukut bo‘yicha yoqilgan va barcha kiruvchi trafikni bloklaydi, bitta istisno bilan: 53317-port, shuning uchun LocalSend fayl ulashishi (qarang: [GUIlar](20-guis.md)) qutidan chiqqan zahoti ishlaydi.

SSH, bu mashinaga masofadan kirish uchun, siz uni _Setup > Security > SSHD_ bilan yoqmaguningizcha o‘chiq turadi; bu xizmatni ishga tushiradi, 22-portni brute force’ga qarshi tezlik cheklovi bilan ochadi va kalitga ruxsat beradi. Docker ham qattiq cheklangan, shuning uchun konteynerlar tasodifan o‘zlarini dunyoga ochib qo‘ya olmaydi. To‘liq hikoya uchun qarang: [xavfsizlik](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) — barcha kompyuterlaringiz va serverlaringizga internet orqali yetib borishni oddiy va xavfsiz qiladigan mesh VPN. Uni _Install > Service > Tailscale_ bilan o‘rnating.

Bu sizga yuqori panelda Tailscale panelini beradi, u tailnet’ingizga (Tailscale’ning mashinalaringizdan iborat shaxsiy tarmog‘ingizga bergan nomi) ulanadi va undan uziladi, hisoblarni almashtiradi va chiqish tugunini tanlaydi. O‘z mashinalaringiz ham, Mullvad mintaqalari ham o‘sha ro‘yxatda ko‘rinadi.

Panel shuningdek mashinalaringizni ko‘rib chiqadi va Taildrop, Tailscale’ning fayl yuborishi, aynan shu yerda joylashgan:

| Kalit | Tanlangan mashinada |
| --- | --- |
| `s` | Unga fayllar yuborish |
| `c` | Uning IP’sini nusxalash |
| `n` | Uning nomini nusxalash |
| `d` | Uning to‘liq DNS nomini nusxalash |

Terminaldagi muqobili `omarchy tailscale send <machine> [file...]`. Sizga yuborilgan fayllar avtomatik ravishda `~/Downloads` ga tushadi va kelganini e’lon qiladigan xabarnoma siz uni ochish uchun bosguningizcha yoki yopib tashlaguningizcha kutadi, shuning uchun siz yo‘g‘ingizda kelgan fayl qaytganingizda ham o‘sha yerda turadi.

Uni o‘rnatish Tailscale admin konsoli uchun veb-ilovani ham qo‘shadi.

## Boshqa VPN’lar

Tailscale va NordVPN’ning _Install > Service_ ostida o‘rnatuvchilari bor (qarang: [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md)). Ish beruvchingiz yoki provayderingiz konfiguratsiya fayli sifatida beradigan VPN uchun NetworkManager’dan to‘g‘ridan-to‘g‘ri terminaldan foydalanasiz. Tarmoq paneli VPN ulanishlarini ro‘yxatga olmaydi, shuning uchun ularni yoqish va o‘chirish ham o‘sha yerda amalga oshiriladi.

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

`--ask`, agar VPN talab qilsa, foydalanuvchi nomi va parolni so‘raydi. `nmtui` ham ikkala turni ham _Activate a connection_ ostida yoqishi va o‘chirishi mumkin.

## Ishlamay qolganda

Qayta ishga tushirishdan oldin, muammo chiqarayotgan qismni o‘zini qayta ishga tushirib ko‘ring: Omarchy menyusida _Update > Hardware > Wi-Fi_. Qarang: [muammolarni bartaraf etish](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Wi-Fi va Bluetooth uskunasi umuman ishlayaptimi-yo‘qmi tekshirish uchun `omarchy rollcall` ni ishga tushiring. Qarang: [barcha uskunam ishlayaptimi?](50-troubleshooting.md#is-all-my-hardware-working).
