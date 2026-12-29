# Dasturiy ta'minotni o'rnatish va olib tashlash

Omarchy Arch asosida qurilgan bo'lib, unda o'rnatishga tayyor paketlangan dasturiy ta'minotning ulkan boyligi bor. Ikkita manba bor: rasmiy Arch repozitoriyalari va Arch User Repository (AUR) — bu yerda hamjamiyat deyarli barcha qolgan narsalarni paketlaydi.

Hamma narsa Omarchy menyusi (`Super + Space`) orqali amalga oshiriladi:

| Nimani xohlaysiz | Menyu | Terminal |
| --- | --- | --- |
| Rasmiy paketni o'rnatish | _Install > Package_ | `omarchy pkg add [package]` |
| AUR dan o'rnatish | _Install > AUR_ | |
| Paketni olib tashlash | _Remove > Package_ | `omarchy pkg drop [package]` |

Har bir menyu bandi paketlar ro'yxatini ochadi va siz yozgan sayin uni taxminiy moslik bo'yicha filtrlaydi. Ilovalar panjarasida ko'rishingiz mumkin bo'lgan ilovani olib tashlash uchun tezroq yo'l bor: [ilovani o'chirish](#uninstalling-an-app) bo'limiga qarang. Paketni olib tashlash u o'rnatgan tizim bo'ylab konfiguratsiya fayllarini va boshqa hech bir paketga kerak bo'lmagan, avtomatik o'rnatilgan bog'liqliklarni ham olib tashlaydi. Uy katalogingizdagi, unga tegishli o'z sozlamalaringiz qoladi.

Shunchaki esda tuting: AUR Arch jamoasi tomonidan tekshirilmaydi. U RubyGems yoki npm kabidir. Har kim yuklashi mumkin.

_Install_ menyusida Omarchy ga mos qilib sozlangan, keng tarqalgan tanlovlar uchun bir marta bosish bilan o'rnatuvchilar ham bor: [brauzerlar](18-browsers.md), [dasturlash vositalari](31-development-tools.md), [AI](32-ai.md), [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md), [veb-ilovalar](19-web-apps.md) va [o'yinlar](23-gaming.md) bo'limlariga qarang. Omarchy bilan kelgan dasturiy ta'minotni tozalab tashlash uchun [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software) ga qarang.

## Flatpak

Omarchy Flatpak ni qutidan chiqqan holatda sozlamaydi, chunki deyarli hamma narsa allaqachon Arch yoki AUR paketi bo'lib, ular tizimning qolgan qismi bilan bir xil yangilanish orqali yangilab turiladi. Lekin ba'zi ilovalar faqat Flatpak ko'rinishida chiqadi va uni qo'shish bitta buyruqni oladi:

```
omarchy install flatpak
```

Shundan so'ng `flatpak install` boshqa hamma joydagi kabi ishlaydi va ilovalar Omarchy menyusida hamda ilovalar panjarasida qolgan hamma narsa qatorida paydo bo'ladi. Ularga Omarchy ning o'z yangilanishlari tegmaydi, shuning uchun vaqti-vaqti bilan `flatpak update` ni o'zingiz ishga tushirib turing. _Install > Gaming_ ostidagi NVIDIA GeForce NOW Flatpak ko'rinishida keladi va buni siz uchun sozlab beradi.

## AppImages

AppImage — bu butun ilovaning o'zi bo'lgan bitta fayl. O'rnatadigan hech narsa yo'q: uni bajariladigan qiling va ishga tushiring.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Agar u FUSE haqida shikoyat qilsa, uni `--appimage-extract-and-run` qo'shib ishga tushiring yoki yetishmayotgan qismini `omarchy pkg add fuse2` bilan o'rnating.

U Omarchy menyusida yoki ilovalar panjarasida bo'lmaydi va u yo o'zini o'zi yangilaydi, yo umuman yangilamaydi. Agar o'sha ilova AUR da bo'lsa, odatda o'sha yo'l yaxshiroqdir.

## Ilovani o'chirish

Ilovani olib tashlashning eng tezkor yo'li — ilovalar panjarasidan (`Super + Alt + Space`): ilovani sichqonchaning o'ng tugmasi bilan bosing yoki uni tanlab `Delete` ni bosing. Bu u paketdan kelganmi, Flatpak bo'ladimi yoki [veb-ilovalaringizdan](19-web-apps.md) biri bo'ladimi, ishlayveradi.

_Install_ menyusi orqali o'rnatgan narsalaringizning aksariyati _Remove_ ostida mos yozuvga ega va qolgan hamma narsani _Remove > Package_ hal qiladi. Ilovani o'chirish parolingizni so'raydi va u yo'qolganda sizga ma'lum qiladi.
