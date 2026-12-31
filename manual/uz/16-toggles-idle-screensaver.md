# Rejimlarni yoqish-oʻchirish, Boʻsh qolish va Ekran saqlagichi

Kundalik oʻzgartirib turadigan narsalaringizning koʻpi aslida sozlama emas. Bu bir soatga yoqib, keyin yana oʻchirib qoʻyadigan rejimdir: kech ishlayotganingizda tungi yorugʻlik, taqdimot qilayotganingizda bezovta qilmaslik, biror narsani tomosha qilayotganingizda uygʻoq qolish. Omarchy bularni almashuvlar deb ataydi va ularning barchasi bir xil ishlaydi: tezkor tugma, menyu bandi va buyruq — uchalasi ham bitta tugmani bosadi.

Bu bobda siz uzoqlashganingizda nima sodir boʻlishi ham yoritiladi: ekran saqlagichi, boʻsh qolganda qulflash va qulf ekrani.

### Almashuvlar menyusi

`Super + Ctrl + O` toʻgʻridan-toʻgʻri _Trigger > Toggle_ ni ochadi, yoki Omarchy menyusidan (`Super + Space`) u yerga borishingiz mumkin. Ish stoli qanday koʻrinishini oʻzgartiradigan almashuvlar uning yonida, _Appearance_ ostida joylashgan.

Terminaldan xuddi shu almashuvlar `omarchy toggle <thing>` koʻrinishida boʻladi. Butun guruhni koʻrish uchun `omarchy toggle` ni oʻzini ishga tushiring.

| Almashuv | Tezkor tugma | Buyruq |
| ------ | ------ | ------- |
| Tungi yorugʻlik | — | `omarchy toggle nightlight` |
| Bildirishnomalarni jim qilish | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Uygʻoq qolish (boʻsh qolganda qulflanmaslik) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Buzilishni qayd etish | — | `omarchy toggle crash-capture` |
| Ekran saqlagichi | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) mavzusini sinxronlash | — | `omarchy toggle theme sync` |
| Yuqori panel | `Super + Shift + Space` | `omarchy toggle bar` |
| Toʻliq ekranli ish stoli (panel va boʻshliqlarsiz) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animatsiyalar, xiralashtirish va soyalar | — | `omarchy toggle animations` |
| Sensor panel | `Touchpad Toggle` tugmasi | `omarchy device touchpad` |
| Sensorli ekran | — | `omarchy device touchscreen` |
| Toʻxtatib turish | — | `omarchy toggle suspend` |
| Gibrid GPU | — | `omarchy device gpu hybrid` |

Sensor panel, sensorli ekran va gibrid GPU almashuvlari Toggle ostida emas, _Trigger > Hardware_ (`Super + Ctrl + H`) ostida joylashgan, chunki ular faqat sizda haqiqatan ham oʻsha qurilma boʻlsagina koʻrinadi. Oʻchirib qoʻygan sensor panel yoki sensorli ekran qayta ishga tushirgandan keyin ham oʻchiq qoladi.

_Appearance_ yuqori panelni (_Menu Bar_ ostida) va animatsiyalarni, shuningdek `omarchy toggle` buyruqlari boʻlmasa ham xuddi shunday ishlaydigan bir nechta narsani oʻz ichiga oladi: yuqori paneldagi batareya foizi, standart ish maydoni tartibi va _Windows_ ostida oyna boʻshliqlari (`Super + Shift + Backspace`) hamda 1 ta oynaning kvadrat nisbati (`Super + Ctrl + Backspace`).

Ish stolida chizish uchun GPU boʻlmasa va uning oʻrniga CPU da chizishga toʻgʻri kelsa, masalan GPU si hali qoʻllab-quvvatlanmaydigan Mac larda, aksariyat virtual mashinalarda yoki grafika drayveri yuklanmay qolganda, Omarchy oʻsha seans uchun animatsiyalar, xiralashtirish va soyalarni oʻchirib qoʻyadi va bu haqda bir marta bildirishnoma bilan xabar beradi. _Appearance > Animations On_ ularni qaytarib beradi va Omarchy buni keyingi seanslar uchun ham eslab qoladi.

