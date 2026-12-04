# Oyun

Omarchy sadece _pRoDUcTiVItY_ için değil, eğlenmek için de var, oyun oynamaktan daha eğlenceli ne olabilir ki? Omarchy bir dizi oyun seçeneğiyle birlikte geliyor — yerel ve retro oyunlar için Steam ve RetroArch, Steam dışı mağazalar için Epic Games Launcher, Battle.net, Lutris ve Heroic, PC'den oyun yayını için Moonlight, bulut için Xbox Cloud Gaming + NVIDIA GeForce NOW, ayrıca hiç eskimeyen Minecraft.

Valve'ın [proton uyumluluk katmanı](https://en.wikipedia.org/wiki/Proton_(software)) üzerindeki inanılmaz çalışması sayesinde artık Linux'ta oynanabilen on binlerce modern oyun var. Ah, bir de [Steam Deck](https://store.steampowered.com/steamdeck/)'in aslında Arch çalıştırdığını biliyor muydunuz!

Tüm oyun kurulum araçları Omarchy menüsünde (`Super + Space`) _Kurulum > Oyun_ altında yer alıyor. Birini geri almak isterseniz _Kaldır > Oyun_ yolunu kullanın. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ve Heroic yalnızca x86 makinelerde sunuluyor.

Bir oyun odaktayken fare imleci aradan çekilir: birkaç saniye hareketsiz kalırsa gizlenir, fareyi hareket ettirdiğinizde geri gelir. Kontrol cihazıyla oynarken çok işe yarar.

## Steam

[Steam](https://store.steampowered.com/)'i Omarchy menüsünden (`Super + Space`) _Kurulum > Oyun > Steam_ yolunu seçerek kurun.

Kurduktan sonra Steam'i `Super + Space` ile başlatabileceksiniz.

Steam'in başlamasının 10-20 saniye sürebileceğini ve yüklenirken size hiçbir görsel geri bildirim vermeyeceğini unutmayın.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/)'ı Omarchy menüsünden (`Super + Space`) _Kurulum > Oyun > Epic Games_ yolunu seçerek kurun. Bu, Epic'in hâlâ önizleme aşamasında olan kendi yerel Linux başlatıcısıdır ve bir Windows oyunu ilk kez ihtiyaç duyduğunda Proton'u kendiliğinden kurar. Fortnite gibi hile önleme sistemine dayanan oyunlar Linux'ta henüz çalışmıyor.

## RetroArch

[RetroArch](https://www.retroarch.com/)'ı Omarchy menüsünden (`Super + Space`) _Kurulum > Oyun > RetroArch_ yolunu seçerek kurun. libretro çekirdeklerinin tamamıyla birlikte geliyor, böylece tüm klasik sistemler kapsanıyor.

RetroArch, o kusursuz retro görünüm için güzel CRT Royale gölgelendiricisiyle tamamen önceden yapılandırılmış olarak geliyor. Menüsü, mevcut temanızın renkleriyle çizilmiş, neon bir ızgara üzerinde piksel sanatı tarzında bir gün batımıdır ve ROM'larınızı taradıktan sonra her oyunun yanında kapak görseli yer alır. Temayı değiştirin, RetroArch'ı bir sonraki başlatışınızda menü de onu takip eder.

Başlamak için:

1. BIOS dosyalarınızı `~/Games/bios` içine, ROM'larınızı `~/Games/roms` içine bırakın.
2. RetroArch'ı `Super + Space` ile başlatın ve `retro` yazın.
3. `~/Games/roms` dizinini tarayın, oynamaya hazırsınız.

_Kurulum > Oyun > RetroArch Game Launcher_ ile favori bir oyuna uygulama başlatıcısında kendi girişini de verebilirsiniz; bu, bir çekirdek ve bir ROM seçmenize ve `Super + Space` üzerinden doğrudan oyuna atlamanıza olanak tanır.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming web uygulamasını Omarchy menüsünden (`Super + Space`) _Kurulum > Oyun > Xbox Cloud Gaming_ yolunu seçerek kurun. Bu hizmet için "sadece" bir web uygulaması, ama hızlı başlıyor ve 1080p'de harika çalışıyor.

Xbox Game Pass'iniz zaten varsa bu, Fortnite'ı ve Linux'ta yerel olarak çalıştıramadığınız diğer oyunları oynamanın sağlam bir yoludur.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Bulut oyun hizmeti [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)'ı Omarchy menüsünden (`Super + Space`) _Kurulum > Oyun > NVIDIA GeForce NOW_ yolunu seçerek kurun. Linux'ta yerel olarak bulunmayan oyunları oynamanın bir başka harika yolu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraft'ı Omarchy menüsünden (`Super + Space`) _Kurulum > Oyun > Minecraft_ yolunu seçerek kurun.

Steam gibi, giriş yaptıktan veya başlattıktan sonra bir sonraki ekranın görünmesinin biraz zaman alabileceğini ve beklerken hiçbir geri bildirim almayacağınızı unutmayın.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Bluetooth Xbox kontrol cihazları desteğini Omarchy menüsünden (`Super + Space`) _Kurulum > Oyun > Xbox Controllers_ yolunu seçerek kurun. Kontrol cihazlarını Bluetooth üzerinden (`Super + Ctrl + B`) eşleştirin, tüm oyunlarınızda çalışacaklar. Kontrol cihazınızı USB-C kablosuyla bağlıyorsanız buna ihtiyacınız yok.

## Moonlight (PC'den oyun yayını)

[Moonlight istemcisi](https://github.com/moonlight-stream/moonlight-qt)'ni Omarchy menüsünden (`Super + Space`) _Kurulum > Oyun > Moonlight_ yolunu seçerek kurun; [Sunshine](https://app.lizardbyte.dev/Sunshine/) çalıştıran bir Windows PC'den oyun yayını yapabilirsiniz.

Hem Omarchy makineniz hem de uzaktaki oyun PC'niz kabloyla bağlıysa deneyim, yerel olarak oynamaktan ayırt edilemez. Çözünürlüğü yerel çözünürlüğe kadar artırın, yenileme hızını 120Hz olarak ayarlayın ve bit hızını en yükseğe getirin — Linux'ta Fortnite gibi rekabetçi nişancı oyunlarını oynamanın en iyi yolu budur.

`omarchy install service sunshine` komutunu çalıştırarak bir Omarchy makinesini yayın sunucusuna da dönüştürebilirsiniz; bu, Sunshine'ı kurar ve LAN ve Tailscale için Moonlight yayın bağlantı noktalarını açar.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us)'i Omarchy menüsünden (`Super + Space`) _Kurulum > Oyun > Battle.net_ yolunu seçerek kurun. Bu, Diablo, Starcraft ve World of Warcraft gibi oyunları GE-Proton altında çalışan bağımsız bir kurulum olarak sunar — Steam, Lutris veya Heroic gerekmez.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows oyunları)

[Lutris](https://lutris.net/)'i Omarchy menüsünden (`Super + Space`) _Kurulum > Oyun > Lutris_ yolunu seçerek kurun. Lutris, yukarıda kendi kurulum aracı olmayan EA ve Ubisoft Connect gibi mağazalardan Windows oyunları oynamanın yoludur.

Kurulum biraz aksak ilerliyor ve zaman zaman hiçbir şey olmuyormuş gibi görünüyor — sabırlı olun, arka planda çalışıyor.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/)'ı Omarchy menüsünden (`Super + Space`) _Kurulum > Oyun > Heroic Launcher_ yolunu seçerek kurun. Heroic, GOG ve Amazon Prime Gaming oyunları için açık kaynaklı bir başlatıcıdır ve Epic Games kütüphanenizi de çalıştırabilir.

Lutris gibi, oyun kurarken yavaş ve aksak hissettirebilir. Biraz zaman tanıyın.
