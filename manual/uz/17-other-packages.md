# Dasturiy ta’minotni o‘rnatish va o‘chirish

Omarchy Arch asosida qurilgan bo‘lib, unda o‘rnatishga tayyor ulkan miqdordagi dasturiy ta’minot to‘plangan. Manbalar ikkita: rasmiy Arch repozitoriyalari va hamjamiyat deyarli barcha qolgan narsalarni paketlaydigan Arch User Repository (AUR).

Hammasi Omarchy menyusi (`Super + Space`) orqali amalga oshiriladi:

| Nima qilmoqchisiz | Menyu | Terminal |
| --- | --- | --- |
| Rasmiy paketni o‘rnatish | _O‘rnatish > Paket_ | `omarchy pkg add [package]` |
| AUR dan o‘rnatish | _O‘rnatish > AUR_ | |
| Paketni o‘chirish | _O‘chirish > Paket_ | `omarchy pkg drop [package]` |

Har bir menyu bandi paketlar ro‘yxatini ochadi va siz yozganingiz sari uni fuzzy filtr bilan saralaydi. Ilovalar panjarasida ko‘rinadigan ilovani o‘chirish uchun tezroq usul bor: [ilovani o‘chirish](#uninstalling-an-app) bo‘limiga qarang. Paketni o‘chirish u o‘rnatgan tizim miqyosidagi konfiguratsiya fayllarini va boshqa hech bir paketga kerak bo‘lmagan, avtomatik o‘rnatilgan bog‘liqliklarni ham o‘chiradi. Uy katalogingizdagi, unga tegishli o‘z sozlamalaringiz saqlanib qoladi.

Shuni esda tutingki, AUR Arch jamoasi tomonidan tekshirilmaydi. Bu RubyGems yoki npm ga o‘xshaydi. Har kim yuklashi mumkin.

_O‘rnatish_ menyusida Omarchy ga moslab sozlangan, keng tarqalgan tanlovlar uchun bir marta bosish bilan o‘rnatgichlar ham bor: [brauzerlar](18-browsers.md), [ishlab chiqish vositalari](31-development-tools.md), [AI](32-ai.md), [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md), [veb-ilovalar](19-web-apps.md) va [o‘yinlar](23-gaming.md) bo‘limlariga qarang. Omarchy bilan birga kelgan dasturiy ta’minotni tozalab tashlash uchun [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software) ga qarang.

## Flatpak

Omarchy Flatpak ni tayyor holatda sozlamaydi, chunki deyarli hamma narsa allaqachon Arch yoki AUR paketi bo‘lib, ular tizimning qolgan qismi bilan bir xil yangilanish orqali dolzarb holatda saqlanadi. Lekin ba’zi ilovalar faqat Flatpak ko‘rinishida keladi, uni qo‘shish esa bitta buyruqni oladi:

```
omarchy install flatpak
```

Shundan so‘ng, `flatpak install` hamma joydagi kabi ishlaydi va ilovalar Omarchy menyusida va ilovalar panjarasida qolgan hamma narsa yonida paydo bo‘ladi. Ularga Omarchy ning o‘z yangilanishlari tegmaydi, shuning uchun vaqti-vaqti bilan `flatpak update` ni o‘zingiz ishga tushirib turing. _O‘rnatish > O‘yinlar_ ostidagi NVIDIA GeForce NOW Flatpak ko‘rinishida keladi va buni siz uchun sozlab beradi.

## AppImages

AppImage — bu butun ilova bo‘lgan bitta fayl. O‘rnatiladigan narsa yo‘q: uni bajariladigan qiling va ishga tushiring.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Agar u FUSE haqida shikoyat qilsa, uni `--appimage-extract-and-run` qo‘shib ishga tushiring yoki yetishmayotgan qismini `omarchy pkg add fuse2` bilan o‘rnating.

U Omarchy menyusida yoki ilovalar panjarasida bo‘lmaydi va u o‘zini o‘zi yangilaydi yoki umuman yangilamaydi. Agar xuddi shu ilova AUR da bo‘lsa, odatda shu yo‘l yaxshiroq.

## Ilovani o‘chirish

Ilovani o‘chirishning eng tezkor usuli ilovalar panjarasidan (`Super + Alt + Space`): ilovani o‘ng tugma bilan bosing yoki uni tanlab `Delete` ni bosing. Bu u paketdan kelganmi, Flatpak danmi yoki [veb-ilovalaringiz](19-web-apps.md) dan biri bo‘ladimi, ishlaydi.

_O‘rnatish_ menyusi orqali o‘rnatadigan narsalaringizning aksariyatida _O‘chirish_ ostida mos band bor, qolgan hamma narsani esa _O‘chirish > Paket_ bajaradi.
