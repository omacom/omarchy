# Yuqori panel

Ekraningizning yuqori qismidagi chiziq — yuqori paneldir. U ish maydonlaringizni, soatni hamda ovoz, tarmoq, batareya va qolgan narsalarning holatini koʻrsatadi, undagi har bir belgi esa oʻsha narsalarni oʻzgartiradigan panelni ochadi. Bu ish stolining doim ekranda turadigan yagona qismi, shuning uchun oʻsha kichkina belgilarning barchasi nima qilishini bilib qoʻygan maʼqul.

Yuqori panel Omarchy shell tarkibiga kiradi; bu bitta dastur menyuni, bildirishnomalarni, ovoz balandligi va yorqinlik qalqib chiquvchi oynalarini hamda bloklash ekranini ham chizadi. Shuning uchun u qolgan hamma narsa bilan mukammal uygʻunlashadi va panel yangi ilovani ishga tushirmasdan, bir zumda ochiladi.

## Sukut boʻyicha unda nimalar bor

Yuqori panel uchta boʻlimdan iborat:

- **Chap:** Omarchy logotipi (Omarchy menyusini ochadi) va ish maydoni indikatorlari.
- **Markaz:** holat [indikatorlari](#indicators), soat, Elsewhen (jahon soati), ob-havo va Omarchy yangilanishi belgisi.
- **Oʻng:** tizim treyi (ishlab turgan ilovalarning belgilari), klaviatura tartibi, agentlar, bluetooth, audio, tarmoq, displey va quvvat.

![Yuqori panelning chap qismi: Omarchy logotipi va ish maydoni raqamlari](images/top-bar-left.webp)
![Yuqori panelning markazi: holat indikatorlari, soat, jahon soati va ob-havo](images/top-bar-center.webp)

![Yuqori panelning oʻng qismi: trey, keyin agentlar, bluetooth, audio, displey, tarmoq va quvvat](images/top-bar-right.webp)

Ulardan bir nechtasi faqat aytadigan gapi boʻlgandagina koʻrinadi:

- Klaviatura tartibi faqat bir nechta tartib yoki kiritish usulini sozlagan boʻlsangizgina paydo boʻladi.
- Yangilanish belgisi faqat Omarchy yangilanishi kutib turgandagina paydo boʻladi.
- Web-kamerangiz ishlatilayotganda oʻng tomonda kamera vidjeti paydo boʻladi; unda uning tasviri uchun gamma, kontrast va toʻyinganlik boʻladi.
- Shure MV7+ vidjeti oʻng tomonda oʻsha mikrofon ulangan paytda paydo boʻladi.

## Bosib koʻrish

Deyarli har bir vidjet chap, oʻng va oʻrta bosishga nimadir qiladi, bir nechtasi esa aylantirishga ham javob beradi. Odamlar oʻtkazib yuboradigan qismi mana shu: yaxshi narsalarning koʻpi oʻng va oʻrta tugmalarda yashiringan.

| Vidjet | Chap | Oʻng | Oʻrta / aylantirish |
| --- | --- | --- | --- |
| Menyu | Omarchy menyusi | Yangi terminal | — |
| Ish maydonlari | Shu monitorda oʻsha ish maydoniga oʻtish | — | Aylantirish: keyingi/oldingi ish maydoni |
| Soat | Kalendar qalqib chiquvchi oynasi | Yorliq formatini navbat bilan almashtirish | Oʻrta: vaqt mintaqasini tanlash |
| Jahon soati | Jahon soati paneli | Yangilash | Oʻrta: yangilash |
| Ob-havo | Ob-havo maʼlumoti qalqib chiquvchi oynasi | Toʻliq ob-havoni bildirishnoma sifatida | Oʻrta: yangilash |
| Audio | Audio paneli | Ovozsiz qilish | Oʻrta: panel · aylantirish: ovoz balandligi |
| Mikrofon | Mikrofonni ovozsiz qilish | — | Oʻrta: audio paneli · aylantirish: kirish ovozi balandligi |
| Tarmoq | Tarmoq paneli | — | — |
| Bluetooth | Bluetooth paneli | Radioni almashtirish | — |
| Displey | Displey paneli | — | Aylantirish: yorqinlik |
| Quvvat | Quvvat paneli | Batareya foizini almashtirish | Oʻrta: keyingi · aylantirish: oldingi/keyingi |
| Media | Ijro/pauza | Muqova rasmi qalqib chiquvchi oynasi | Oʻrta: keyingi · aylantirish: oldingi/keyingi |
| Agentlar | Agentlar paneli | Agentingizni ishga tushirish | Oʻrta: foydalanish maʼlumotini yangilash |
| Trey | Tortmani ochish uchun ustiga olib borish | Boshqarish uchun shevron ustida oʻng tugma | — |
| Omarchy yangilanishi | Yangilanishni ishga tushirish | — | — |

Bu jadvaldagi hamma narsa ham yuqori panelingizda dastlabki holatda boʻlavermaydi. Media vidjeti (hozir nima ijro etilayotgani, aylanib turadigan trek va ijrochi bilan) ham, mikrofon vidjeti ham ichiga oʻrnatilgan, lekin sukut boʻyicha oʻchirilgan. Xohlasangiz, [panelni qayta tartibga solish](#rearranging-the-bar) ostida tasvirlanganidek ularni qoʻshing.

## Panellar

Yuqori paneldagi belgini bosish panelni ochadi; bu maslahat oynasi emas, slayderlari, roʻyxatlari va klaviatura navigatsiyasi bor toʻlaqonli qalqib chiquvchi oyna. Har birining tezkor tugmasi ham bor, shuning uchun 16 pikselli belgini nishonga olishga hech qachon majbur boʻlmaysiz:

| Tugmalar birikmasi | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Tarmoq |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Displey |
| `Super + Ctrl + P` | Quvvat |
| `Super + Ctrl + Alt + D` | Kalendar |
| `Super + Ctrl + Alt + E` | Jahon soati |
| `Super + Ctrl + X` | Agentlar |
| `Super + Ctrl + 1-9` | Oʻng boʻlimdagi n-panelni almashtirish |

Bluetooth, Audio, Display va Power Omarchy menyusidagi _Setup > Hardware_ ostida ham bor, Wi-Fi esa _Setup > Network_ ostida; har biri uning belgisi panelda turgancha bor.

Panellar shunchaki koʻrsatkichlar emas. Ishni aynan oʻsha yerda qilasiz:

- **Audio** da asosiy ovoz balandligi slayderi, chiqish qurilmasini tanlash va har bir ilova uchun mikser bor, shuning uchun qolgan hamma narsaga tegmasdan oʻsha bitta brauzer yorligʻining ovozini pasaytirishingiz mumkin.
- **Network** Wi-Fi ni qidiradi, signal kuchini koʻrsatadi, ulanadi va DNS provayderini tanlash imkonini beradi.
- **Bluetooth** qurilmalaringizni ulanish/uzish va batareya darajalari bilan roʻyxat qiladi. Yangisini ulash [ovoz va Bluetooth](#sound-and-bluetooth) ostida yoritilgan.
- **Power** batareyangizning zaryadini, oʻlchamini va sogʻligʻini hamda oxirgi uyqu qancha batareya ishlatganini koʻrsatadi. U batareya darajasining oxirgi 24 soati va quvvatda boʻlgan vaqt grafigini (bir soat ustiga olib borsangiz, u nimani ishlatganini koʻrsatadi) ekran yonib turgan vaqtingiz bilan yonma-yon chizadi. Shuningdek, u batareyani ayash uchun zaryadlashni cheklaydi (sayohat qilganingizda kerak boʻladigan, 100% gacha bir martalik toʻldirish bilan) va quvvat profillarini almashtiradi (batareya va AC uchun alohida tanlovni eslab qoladi).
- **Display** bir vaqtda bitta displeyni, uning yorqinligi, matn oʻlchami, masshtabi, aniqligi va yangilanish tezligi bilan koʻrsatadi. Bir nechta ekran boʻlsa, pastdagi xarita ularning barchasini nisbiy oʻlchamlarida koʻrsatadi: tartiblash uchun birini boshqasining yoniga sudrab olib boring, aylantirish uchun birini oʻng tugma bilan bosing yoki butun sozlamani Extend bilan Mirror oʻrtasida almashtiring. Batafsil maʼlumot uchun [monitorlar](34-monitors.md) ga qarang.
- **Clock** ISO hafta raqamlari va oylar boʻylab oʻtish bilan oylik panjarani ochadi.
- **World clock** har bir shahar uchun bitta qator saqlaydi, uning ob-havosi va kuni qanday oʻtayotgani bilan. Qidiruv vaqt mintaqalarini ham, shaharchalarni ham topadi, shuning uchun Fort Lauderdale — Fort Lauderdale, New York emas. Agar yuqori qatorda notoʻgʻri shahar aytilsa, uni bosing va qayerda ekaningizni ayting. Boshqa vaqt mintaqasidagi joyni tanlasangiz, tizim soati ham oʻsha yerga koʻchadi; bu sayohat qilganingizda qoʻl keladi. Shahar ustiga olib borib, odam tugmasini bossangiz, u yerda kim yashashini aytishingiz mumkin: oddiy ismlar yoki ularning yuzlarini ham olib kelish uchun `@` GitHub xendllari.

Har bir panel sichqonchani ham, klaviaturani ham qabul qiladi: strelkalar harakatlanadi, `Return` faollashtiradi, `Tab` qoʻshni panelga oʻtadi va `Esc` yopadi.

`Super + Ctrl + 1-9` oʻng boʻlimdagi panellarni chapdan oʻngga sanaydi, treyni oʻtkazib yuboradi, chunki uning oʻz paneli yoʻq. Shuning uchun raqam siz koʻrsatadigan belgiga mos keladi.

### Tailscale va Dropbox

Yana ikkita vidjet yuqori panelda faqat mos xizmatni _Install > Service_ dan oʻrnatganingizdan keyingina paydo boʻladi va ikkalasi ham holatni xabar qilishdan koʻproq ish qiladi. Xizmatlarning oʻzi uchun [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md) ga qarang.

**Tailscale** paneli tailnet ingizga (Tailscale mashinalaringizdan hosil qiladigan shaxsiy tarmoqqa) ulanadi va undan uziladi, hisoblar oʻrtasida almashadi hamda chiqish tugunini — internet trafikingiz chiqib ketadigan mashinani — tanlaydi (oʻz mashinalaringiz ham, Mullvad mintaqalari ham oʻsha roʻyxatda koʻrinadi).

U mashinalaringizni ham koʻrib chiqadi. Bittasi tanlanganda, `s` unga Taildrop, Tailscale ning fayl uzatishi, orqali fayllar yuboradi; bu faylni telefoningizga yoki boshqa noutbukka koʻchirishning eng tez yoʻli. `c` mashinaning IP sini, `n` uning nomini va `d` uning toʻliq DNS nomini nusxalaydi. Har bir mashina qatorida yuborish tugmasi ham bor, agar bosishni afzal koʻrsangiz. Terminaldan xuddi shu narsa `omarchy tailscale send <machine> [file...]` dir. Batafsil maʼlumot uchun [tarmoq](36-networking.md) ga qarang.

**Dropbox** paneli kirishni boshqaradi, qancha saqlash joyi ishlatganingizni koʻrsatadi va yaqinda sinxronlangan fayllarni roʻyxat qiladi.

Ikkala xizmatdan birini olib tashlash uning vidjetini yuqori paneldan ham olib tashlaydi.

## Ovoz va Bluetooth

Eshitadigan va sizni eshitadigan narsalar haqidagi hamma narsani ikkita panel qamrab oladi: `Super + Ctrl + A` dagi Audio va `Super + Ctrl + B` dagi Bluetooth. Ikkalasi ham yuqori paneldagi belgilaridan ochiladi.

### Bluetooth quloqchinlar, karnaylar, sichqonchalar va klaviaturalarni ulash

1. Qurilmani juftlash rejimiga oʻtkazing. Bu odatda chiroq miltillay boshlaguncha uning quvvat yoki Bluetooth tugmasini uzoq bosib turishdir.
2. Bluetooth panelini `Super + Ctrl + B` bilan oching. U ochilishi bilan qidiradi. Agar Bluetooth oʻchirilgan boʻlsa, avval uni panelda yoqing.
3. Qurilmani _AVAILABLE_ ostida toping va _Pair_ ni bosing.

Boʻldi. Qurilma _CONNECTED_ ga koʻtariladi va shundan keyin yaqin atrofda yoqilganda oʻzi qayta ulanadi. U uzoqda boʻlganda panelda _PAIRED_ ostida qoladi; u yerda uni qoʻlda _Connect_ qilishingiz, _Disconnect_ qilishingiz yoki boshidan boshlash uchun _Forget_ qilishingiz mumkin.

Agar quloqchinlar ulangandan keyin ham ovoz noutbukdan chiqaversa, ularni Audio panelida chiqish sifatida tanlang.

### Ovoz qayerdan chiqishi va qayerga kirishini tanlash

Audio paneli uch qismdan iborat:

- _OUTPUT_ da ovoz balandligi va ovoz borishi mumkin boʻlgan har bir joy bor: noutbuk karnaylari, quloqchinlar, HDMI orqali monitor, Bluetooth karnay. Hamma narsani, jumladan allaqachon ijro etilayotganini ham, oʻsha yerga yuborish uchun bittasini bosing.
- _INPUT_ mikrofonlar uchun xuddi shuni qiladi.
- _SOURCES_ hozir ovoz chiqarayotgan har bir ilovani oʻz ovoz balandligi bilan roʻyxat qiladi, shuning uchun qolganlariga tegmasdan bitta brauzer yorligʻi yoki oʻyinning ovozini pasaytirishingiz mumkin. U faqat nimadir ijro etilayotganda koʻrinadi.

Klaviaturada ovoz balandligi va ovozsiz qilish tugmalari kutilganini qiladi, `Alt` bilan ovoz balandligini oshirish yoki pasaytirish esa kichikroq qadamlar bilan harakatlanadi. `Shift + Mute` keyingi chiqishga sakraydi; bu karnaylar bilan quloqchinlar oʻrtasida almashishning tez yoʻli. Mikrofonni ovozsiz qilish tugmasi mikrofonni ovozsiz qiladi.

### Terminaldan

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth yoqilganmi va nimalar ulangan |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radiosi, qayta yuklashlar osha eslab qolinadi |
| `omarchy bluetooth scan` | Yaqin atrofdagi qurilmalarni qidirish |
| `omarchy bluetooth pair "AirPods Pro"` | Qurilmani nomi yoki manzili boʻyicha juftlash, ishonish va ulash |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panel tugmalari bilan bir xil |
| `omarchy audio output switch` | Keyingi chiqishga sakrash |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ovoz balandligi yoki nozik qadamlar uchun `+1` va `-1` |
| `omarchy audio input mute` | Mikrofonni ovozsiz qilish yoki ovozini ochish |

Agar ovoz yoki Bluetooth butunlay ishlamay qolsa, [muammolarni bartaraf etish](50-troubleshooting.md) ga qarang.

## Indikatorlar

Markazdagi kichkina toʻplam — indikatorlar vidjeti. Bular siz yoqqan rejimlar uchun holat belgilaridir: bezovta qilmaslik, tungi yorugʻlik, navbatga qoʻyilgan [eslatma](13-reminders.md), faol ekran yozuvi va uygʻoq qolish, shuningdek parolsiz sudo yoki [parolsiz kirish](49-security.md#passwordless-login) yoqilgan paytdagi qizil ogohlantirishlar. Ular rejim faol boʻlganda yonadi, aks holda yoʻlda turmaydi. Faol boʻlmaganlari oʻtiradigan joyning aynan yoniga olib borsangiz, ular xira boʻlib koʻrinadi, shuning uchun tezkor tugmasini bilmasdan ham yoqish uchun bittasini bosishingiz mumkin. Faol bittasini bosish uni yana oʻchiradi. Yana bittasi faqat holat uchun: kimdir bu mashinaga gliff orqali ulangan paytda masofaviy sessiya qizil yonadi. Rejimlarning oʻzi [almashtirgichlar](16-toggles-idle-screensaver.md) da yoritilgan.

Agar ularning doim koʻrinib turishini afzal koʻrsangiz, [konfiguratsiya fayli](#the-config-file) dagi `omarchy.indicators` yozuvida `alwaysShow` ni `true` qilib qoʻying. Agar ulardan faqat baʼzilari sizga muhim boʻlsa, xohlaganlaringizni `items` da roʻyxat qiling: `["Dnd", "Reminder", "NightLight"]`. Indikatorlar vidjetidan bittadan koʻp boʻlishi mumkin, shuning uchun turli boʻlimlar turli kichik toʻplamlarni koʻrsatishi mumkin.

## Panelni qayta tartibga solish

Narsalarni koʻchirish uchun konfiguratsiya faylini ochishingiz shart emas. Buni sichqoncha bilan qilasiz:

- **Panelni koʻchirish.** Panelning markaz atrofidagi boʻsh joyini ushlab, uni boshqa ekran chetiga tomon sudrab olib boring, panel oʻsha yerga koʻchadi. Chap, oʻng, yuqori yoki past — hammasi ishlaydi va har bir vidjet moslashadi (vertikal panellar ixcham, faqat belgidan iborat shakllarga qaytadi). Bosib ushlab turish ham xuddi shu sudrashni boshlaydi.
- **Uning fonini oʻzgartirish.** Panel fonini shaffofdan oynasimon va xira holatga navbat bilan almashtirish uchun oʻsha boʻsh joyni chap tugma bilan ikki marta bosing.
- **Vidjetni koʻchirish.** Har qanday vidjetni qayta tartiblash yoki boshqa boʻlimga tashlash uchun sudrab olib boring. Boshqa vidjetlar u qoʻnadigan joyda oʻrin boʻshatish uchun ikki tomonga suriladi.

Panelning oʻrtasi — quti: undagi hamma narsa bitta guruh sifatida markazda qoladi, uning ikki tomonidagi vidjetlar esa uning chetlariga osilib turadi. Vidjetni sudraganingizda quti kontur sifatida, boʻsh boʻlganda esa panel boʻylab chiziq sifatida koʻrinadi va siz uning ichiga yoki yoniga tashlashingiz mumkin. Tashlash qutiga tushadigan boʻlsa, quti vidjetni qabul qilish uchun kattalashadi.

Atrofda boʻlishini xohlaydigan, lekin doim koʻrinib turishini istamaydigan vidjet treyning tortmasiga kirishi mumkin: uni trey ustiga sudrab olib boring, tortma uni qabul qilish uchun ochiladi. U u yerda ilova belgilaridan keyin oʻtiradi, tortma koʻringanda har safar koʻrinadi va paneli ochiq turganda tortmasini ochiq saqlaydi. Uni panelga qaytarish uchun tortmadan panelga sudrab chiqaring.

Agar menyudan tanlashni afzal koʻrsangiz, _Appearance > Menu Bar_ da joylashuv bor, _Background_ esa panel qanday chizilishini tanlaydi: _Opaque_, _Glassy_ (shaffof, orqasidagi narsa xiralashtirilgan) yoki _Clear_.

Xuddi shu narsalarning buyruqlari ham bor; [dotfiles](44-dotfiles.md) sozlamasi uchun sizga kerak boʻladigani mana shu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidjetni butunlay qoʻshish yoki olib tashlash uchun plagin buyruqlaridan foydalaning. `omarchy plugin list` shell biladigan har bir vidjetni uning id si bilan chop etadi, keyin esa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Panelni yashirish

`Super + Shift + Space` panelni oʻchirib-yoqadi. Panellar va tezkor tugmalar ishlashda davom etadi, siz shunchaki piksellarni qaytarib olasiz. U menyudagi _Appearance > Menu Bar > Hide_ ostida ham bor.

## Konfiguratsiya fayli

Bularning barchasi `~/.config/omarchy/shell.json` da, `bar` kaliti ostida saqlanadi. Mana uning qisqartirilgan nusxasi:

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

Har bir vidjet beshta tartib massividan biridagi bitta yozuvdir va uning sozlamalari aynan oʻsha yozuvning ichida turadi. Alohida sozlamalar fayli ham, `config` ichki obyekti ham yoʻq. Soatning `format`, `formatAlt` (oʻng bosish navbat bilan oʻtadigani) va `verticalFormat` lari hammasi aynan `{ "id": "omarchy.clock" }` da yashaydi.

`center` — panel oʻrtasidagi quti: undagi hamma narsa ekranda bitta guruh sifatida markazlashtiriladi. `centerBegin` va `centerEnd` qutining ikki tomoniga osilib turadi; soat ob-havo va yangilanish belgisi kelib-ketib turganda ham aynan markazda qolishi mana shunday taʼminlanadi. `center` ga bir nechta vidjet qoʻysangiz, ular birga markazlashtiriladi; uni boʻsh qoldirsangiz, `centerBegin` va `centerEnd` panelning oʻrtasida uchrashadi.

Ichga singdirib olishga arziydigan bitta qoida: **oʻz `shell.json` ingiz boʻlgach, hisobga olinadigani oʻsha**. Hech narsani moslashtirmaguningizcha, shell Omarchy ning sukut boʻyicha faylini oʻqiydi. Vidjetni sudragan, `omarchy bar` ni ishga tushirgan yoki faylni oʻzingiz tahrirlagan oningizdan boshlab, u sizniki. Omarchy oʻz sukut boʻyicha sozlamalarini faylingizga qoʻshib aralashtirmaydi, shuning uchun kelajakdagi Omarchy nashrlaridagi yangi sukut boʻyicha vidjetlar panelingizda avtomatik paydo boʻlmaydi. `omarchy bar defaults` toza holatdan boshlashni xohlaganingizda istalgan payt yetkazib berilgan tartibni qaytaradi.

Xuddi shu fayl `bar` kalitidan tashqarida, yuqori darajada kutish vaqtlaringizni ham saqlaydi. [kutish rejimi](16-toggles-idle-screensaver.md#idle) ga qarang.
