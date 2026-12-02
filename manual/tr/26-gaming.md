# Oyun

Omarchy sadece _üReTKeNLiK_ için değil, aynı zamanda eğlenmek için de var ve oyun oynamaktan daha eğlenceli ne olabilir? Omarchy, eksiksiz bir oyun seçenekleri paketiyle gelir — yerel ve retro oyunlar için Steam ve RetroArch, Steam dışı mağazalar için Epic Games Launcher, Battle.net, Lutris ve Heroic, PC'den yayın için Moonlight, bulut için Xbox Cloud Gaming + NVIDIA GeForce NOW ve bir de eskimeyen Minecraft.

Valve'ın [Proton uyumluluk katmanı](https://en.wikipedia.org/wiki/Proton_(software)) üzerindeki inanılmaz çalışması sayesinde artık Linux'ta on binlerce modern oyun oynanabiliyor. Ha, bu arada [Steam Deck](https://store.steampowered.com/steamdeck/)'in aslında Arch çalıştırdığını biliyor muydunuz!

Tüm oyun kurulumları Omarchy menüsünde (`Super + Space`) _Kur > Oyun_ altında bulunur. Birini geri almak isterseniz _Kaldır > Oyun_ yolunu kullanın. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ve Heroic yalnızca x86 makinelerde sunulur.

## Steam

[Steam](https://store.steampowered.com/)'i Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Steam_ yolunu seçerek kurun.

Kurduktan sonra Steam'i `Super + Space` ile başlatabileceksiniz.

Steam'in başlamasının 10-20 saniye sürebileceğini ve yüklenirken hiçbir görsel geri bildirim vermeyeceğini unutmayın.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/)'ı Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Epic Games_ yolunu seçerek kurun. Bu, Epic'in hâlâ önizleme aşamasındaki kendi yerel Linux başlatıcısıdır ve bir Windows oyunu ilk kez ihtiyaç duyduğunda Proton'u kendiliğinden kurar. Fortnite gibi hile korumasına dayanan oyunlar Linux'ta henüz çalışmıyor.

## RetroArch

[RetroArch](https://www.retroarch.com/)'ı Omarchy menüsünden (`Super + Space`) _Kur > Oyun > RetroArch_ yolunu seçerek kurun. Tam libretro çekirdek setiyle gelir, böylece tüm klasik sistemler kapsanır.

RetroArch, o mükemmel retro görünüm için güzel CRT Royale gölgelendiricisiyle tamamen önceden yapılandırılmış olarak gelir.

Başlamak için:

1. BIOS dosyalarınızı `~/Games/bios` içine ve ROM'larınızı `~/Games/roms` içine bırakın.
2. `Super + Space` ile RetroArch'ı başlatın ve `retro` yazın.
3. `~/Games/roms` dizinini tarayın ve oynamaya hazırsınız.

Ayrıca _Kur > Oyun > RetroArch Game Launcher_ ile favori bir oyuna uygulama başlatıcısında kendi girişini verebilirsiniz; bu, bir çekirdek ve bir ROM seçmenize ve `Super + Space` üzerinden doğrudan oyuna atlamanıza olanak tanır.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming web uygulamasını Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Xbox Cloud Gaming_ yolunu seçerek kurun. Bu, hizmet için "sadece" bir web uygulaması ama hızlı açılıyor ve 1080p'de harika çalışıyor.

Zaten Xbox Game Pass'iniz varsa bu, Fortnite ve Linux'ta yerel olarak çalıştıramadığınız diğer oyunları oynamanın sağlam bir yoludur.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Bulut oyun hizmeti [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)'ı Omarchy menüsünden (`Super + Space`) _Kur > Oyun > NVIDIA GeForce NOW_ yolunu seçerek kurun. Linux'ta yerel olarak bulunmayan oyunları oynamanın bir başka harika yolu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraft'ı Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Minecraft_ yolunu seçerek kurun.

Steam gibi, giriş yaptıktan veya başlattıktan sonra bir sonraki ekranın gelmesinin biraz sürebileceğini ve beklerken hiçbir geri bildirim almayacağınızı unutmayın.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Kontrol Cihazları

Bluetooth Xbox kontrol cihazları desteğini Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Xbox Controllers_ yolunu seçerek kurun. Kontrol cihazlarını Bluetooth (`Super + Ctrl + B`) üzerinden eşleştirin; tüm oyunlarınızda çalışacaklar. Kontrol cihazınızı USB-C kablosuyla bağlıyorsanız buna ihtiyacınız yok.

## Moonlight (PC'den oyun yayını)

[Moonlight istemcisini](https://github.com/moonlight-stream/moonlight-qt) Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Moonlight_ yolunu seçerek kurun ve [Sunshine](https://app.lizardbyte.dev/Sunshine/) çalıştıran bir Windows PC'den oyun yayını yapabilirsiniz.

Hem Omarchy makineniz hem de uzaktaki oyun PC'si kablolu bağlıysa deneyim, yerel olarak oynamaktan ayırt edilemez. Çözünürlüğü yerel çözünürlüğe kadar artırın, yenileme hızını 120Hz'e ayarlayın ve bit hızını en yükseğe çıkarın — Fortnite gibi rekabetçi nişancı oyunlarını Linux'ta oynamanın en iyi yolu budur.

Ayrıca `omarchy install service sunshine` komutunu çalıştırarak bir Omarchy makinesini ana makineye dönüştürebilirsiniz; bu, Sunshine'ı kurar ve LAN ve Tailscale için Moonlight yayın bağlantı noktalarını açar.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us)'i Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Battle.net_ yolunu seçerek kurun. Bu, Diablo, Starcraft ve World of Warcraft gibi oyunları GE-Proton altında çalışan bağımsız bir kurulum olarak sunar — Steam, Lutris veya Heroic gerekmez.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows oyunları)

[Lutris](https://lutris.net/)'i Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Lutris_ yolunu seçerek kurun. Lutris, yukarıda kendi kurulumu olmayan EA ve Ubisoft Connect gibi mağazalardaki Windows oyunlarını oynamanın yoludur.

Kurulum biraz hantal ve zaman zaman hiçbir şey olmuyormuş gibi görünüyor — sabırlı olun, arka planda çalışıyor.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/)'ı Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Heroic Launcher_ yolunu seçerek kurun. Heroic, GOG ve Amazon Prime Gaming oyunları için açık kaynaklı bir başlatıcıdır ve Epic Games kütüphanenizi de çalıştırabilir.

Lutris gibi, oyunları kurarken yavaş ve hantal hissettirebilir. Ona zaman tanıyın.
