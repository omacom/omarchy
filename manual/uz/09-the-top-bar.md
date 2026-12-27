# Yuqori panel

Ekraningizning yuqori qismidagi tasma — bu yuqori panel. U ish joylaringizni, soatni hamda ovoz, tarmoq, batareya va boshqalar holatini ko'rsatadi, undagi har bir belgi esa o'sha narsalarni o'zgartiradigan panelni ochadi. Bu ish stolining doim ekranda turadigan yagona qismi, shuning uchun o'sha kichkina belgilarning har biri nima qilishini bilib qo'ygan ma'qul.

Yuqori panel Omarchy shell tarkibiga kiradi — bu menyuni, bildirishnomalarni, ovoz va yorqinlik ochiluvchi oynalarini hamda ekran qulfini ham chizadigan yagona dastur. Shuning uchun u qolgan hamma narsa bilan mukammal uyg'unlashadi va shuning uchun panel yangi ilovani ishga tushirish o'rniga bir zumda ochiladi.

## Standart holatda unda nimalar bor

Yuqori panel uchta bo'limdan iborat:

- **Chap:** Omarchy logotipi (Omarchy menyusini ochadi) va ish joylari indikatorlari.
- **Markaz:** holat [indikatorlari](#indicators), soat, Elsewhen (dunyo soati), ob-havo va Omarchy yangilanishi belgisi.
- **O'ng:** tizim trayi (ishlayotgan ilovalarning belgilari), klaviatura tartibi, agentlar, bluetooth, audio, tarmoq, ekran va quvvat.

![Yuqori panelning chap qismi: Omarchy logotipi va ish joylari raqamlari](images/top-bar-left.webp)
![Yuqori panelning markazi: holat indikatorlari, soat, dunyo soati va ob-havo](images/top-bar-center.webp)

![Yuqori panelning o'ng qismi: tray, keyin agentlar, bluetooth, audio, ekran, tarmoq va quvvat](images/top-bar-right.webp)

Ulardan bir nechtasi faqat aytadigan gapi bo'lgandagina ko'rinadi:

- Klaviatura tartibi faqat bir nechta tartib yoki kiritish usulini sozlagan bo'lsangizgina chiqadi.
- Yangilanish belgisi faqat Omarchy yangilanishi kutib turgandagina chiqadi.
- Veb-kamerangiz ishlatilayotganda o'ng tomonda kamera vidjeti chiqadi, uning rasmi uchun gamma, kontrast va to'yinganlik sozlamalari bilan.
- Shure MV7+ vidjeti o'sha mikrofon ulangan vaqtda o'ng tomonda chiqadi.

## Bosish orqali boshqarish

Deyarli har bir vidjet chap, o'ng va o'rta bosishga nimadir qiladi, bir nechtasi esa aylantirishga ham javob beradi. Odamlar aynan shu qismni o'tkazib yuboradi: o'ng va o'rta tugmalar yaxshi narsalarning ko'pi yashiringan joydir.

| Vidjet | Chap | O'ng | O'rta / aylantirish |
| --- | --- | --- | --- |
| Menyu | Omarchy menyusi | Yangi terminal | — |
| Ish joylari | Shu monitorda o'sha ish joyiga o'tish | — | Aylantirish: keyingi/oldingi ish joyi |
| Soat | Kalendar ochiluvchi oynasi | Yorliq formatini almashtirish | O'rta: vaqt mintaqasini tanlash |
| Dunyo soati | Dunyo soati paneli | Yangilash | O'rta: yangilash |
| Ob-havo | Prognoz ochiluvchi oynasi | To'liq ob-havoni bildirishnoma sifatida | O'rta: yangilash |
| Audio | Audio paneli | Ovozni o'chirish | O'rta: panel · aylantirish: ovoz balandligi |
| Mikrofon | Mikrofonni o'chirish | — | O'rta: audio paneli · aylantirish: kirish ovoz balandligi |
| Tarmoq | Tarmoq paneli | — | — |
| Bluetooth | Bluetooth paneli | Radioni yoqish/o'chirish | — |
| Ekran | Ekran paneli | — | Aylantirish: yorqinlik |
| Quvvat | Quvvat paneli | Batareya foizini yoqish/o'chirish | — |
| Media | Ijro/pauza | Muqova rasmi ochiluvchi oynasi | O'rta: keyingi · aylantirish: oldingi/keyingi |
| Agentlar | Agentlar paneli | Agentingizni ishga tushirish | O'rta: foydalanishni yangilash |
| Tray | Tortmani ochish uchun kursorni olib boring | Boshqarish uchun shevron ustiga o'ng tugma | — |
| Omarchy yangilanishi | Yangilanishni ishga tushirish | — | — |

O'sha jadvaldagi hamma narsa ham yuqori panelingizda dastlabki holatda bo'lavermaydi. Media vidjeti (hozir nima ijro etilayotgani, aylanib turadigan trek va ijrochi bilan) ham, mikrofon vidjeti ham ichiga o'rnatilgan, lekin standart holatda o'chirilgan. Xohlasangiz ularni qo'shing, [yuqori panelni qayta tartiblash](#rearranging-the-bar) bo'limida tasvirlanganidek.

## Panellar

Yuqori paneldagi belgini bosish panelni ochadi, bu esa maslahat oynasi emas, balki slayderlar, ro'yxatlar va klaviatura navigatsiyasi bor to'laqonli ochiluvchi oyna. Ularning har birida tezkor tugma ham bor, shuning uchun 16 pikselli belgini nishonga olishga hech qachon majbur bo'lmaysiz:

| Tezkor tugma | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Tarmoq |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ekran |
| `Super + Ctrl + P` | Quvvat |
| `Super + Ctrl + Alt + D` | Kalendar |
| `Super + Ctrl + Alt + E` | Dunyo soati |
| `Super + Ctrl + X` | Agentlar |
| `Super + Ctrl + 1-9` | O'ng bo'limdagi n-panelni yoqish/o'chirish |

Bluetooth, Audio, Display va Power Omarchy menyusida _Setup > Hardware_ ostida ham bor, Wi-Fi esa _Setup > Network_ ostida, har biri uning belgisi panelda turganicha.

Panellar shunchaki ko'rsatkichlar emas. Ular ishni haqiqatan bajaradigan joy:

- **Audio** da asosiy ovoz balandligi slayderi, chiqish qurilmasini tanlash va har bir ilova uchun mikser bor, shuning uchun qolgan hamma narsaga tegmasdan o'sha bitta brauzer yorlig'ining ovozini pasaytirishingiz mumkin.
- **Network** Wi-Fi ni skanerlaydi, signal kuchini ko'rsatadi, ulanadi va DNS provayderini tanlash imkonini beradi.
- **Bluetooth** qurilmalaringizni ulash/uzish va batareya darajalari bilan ro'yxatlaydi. Yangisini ulash [ovoz va Bluetooth](#sound-and-bluetooth) bo'limida yoritilgan.
- **Power** batareyangiz zaryadi, hajmi va sog'lig'ini hamda oxirgi uyqu qancha batareya ishlatganini ko'rsatadi. U oxirgi 24 soatdagi batareya darajasi va quvvatda bo'lgan vaqt grafigini ekran yoqiq bo'lgan vaqtingiz bilan yonma-yon chizadi (bir soat ustiga kursorni olib borsangiz, u nimaga ishlatilganini ko'rasiz). U batareyani asrash uchun zaryadlashni ham cheklaydi (sayohat qilganingizda uchun bir martalik 100% gacha to'ldirish bilan) va quvvat rejimlarini almashtiradi (batareya va AC uchun alohida tanlovni eslab qoladi).
- **Display** bir vaqtda bitta ekranni, uning yorqinligi, matn o'lchami, masshtabi, aniqligi va yangilanish tezligi bilan ko'rsatadi. Birdan ortiq ekran bo'lsa, pastdagi xarita ularning hammasini nisbiy o'lchamlari bilan ko'rsatadi: tartibga solish uchun birini boshqasining yoniga sudrang, aylantirish uchun biriga o'ng tugmani bosing yoki butun sozlamani Extend va Mirror o'rtasida almashtiring. Batafsil [monitorlar](34-monitors.md) bo'limiga qarang.
- **Clock** ISO hafta raqamlari va oylar bo'yicha o'tish bilan oylik panjarani ochadi.
- **World clock** har bir shahar uchun bitta qatorni, uning ob-havosi va uning kuni qanday o'tayotgani bilan saqlaydi. Qidiruv vaqt mintaqalari bilan birga shaharchalarni ham topadi, shuning uchun Fort Lauderdale — bu Fort Lauderdale, New York emas. Agar yuqoridagi qator noto'g'ri shaharni nomlasa, uni bosing va qayerdaligingizni ayting. Boshqa vaqt mintaqasidagi joyni tanlang va tizim soati ham o'sha yerga ko'chadi, bu sayohatda qulay. Shahar ustiga kursorni olib boring va u yerda kim yashashini aytish uchun odam tugmasini bosing: oddiy ismlar yoki ularning yuzlarini ham olib kelish uchun `@` GitHub identifikatorlari.

Har bir panel sichqoncha bilan birga klaviaturani ham qabul qiladi: strelkalar harakatlanadi, `Return` faollashtiradi, `Tab` qo'shni panelga o'tadi va `Esc` yopadi.

`Super + Ctrl + 1-9` o'ng bo'limdagi panellarni chapdan o'ngga sanaydi, tray o'z paneliga ega bo'lmagani uchun uni o'tkazib yuboradi. Shunday qilib, raqam siz ko'rsatadigan belgiga mos keladi.

### Tailscale va Dropbox

Ikkita yana vidjet yuqori panelda faqat mos xizmatni _Install > Service_ dan o'rnatganingizdangina chiqadi va ikkalasi ham holatni xabar qilishdan ko'proq ish qiladi. Xizmatlarning o'zi uchun [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md) bo'limiga qarang.

**Tailscale** paneli tailnet ingizni (Tailscale mashinalaringizdan yasaydigan shaxsiy tarmoq) ulaydi va uzadi, hisoblar o'rtasida almashadi va chiqish tugunini — internet trafikingiz chiqib ketadigan mashinani tanlaydi (o'z mashinalaringiz ham, Mullvad hududlari ham o'sha ro'yxatda chiqadi).

U mashinalaringizni ham ko'rib chiqadi. Bittasi tanlanganda, `s` unga Taildrop — Tailscale ning fayl uzatishi orqali fayllarni yuboradi, bu faylni telefoningizga yoki boshqa noutbukka ko'chirishning eng tez usuli. `c` mashinaning IP sini, `n` uning nomini va `d` uning to'liq DNS nomini nusxalaydi. Har bir mashina qatorida yuborish tugmasi ham bor, agar bosishni afzal ko'rsangiz. Terminaldan xuddi shu narsa — `omarchy tailscale send <machine> [file...]`. Batafsil [tarmoq](36-networking.md) bo'limiga qarang.

**Dropbox** paneli kirishni boshqaradi, qancha joy ishlatganingizni ko'rsatadi va yaqinda sinxronlangan fayllarni ro'yxatlaydi.

Ikkala xizmatdan birini olib tashlash uning vidjetini yuqori paneldan ham olib tashlaydi.

## Ovoz va Bluetooth

Eshitadiganingiz va sizni eshitadigan narsa haqidagi hamma narsani ikkita panel qamrab oladi: `Super + Ctrl + A` da Audio va `Super + Ctrl + B` da Bluetooth. Ikkalasi ham yuqori paneldagi belgilaridan ochiladi.

### Bluetooth quloqchinlar, karnaylar, sichqonchalar va klaviaturalarni ulash

1. Qurilmani ulanish rejimiga o'tkazing. Bu odatda chiroq miltillaguncha uning quvvat yoki Bluetooth tugmasini uzoq bosishdir.
2. Bluetooth panelini `Super + Ctrl + B` bilan oching. U ochilishi bilanoq skanerlaydi. Agar Bluetooth o'chirilgan bo'lsa, avval panelda uni yoqing.
3. Qurilmani _AVAILABLE_ ostida toping va _Pair_ ni bosing.

Bo'ldi shu. Qurilma _CONNECTED_ ga ko'tariladi va shundan keyin yaqin atrofda yoqilganda o'zi qayta ulanadi. U uzoqda bo'lganida panelda _PAIRED_ ostida qoladi, u yerda uni qo'lda _Connect_ qilishingiz, _Disconnect_ qilishingiz yoki boshidan boshlash uchun _Forget_ qilishingiz mumkin.

Agar quloqchinlar ulangandan keyin ham ovoz noutbukdan chiqaversa, Audio panelida ularni chiqish sifatida tanlang.

### Ovoz qayerdan chiqishi va qayerga kirishini tanlash

Audio paneli uch qismdan iborat:

- _OUTPUT_ da ovoz balandligi va ovoz borishi mumkin bo'lgan har bir joy bor: noutbuk karnaylari, quloqchinlar, HDMI orqali monitor, Bluetooth karnay. Hamma narsani o'sha yerga yuborish uchun birini bosing, jumladan allaqachon ijro etilayotganini ham. Shovqinni bekor qiladigan AirPods bu yerda batareyasini va uchta tinglash rejimini ham ko'rsatadi: _Noiseless_ dunyoni to'sib qo'yadi, _Adaptive_ unga moslashadi va _Transparent_ uni ichkariga kiritadi.
- _INPUT_ mikrofonlar uchun xuddi shuni qiladi.
- _SOURCES_ hozir ovoz chiqarayotgan har bir ilovani o'z ovoz balandligi bilan ro'yxatlaydi, shuning uchun qolganiga tegmasdan bitta brauzer yorlig'i yoki o'yinning ovozini pasaytirishingiz mumkin. U faqat nimadir ijro etilayotgandagina chiqadi.

Klaviaturada ovoz balandligi va ovozni o'chirish tugmalari kutilganini qiladi va ovoz balandligini oshirish yoki pasaytirish bilan `Alt` nozikroq qadamlar bilan harakatlanadi. `Shift + Mute` keyingi chiqishga sakraydi, bu karnaylar va quloqchinlar o'rtasida almashishning tez usuli. Mikrofonni o'chirish tugmasi mikrofonni o'chiradi.

### Terminaldan

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth yoqilganmi va nimalar ulangan |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radiosi, qayta yuklashlarda eslab qolinadi |
| `omarchy bluetooth scan` | Yaqin atrofdagi qurilmalarni qidirish |
| `omarchy bluetooth pair "AirPods Pro"` | Qurilmani nomi yoki manzili bo'yicha ulash, ishonish va ulash |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panel tugmalari bilan bir xil |
| `omarchy audio output switch` | Keyingi chiqishga sakrash |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ovoz balandligi yoki nozik qadamlar uchun `+1` va `-1` |
| `omarchy audio input mute` | Mikrofonni o'chirish yoki yoqish |

Agar ovoz yoki Bluetooth butunlay ishlamay qolsa, [nosozliklarni bartaraf etish](50-troubleshooting.md) bo'limiga qarang.

## Indikatorlar

Markazdagi kichkina to'plam — indikatorlar vidjeti. Bular siz yoqqan rejimlar uchun holat belgilaridir: bezovta qilmaslik, tungi yorug'lik, navbatga qo'yilgan [eslatma](13-reminders.md), faol ekran yozuvi va uyg'oq qolish, shuningdek parolsiz sudo yoki [parolsiz kirish](49-security.md#passwordless-login) yoqilgan vaqtdagi qizil ogohlantirishlar. Ular rejim faol bo'lganda yonadi, aks holda yo'lda turmaydi. Kursorni ularning yoniga, faol bo'lmaganlari o'tiradigan joyga olib boring va ular xira bo'lib ko'rinadi, shuning uchun tezkor tugmasini bilmasdan birini bosib yoqishingiz mumkin. Faolini bosish uni qayta o'chiradi. Yana bittasi faqat holat uchun: kimdir ushbu mashinaga gliff orqali ulangan vaqtda masofaviy sessiya qizil yonadi. Rejimlarning o'zi [yoqish/o'chirish rejimlari](16-toggles-idle-screensaver.md) bo'limida yoritilgan.

Agar ularning doim ko'rinib turishini afzal ko'rsangiz, [konfiguratsiya fayli](#the-config-file) dagi `omarchy.indicators` yozuvida `alwaysShow` ni `true` qilib qo'ying. Va agar faqat ba'zilari sizga muhim bo'lsa, xohlaganlaringizni `items` da ro'yxatlang: `["Dnd", "Reminder", "NightLight"]`. Birdan ortiq indikatorlar vidjetiga ega bo'lishingiz mumkin, shuning uchun turli bo'limlar turli to'plamlarni ko'rsatishi mumkin.

## Yuqori panelni qayta tartiblash

Narsalarni ko'chirish uchun konfiguratsiya faylini ochishingiz shart emas. Buni sichqoncha bilan qilasiz:

- **Yuqori panelni ko'chirish.** Markaz atrofidagi bo'sh joyni ushlang va uni ekranning boshqa chetiga sudrab boring, yuqori panel o'sha yerga ko'chadi. Chap, o'ng, yuqori yoki past — hammasi ishlaydi va har bir vidjet moslashadi (vertikal panellar ixcham, faqat belgilardan iborat shakllarga qaytadi). Bosib ushlab turish xuddi shu sudrashni boshlaydi.
- **Uning fonini o'zgartirish.** Yuqori panel fonini shaffofdan oynasimon va xira holatga almashtirish uchun o'sha bo'sh joyni ikki marta chap tugma bilan bosing.
- **Vidjetni ko'chirish.** Har qanday vidjetni qayta tartiblash yoki boshqa bo'limga tashlash uchun sudrab boring. Boshqa vidjetlar u qo'nadigan joyga joy ochish uchun ikki tomonga siljiydi.

Yuqori panelning o'rtasi — quti: undagi hamma narsa bitta guruh sifatida markazda qoladi, uning ikki tomonidagi vidjetlar esa uning chetlariga osilib turadi. Vidjetni sudraganingizda quti kontur sifatida, bo'sh bo'lganda esa yuqori panel bo'ylab chiziq sifatida ko'rinadi va siz uning ichiga yoki yoniga tashlashingiz mumkin. Tashlash qutiga tushadigan bo'lsa, quti vidjetni qabul qilish uchun o'sadi.

Atrofda bo'lishini xohlagan, lekin doim ko'rinib turishini istamagan vidjet tray tortmasiga kirishi mumkin: uni tray ustiga sudrab boring va tortma uni qabul qilish uchun ochiladi. U u yerda ilova belgilaridan keyin o'tiradi, tortma chiqqan har safar chiqadi va paneli ochiq turganicha tortmasini ochiq saqlaydi. Uni qaytarish uchun yuqori panelga qayta sudrab chiqarib qo'ying.

Agar menyudan tanlashni afzal ko'rsangiz, _Appearance > Menu Bar_ da joylashuv bor, _Background_ esa yuqori panel qanday chizilishini tanlaydi: _Opaque_, _Glassy_ (shaffof, orqasidagi narsa xiralashgan) yoki _Clear_.

Xuddi shu narsalarning buyruqlari ham bor, bu [dotfiles](44-dotfiles.md) sozlamasi uchun aynan kerakli narsa:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidjetni butunlay qo'shish yoki olib tashlash uchun plagin buyruqlaridan foydalaning. `omarchy plugin list` shell biladigan har bir vidjetni uning id si bilan chop etadi va keyin:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Vazifalar paneli yoki menyu paneli

Yana uchta vidjet ichiga o'rnatilgan va standart holatda o'chirilgan, yuqori panel siz kelgan kompyuterdagidek ishlashi uchun. Ular yuqori yoki pastdagi panelda ko'rinadi.

| Vidjet | U nima | Uni yoqish |
| --- | --- | --- |
| Oynalar ro'yxati | Ish joyining oynalari belgisi va sarlavhasi bo'yicha. Fokuslash uchun birini bosing yoki o'zingiz turganini kichraytirish uchun; o'rta bosish uni yopadi | `omarchy plugin enable omarchy.window-list` |
| Menyu paneli | Siz turgan ilova va uning oynalari uchun menyular, Omarchy menyusi panelda bo'lmaganda tizim uchun bitta menyu | `omarchy plugin enable omarchy.menu-bar` |
| Ekran sarlavhasi | Omarchy versiyasi va bo'sh xotira | `omarchy plugin enable omarchy.screen-title` |

Oynalar ro'yxati va menyu paneli kichraytirilgan oynalarni ham qaytarib olib keladi. Ikkalasidan biri ham bo'lmasa, o'chirilgan dok oyna kichraytirilgan vaqtda chiqadi.

Omarchy menyusi logotipi yonida Start kabi so'zni olib yurishi mumkin:

```bash
omarchy bar set omarchy.menu label Start
```

## Yuqori panelni yashirish

`Super + Shift + Space` yuqori panelni o'chiradi va qayta yoqadi. Panellar va tezkor tugmalar ishlashda davom etadi, siz shunchaki piksellarni qaytarib olasiz. U menyuda _Appearance > Menu Bar > Hide_ ostida ham bor.

## Konfiguratsiya fayli

Bularning barchasi `~/.config/omarchy/shell.json` da, `bar` kaliti ostida saqlanadi. Mana qisqartirilgan versiya:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Har bir vidjet beshta tartib massivlaridan biridagi bitta yozuvdir va uning sozlamalari o'sha yozuvning ichida joylashadi. Alohida sozlamalar fayli ham, `config` pastki obyekti ham yo'q. Soatning `format`, `formatAlt` (o'ng bosish nimaga almashtirishi) va `verticalFormat` hammasi aynan o'sha yerda, `{ "id": "omarchy.clock" }` da yashaydi.

`center` — yuqori panel o'rtasidagi quti: undagi hamma narsa ekranda bitta guruh sifatida markazlashtiriladi. `centerBegin` va `centerEnd` qutining ikki tomoniga osilib turadi, shuning uchun ob-havo va yangilanish belgisi kelib-ketib turganda ham soat aniq markazda qoladi. `center` ga birdan ortiq vidjet qo'ying va ular birgalikda markazlashtiriladi; uni bo'sh qoldiring va `centerBegin` bilan `centerEnd` yuqori panelning o'rtasida uchrashadi.

Yodda tutishga arziydigan bitta qoida: **o'z `shell.json` ingiz bo'lishi bilanoq, hisobga olinadigani — o'shanisi**. Hech narsani moslashtirmaguningizcha, shell Omarchy ning standart faylini o'qiydi. Vidjetni sudragan, `omarchy bar` ni ishga tushirgan yoki faylni o'zingiz tahrirlagan oningizdanoq, u sizniki. Omarchy o'z standartlarini faylingizga aralashtirmaydi, shuning uchun kelajakdagi Omarchy nashrlaridagi yangi standart vidjetlar yuqori panelingizda avtomatik chiqmaydi. `omarchy bar defaults` toza holatdan boshlamoqchi bo'lgan har safaringizda yetkazib berilgan tartibni qaytaradi.

Xuddi shu fayl `bar` kalitidan tashqarida, yuqori darajada bo'sh turish vaqtlaringizni ham saqlaydi. [bo'sh turish](16-toggles-idle-screensaver.md#idle) bo'limiga qarang.
