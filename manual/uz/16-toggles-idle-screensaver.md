# Almashtirgichlar, boʻsh turish va ekran saqlagichi

Kundalik ravishda oʻzgartiradigan narsalaringizning koʻpi aslida sozlama emas. Bu bir soatga yoqib, keyin yana oʻchirib qoʻyadigan rejim: kech ishlayotganingizda tungi yorugʻlik, taqdimot qilayotganingizda bezovta qilmang rejimi, nimanidir tomosha qilayotganingizda uygʻoq qolish. Omarchy ularni almashtirgichlar deb ataydi va ularning hammasi bir xil ishlaydi: tezkor tugma, menyu bandi va buyruq — barchasi bitta almashtirgichga taʼsir qiladi.

Ushbu bobda siz uzoqlashganingizda nima sodir boʻlishi ham yoritiladi: ekran saqlagichi, boʻsh turganda qulflash va qulf ekrani.

### Almashtirgichlar menyusi

`Super + Ctrl + O` toʻgʻridan-toʻgʻri _Trigger > Toggle_ ni ochadi yoki u yerga Omarchy menyusidan (`Super + Space`) borishingiz mumkin. Ish stoli qanday koʻrinishini boshqaradigan almashtirgichlar uning yonida, _Appearance_ ostida joylashgan.

Terminaldan xuddi shu almashtirgichlar `omarchy toggle <thing>` koʻrinishida boʻladi. Butun guruhni koʻrish uchun `omarchy toggle` ni oʻzini ishga tushiring.

| Almashtirgich | Tezkor tugma | Buyruq |
| ------ | ------ | ------- |
| Tungi yorugʻlik | — | `omarchy toggle nightlight` |
| Bildirishnomalarni oʻchirish | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Uygʻoq qolish (boʻsh turganda qulflanmaydi) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Buzilishlarni yozib olish | — | `omarchy toggle crash-capture` |
| Ekran saqlagichi | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) mavzusini sinxronlash | — | `omarchy toggle theme sync` |
| Yuqori panel | `Super + Shift + Space` | `omarchy toggle bar` |
| Toʻliq ekranli ish stoli (panel yoʻq, boʻshliqlar yoʻq) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animatsiyalar, xiralashtirish va soyalar | — | `omarchy toggle animations` |
| Sensor panel | `Touchpad Toggle` tugmasi | `omarchy device touchpad` |
| Sensor ekran | — | `omarchy device touchscreen` |
| Toʻxtatib turish | — | `omarchy toggle suspend` |
| Gibrid GPU | — | `omarchy device gpu hybrid` |

Sensor panel, sensor ekran va gibrid GPU almashtirgichlari Toggle ostida emas, _Trigger > Hardware_ (`Super + Ctrl + H`) ostida joylashgan, chunki ular faqat sizda haqiqatan ham oʻsha qurilma boʻlgandagina koʻrinadi. Oʻchirib qoʻygan sensor panel yoki sensor ekran qayta ishga tushirgandan keyin ham oʻchiq qoladi.

_Appearance_ yuqori panelni (_Menu Bar_ ostida) va animatsiyalarni, shuningdek `omarchy toggle` buyruqlari boʻlmasa ham xuddi shunday ishlaydigan bir nechta narsani saqlaydi: yuqori paneldagi batareya foizi, standart ish maydoni tartibi hamda _Windows_ ostida oyna boʻshliqlari (`Super + Shift + Backspace`) va 1 oynali kvadrat nisbat (`Super + Ctrl + Backspace`).

Ish stolida chizish uchun GPU boʻlmasa va buning oʻrniga CPU da chizishga toʻgʻri kelsa, masalan GPU si hali qoʻllab-quvvatlanmaydigan Mac larda, aksariyat virtual mashinalarda yoki grafik drayver yuklana olmaganda, Omarchy oʻsha sessiya uchun animatsiyalar, xiralashtirish va soyalarni oʻchirib qoʻyadi va bu haqda sizga bir marta bildirishnoma orqali xabar beradi. _Appearance > Animations On_ ularni qaytaradi va Omarchy buni keyingi sessiyalar uchun ham eslab qoladi.

Almashtirgichni skriptdan tekshirish uchun chiqish kodi orqali javob beradigan `omarchy toggle enabled` dan foydalaning:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Aksariyat almashtirgichlar `~/.local/state/omarchy/toggles/` ostidagi bayroq faylidir. Bayroqlar oʻchiq holat nomi bilan ataladi (`screensaver-off`, `suspend-off`, `bar-off`), shuning uchun ularning mavjudligi funksiya oʻchirilganligini bildiradi.

### Yuqori paneldagi koʻrsatkichlar

