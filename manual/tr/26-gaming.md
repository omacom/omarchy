# Oyun

Omarchy sadece _pRoDUcTiVItY_ için değil, aynı zamanda eğlenmek için de var ve oyun oynamaktan daha eğlenceli ne olabilir? Omarchy, eksiksiz bir oyun seçenekleri paketiyle geliyor — yerel ve retro oyun için Steam ve RetroArch, Steam dışı mağazalar için Epic Games Launcher, Battle.net, Lutris ve Heroic, PC akışı için Moonlight, bulut için Xbox Cloud Gaming + NVIDIA GeForce NOW, artı hiç eskimeyen Minecraft.

Valve'ın [proton uyumluluk katmanı](https://en.wikipedia.org/wiki/Proton_(software)) üzerindeki inanılmaz çalışması sayesinde, artık Linux'ta oynanabilir on binlerce modern oyun var. Ha, bir de [Steam Deck](https://store.steampowered.com/steamdeck/)'in aslında Arch çalıştırdığını biliyor muydunuz!

Tüm oyun yükleyicileri Omarchy menüsünde (`Super + Space`) _Install > Gaming_ altında bulunuyor. Birini geri almak isterseniz _Remove > Gaming_ yolunu kullanın. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ve Heroic yalnızca x86 makinelerde sunuluyor.

## Steam

[Steam](https://store.steampowered.com/)'i Omarchy menüsünden (`Super + Space`) _Install > Gaming > Steam_ yolunu seçerek kurun.

Kurduktan sonra Steam'i `Super + Space` ile başlatabileceksiniz.

Steam'in başlamasının 10-20 saniye sürebileceğini ve yüklenirken hiçbir görsel geri bildirim vermeyeceğini unutmayın.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/)'ı Omarchy menüsünden (`Super + Space`) _Install > Gaming > Epic Games_ yolunu seçerek kurun. Bu, Epic'in hâlâ önizleme aşamasında olan kendi yerel Linux başlatıcısı ve bir Windows oyunu ilk kez ihtiyaç duyduğunda Proton'u kendi kendine kuruyor. Fortnite gibi anti-cheat'e bel bağlayan oyunlar henüz Linux'ta çalışmıyor.

## RetroArch

[RetroArch](https://www.retroarch.com/)'ı Omarchy menüsünden (`Super + Space`) _Install > Gaming > RetroArch_ yolunu seçerek kurun. Tam libretro çekirdek setiyle geliyor, yani tüm klasik sistemler kapsanıyor.

RetroArch, o mükemmel retro görünüm için güzel CRT Royale shader'ı ile tamamen önceden yapılandırılmış olarak geliyor.

Başlamak için:

1. BIOS dosyalarınızı `~/Games/bios` içine ve ROM'larınızı `~/Games/roms` içine bırakın.
2. RetroArch'ı `Super + Space` ile başlatın ve `retro` yazın.
3. `~/Games/roms` dizinini tarayın ve oynamaya hazırsınız.

Favori bir oyuna uygulama başlatıcıda kendi girişini de verebilirsiniz: _Install > Gaming > RetroArch Game Launcher_, bu bir çekirdek ve bir ROM seçmenize ve `Super + Space` üzerinden doğrudan oyuna atlamanıza olanak tanır.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming web uygulamasını Omarchy menüsünden (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_ yolunu seçerek kurun. Bu hizmet için "sadece" bir web uygulaması, ama hızlı başlıyor ve 1080p'de harika çalışıyor.

Zaten Xbox Game Pass'iniz varsa, bu Fortnite ve Linux'ta yerel olarak çalıştıramadığınız diğer oyunları oynamanın sağlam bir yolu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

[NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) bulut oyun hizmetini Omarchy menüsünden (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_ yolunu seçerek kurun. Linux'ta yerel olarak bulunmayan oyunları oynamanın bir başka harika yolu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraft'ı Omarchy menüsünden (`Super + Space`) _Install > Gaming > Minecraft_ yolunu seçerek kurun.

Steam gibi, giriş yaptıktan veya başlattıktan sonra bir sonraki ekranın görünmesinin biraz zaman alabileceğini ve beklerken hiçbir geri bildirim almayacağınızı unutmayın.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Kontrol Cihazları

Bluetooth Xbox kontrol cihazları için desteği Omarchy menüsünden (`Super + Space`) _Install > Gaming > Xbox Controllers_ yolunu seçerek kurun. Kontrol cihazlarını Bluetooth (`Super + Ctrl + B`) üzerinden eşleştirin ve tüm oyunlarınızda çalışacaklar. Kontrol cihazınızı sadece bir USB-C kablosuyla kablolu bağlıyorsanız buna ihtiyacınız yok.

## Moonlight (Bir PC'den oyun akışı)

[Moonlight istemcisini](https://github.com/moonlight-stream/moonlight-qt) Omarchy menüsünden (`Super + Space`) _Install > Gaming > Moonlight_ yolunu seçerek kurun ve [Sunshine](https://app.lizardbyte.dev/Sunshine/) çalıştıran bir Windows PC'den oyun akışı yapabilirsiniz.

Hem Omarchy makineniz hem de uzak oyun PC'si kablolu bağlıysa, deneyim yerel olarak oynamaktan ayırt edilemez. Çözünürlüğü yerle kadar artırın, yenileme hızını 120Hz olarak ayarlayın ve bit hızını maksimuma çıkarın — bu, Fortnite gibi rekabetçi shooter oyunlarını Linux'ta oynamanın en iyi yoludur.

Bir Omarchy makinesini `omarchy install service sunshine` komutunu çalıştırarak da ana makineye dönüştürebilirsiniz; bu, Sunshine'ı kurar ve LAN'ınız ve Tailscale için Moonlight akış portlarını açar.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us)'i Omarchy menüsünden (`Super + Space`) _Install > Gaming > Battle.net_ yolunu seçerek kurun. Bu size Diablo, Starcraft ve World of Warcraft gibi oyunları GE-Proton altında çalışan bağımsız bir kurulum olarak verir — Steam, Lutris veya Heroic gerekmez.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows oyunları)

[Lutris](https://lutris.net/)'i Omarchy menüsünden (`Super + Space`) _Install > Gaming > Lutris_ yolunu seçerek kurun. Lutris, yukarıda kendi yükleyicisi olmayan EA ve Ubisoft Connect gibi mağazalardan Windows oyunları oynamanın yoludur.

Kurulum biraz sallantılı ve zaman zaman hiçbir şey olmuyormuş gibi görünüyor — sadece sabırlı olun, arka planda çalışıyor.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/)'ı Omarchy menüsünden (`Super + Space`) _Install > Gaming > Heroic Launcher_ yolunu seçerek kurun. Heroic, GOG ve Amazon Prime Gaming oyunları için açık kaynaklı bir başlatıcıdır ve Epic Games kütüphanenizi de çalıştırabilir.

Lutris gibi, oyunları kurarken yavaş ve sallantılı hissettirebilir. Ona zaman tanıyın.