Almashuvni skriptdan tekshirish uchun `omarchy toggle enabled` dan foydalaning, u chiqish kodi bilan javob beradi:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Aksariyat almashuvlar `~/.local/state/omarchy/toggles/` ostidagi bayroq faylidir. Bayroqlar oʻchiq holat nomi bilan ataladi (`screensaver-off`, `suspend-off`, `bar-off`), shuning uchun ularning mavjudligi funksiya oʻchirilganini bildiradi.

### Yuqori paneldagi indikatorlar

Rejim yoqilgan boʻlsa, yuqori panelning oʻrtasida, soat yonida kichik belgi paydo boʻladi. Rejimni qayta oʻchirish uchun uni bosing. Har biri nimani anglatishi va ularni doim koʻrinadigan qilib qoʻyish uchun [indikatorlar](09-the-top-bar.md#indicators) ga qarang.

### Tungi yorugʻlik

Tungi yorugʻlik ekranni 4000K gacha ilitadi, uni yana almashtirsangiz 6500K ga qaytaradi. Uni almashuvlar menyusidan (`Super + Ctrl + O`) yoki `omarchy toggle nightlight` bilan yoqib-oʻchiring. Uni hyprsunset deb nomlangan dastur boshqaradi, agar u allaqachon ishlamayotgan boʻlsa, almashuv uni siz uchun ishga tushiradi.

Standart holatda, siz iliqlikni soʻramaguningizcha ekran oʻzgarishsiz qoladi. Agar uning oʻrniga soat boʻyicha almashinishini istasangiz, _Setup > Config > Hyprsunset_ ni oching va profilni vaqt profili bilan almashtiring:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Keyin `~/.config/hypr/autostart.lua` ga `o.launch_on_start("hyprsunset")` ni qoʻshib, hyprsunset ni tizimga kirishda ishga tushiring. Almashuv ishlatadigan 4000K/6500K juftligi qatʼiy belgilangan, shuning uchun boshqa haroratni istasangiz ham _Setup > Config > Hyprsunset_ ga borasiz.

### Bezovta qilinmasin

`Super + Ctrl + Alt + ,` bildirishnomalarni jim qiladi va u yoqilgan paytda yuqori panelda ustiga chiziq tortilgan qoʻngʻiroq indikatori turadi. Hech narsa yoʻqolmaydi: jim qilingan bildirishnomalar ushlab turiladi va `Super + Shift + Alt + ,` oxirgi bir nechtasini ekranga qaytaradi. Nimalar baribir oʻtib ketishi uchun [bildirishnomalarni jim qilish](12-notices.md#silencing-notifications) ga qarang.

### Boʻsh qolish

Mashinadan foydalanishni toʻxtatganingizda, ekran saqlagichi ikki yarim daqiqadan keyin ishga tushadi va ekran besh daqiqadan keyin qulflanadi. Vaqtlar `~/.config/omarchy/shell.json` dagi yuqori darajali `idle` blokidir:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ikkala raqam ham siz boʻsh qolgan paytingizdan boshlab sanaladigan soniyalar, bir-biridan emas. Shunday qilib, standart sozlamalarda qulf ekrani besh daqiqada ishga tushadi, ekran saqlagichi ishlaganmi yoki yoʻqmi, bundan qatʼi nazar. Faylni saqlang va qobiq yangi vaqtlarni darhol qabul qiladi.

Agar qulflash muddati tugashidan oldin ekran saqlagichini yopib yuborsangiz, bu faollik deb hisoblanadi va kutilayotgan qulflash bekor qilinadi. Mashinangizga bir qarab qoʻyganingiz uchun qulflanib qolmaysiz.

Boʻsh qolganda qulflashni butunlay toʻxtatish uchun `Super + Ctrl + I` (yoki `omarchy toggle idle`) uygʻoq qolishni yoqadi va yuqori panelda qahva chashkasi indikatori paydo boʻladi. Uzoq taqdimotdan oldin yoki kuzatib turmoqchi boʻlgan yigʻishdan oldin bosiladigan tugma shu. Normal holatga qaytish uchun uni yana bosing. Agar skriptdan kerak boʻlsa, `omarchy toggle idle status` joriy holatni JSON koʻrinishida chiqaradi.

Bu qulflash va ekran saqlagichi haqida, quvvat haqida emas. Toʻxtatib turish va uyqu rejimining oʻz sozlamalari [tizim uyqusi](37-system-sleep.md) da bor.

### Ekran saqlagichi

Omarchy ekran saqlagichi tasodifiy matn effektlari orqali ishlaydigan ASCII sanʼatidir, har bir monitor uchun bitta nusxa. Har qanday tugma, bosish, aylantirish yoki sichqoncha harakati uni yopadi.

Uni talab boʻyicha _System > Screensaver_ dan ishga tushirishingiz mumkin (`Super + Esc` Tizim menyusini ochadi), bu uni boʻsh qolgandagi ekran saqlagichini oʻchirib qoʻygan boʻlsangiz ham majburan chiqaradi. Standart holatda uning oʻz tezkor tugmasi yoʻq.

Agar ishlashdan toʻgʻridan-toʻgʻri qulflangan holatga oʻtishni maʼqul koʻrsangiz, boʻsh qolgandagi ekran saqlagichini oʻchiradigan narsa `omarchy toggle screensaver` dir.

U chizadigan logotipni oʻzgartirish oʻzingizga havola, _Appearance > Branding > Screensaver_ ostida. png yoki svg yuklang va Omarchy uni ASCII ga aylantiradi. [brending](42-branding.md) ga qarang.

Unisi Terminal Effects deb ataladi va u standart hisoblanadi, lekin yagonasi emas. Mavzuingiz ranglarida yorugʻlik tomon suzayotgan shaffof meduzalar uchun _Appearance > Screensaver_ ostida _Medusa_ ni tanlang. Birini tanlash uni darhol koʻrsatadi.

Roʻyxat ostidagi _Install_ git omboridan bittasini qoʻshadi (`omarchy screensaver install <url>`), oʻzingiznikilardan bir nechtasi boʻlgach _Update_ va _Remove_ paydo boʻladi. Yoki agentingizga noldan bittasini yasatting: uchadigan tosterlar, yulduzlar maydoni yoki mehr bilan eslaydigan har qanday narsangizni soʻrang va omarchy-make-screensaver koʻnikmasi ishni u yerdan davom ettiradi. Boshqa birov yasagan ekran saqlagichi sizning mashinangizda ishlaydigan koddir, [plagin](46-shell-plugins.md) kabi, shuning uchun ishonadigan odamlaringizdangina oʻrnating. Chizish uchun GPU si yoʻq mashinada, aksariyat virtual mashinalar kabi, Omarchy nimani tanlaganingizdan qatʼi nazar Terminal Effects ni koʻrsatadi.

### Qulf ekrani

`Super + Ctrl + L` mashinani qulflaydi. Bu Omarchy qobigʻidan qulf ekranini ishga tushiradi, displeyni qoraytiradi, klaviatura tartibini birinchisiga qaytaradi, shunda parolingizni notoʻgʻri alifboda yozib qoʻymaysiz va, agar ishlatayotgan boʻlsangiz, chiqishda 1Password ni qulflaydi.

Qulf ekrani parolni qabul qiladi va barmoq izini oʻrnatganingizdan keyin uni ham qabul qiladi. Bu va autentifikatsiyaning boshqa usullari [qurilma orqali autentifikatsiya](38-hardware-authentication.md) da yoritilgan.

`omarchy lock screen layout` uning qanday koʻrinishini tanlaydi: faqat parol maydoni uchun `field`, uning ustida katta soat uchun `clock`, burchakda kichik soat uchun `corner` yoki diskingizni qulfdan chiqaradigan xuddi shu ekran uchun `splash`. `omarchy lock screen blur off` fon rasmini tiniq qoldiradi va `omarchy-shell lock preview` qulflamasdan natijani koʻrsatadi. Baʼzi mavzular oʻz qulf ekranini olib keladi va keyingi mavzuga oʻtganingizda sizniki qaytadi. Agar uning ustidan boshqa koʻrinish tanlasangiz, `omarchy lock screen layout theme` mavzunikiga qaytaradi.