Rejim yoqilganda, yuqori panelning oʻrtasida soat yonida kichik belgi paydo boʻladi. Rejimni yana oʻchirish uchun uni bosing. Har biri nimani anglatishi va ularni qanday qilib har doim koʻrinadigan qilish haqida [koʻrsatkichlar](09-the-top-bar.md#indicators) ga qarang.

### Tungi yorugʻlik

Tungi yorugʻlik ekranni 4000K gacha isitadi va uni yana almashtirsangiz, 6500K ga qaytaradi. Uni almashtirgichlar menyusidan (`Super + Ctrl + O`) yoki `omarchy toggle nightlight` bilan yoqing va oʻchiring. Uni hyprsunset deb nomlangan dastur boshqaradi, almashtirgich esa u hali ishlamayotgan boʻlsa, uni siz uchun ishga tushiradi.

Standart boʻyicha siz iliqlik soʻramaguningizcha ekran oʻzgarishsiz qoladi. Agar uning soat boʻyicha almashishini istasangiz, _Setup > Config > Hyprsunset_ ni oching va profilni vaqt profili bilan almashtiring:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Keyin `~/.config/hypr/autostart.lua` ga `o.launch_on_start("hyprsunset")` ni qoʻshib, hyprsunset ni tizimga kirishda ishga tushiring. Almashtirgich ishlatadigan 4000K/6500K juftligi qatʼiy belgilangan, shuning uchun boshqa haroratni istasangiz ham _Setup > Config > Hyprsunset_ ga borasiz.

### Bezovta qilmang

`Super + Ctrl + Alt + ,` bildirishnomalarni oʻchiradi va u yoqilgan paytda yuqori panelda ustiga chiziq tortilgan qoʻngʻiroq koʻrsatkichi turadi. Hech narsa yoʻqolmaydi: oʻchirilgan bildirishnomalar ushlab turiladi va `Super + Shift + Alt + ,` oxirgi bir nechtasini ekranga qaytaradi. Nimalar baribir oʻtishi haqida [bildirishnomalarni oʻchirish](12-notices.md#silencing-notifications) ga qarang.

### Boʻsh turish

Mashinadan foydalanishni toʻxtatganingizda, ekran saqlagichi ikki yarim daqiqadan keyin boshlanadi va ekran besh daqiqadan keyin qulflanadi. Vaqtlar `~/.config/omarchy/shell.json` dagi yuqori darajali `idle` blokidir:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ikkala raqam ham siz boʻsh qolgan paytdan boshlab sanaladigan soniyalar, bir-biridan emas. Shunday qilib, standart sozlamalarda ekran saqlagichi ishlagan-ishlamaganidan qatʼi nazar, qulf ekrani besh daqiqada egallaydi. Faylni saqlang va shell yangi vaqtlarni darhol qabul qiladi.

Agar ekran saqlagichini qulflash muddati kelmasdan oldin yopsangiz, bu faollik hisoblanadi va kutilayotgan qulf bekor qilinadi. Mashinangizga bir qarab qoʻyganingiz uchun qulflanib qolmaysiz.

Boʻsh turganda qulflashni butunlay toʻxtatish uchun `Super + Ctrl + I` (yoki `omarchy toggle idle`) uygʻoq qolishni yoqadi va yuqori panelda qahva chashkasi koʻrsatkichi paydo boʻladi. Uzoq taqdimotdan yoki tomosha qilmoqchi boʻlgan yigʻilishdan oldin bosiladigan tugma shu. Oddiy holatga qaytish uchun uni yana bosing. Agar skriptdan kerak boʻlsa, `omarchy toggle idle status` joriy holatni JSON sifatida chop etadi.

Bu qulflash va ekran saqlagichi haqida, quvvat haqida emas. Toʻxtatib turish va uyqu rejimi [tizim uyqusi](37-system-sleep.md) da oʻz sozlamasiga ega.

### Ekran saqlagichi

Omarchy ekran saqlagichi — har bir monitor uchun bittadan nusxada tasodifiy matn effektlari orqali ishlaydigan ASCII sanʼati. Har qanday tugma, bosish, aylantirish yoki sichqoncha harakati uni yopadi.

Uni _System > Screensaver_ dan talab boʻyicha boshlashingiz mumkin (`Super + Esc` System menyusini ochadi), bu boʻsh turish ekran saqlagichini oʻchirib qoʻygan boʻlsangiz ham uni majburan chiqaradi. Standart boʻyicha uning oʻz tezkor tugmasi yoʻq.

Ishlayotgan holatdan toʻgʻridan-toʻgʻri qulflangan holatga oʻtishni afzal koʻrsangiz, boʻsh turishdagisini oʻchiradigan narsa `omarchy toggle screensaver` dir.

U chizadigan logotipni _Appearance > Branding > Screensaver_ ostida oʻzgartirish sizning qoʻlingizda. png yoki svg yuklang va Omarchy uni ASCII ga aylantiradi. [branding](42-branding.md) ga qarang.

U Terminal Effects deb ataladi va u standart hisoblanadi, lekin u yagona emas. Mavzungiz ranglarida yorugʻlik tomon suzayotgan shaffof meduzalar uchun _Appearance > Screensaver_ ostida _Medusa_ ni tanlang. Birini tanlash uni darhol koʻrsatadi.

Roʻyxat ostidagi _Install_ git repozitoriysidan bittasini qoʻshadi (`omarchy screensaver install <url>`) va oʻzingiznikilardan bir nechtasi boʻlgach, _Update_ va _Remove_ paydo boʻladi. Yoki agentingizga noldan bittasini yasating: uchadigan tosterlar, yulduzlar maydoni yoki mehr bilan eslaydigan boshqa narsangizni soʻrang va omarchy-make-screensaver skill i uni shu yerdan davom ettiradi. Boshqa birov yasagan ekran saqlagichi, [plugin](46-shell-plugins.md) kabi, mashinangizda ishlaydigan koddir, shuning uchun ishonadigan odamlaringizdan oʻrnating. Chizish uchun GPU si boʻlmagan mashinada, aksariyat virtual mashinalar kabi, Omarchy nimani tanlaganingizdan qatʼi nazar Terminal Effects ni koʻrsatadi.

### Qulf ekrani

`Super + Ctrl + L` mashinani qulflaydi. Bu Omarchy shell idan qulf ekranini ishga tushiradi, displeyni qoraytiradi, parolingizni notoʻgʻri alifboda yozmasligingiz uchun klaviatura tartibini birinchisiga qaytaradi va agar u ishlayotgan boʻlsa, chiqishda 1Password ni qulflaydi.

Qulf ekrani parolni qabul qiladi va siz barmoq izini sozlaganingizdan keyin uni ham qabul qiladi. Bu va autentifikatsiyaning boshqa usullari [apparat autentifikatsiyasi](38-hardware-authentication.md) da yoritilgan.
