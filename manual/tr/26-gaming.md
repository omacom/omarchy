# Oyun

Omarchy yalnızca _üReTkEnLiK_ için değil, aynı zamanda eğlenmek için de var ve oyun oynamaktan daha eğlenceli ne olabilir? Omarchy, bir dizi oyun seçeneğiyle birlikte gelir — yerel ve retro oyun için Steam ve RetroArch, Steam dışı mağazalar için Epic Games Launcher, Battle.net, Lutris ve Heroic, PC akışı için Moonlight, bulut için Xbox Cloud Gaming + NVIDIA GeForce NOW ve ayrıca eskimeyen Minecraft.

Valve'ın [proton uyumluluk katmanı](https://en.wikipedia.org/wiki/Proton_(software)) üzerindeki inanılmaz çalışması sayesinde, artık Linux'ta oynanabilir on binlerce modern oyun var. Ha, bir de [Steam Deck](https://store.steampowered.com/steamdeck/)'in aslında Arch çalıştırdığını biliyor muydunuz!

Tüm oyun yükleyicileri Omarchy menüsünde (`Super + Space`) _Yükle > Oyun_ altında bulunur. Birini geri almak isterseniz _Kaldır > Oyun_ yolunu kullanın. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ve Heroic yalnızca x86 makinelerde sunulur.

Bir oyun odaktayken fare imleci aradan çekilir: birkaç saniye hareketsiz kaldıktan sonra gizlenir ve fareyi hareket ettirdiğinizde geri gelir. Kontrol cihazıyla oynarken kullanışlıdır.

## Steam

Omarchy menüsünden (`Super + Space`) _Yükle > Oyun > Steam_ öğesini seçerek [Steam](https://store.steampowered.com/) uygulamasını yükleyin.

Yükledikten sonra Steam'i `Super + Space` ile başlatabileceksiniz.

Steam'in başlamasının 10-20 saniye sürebileceğini ve yüklenirken herhangi bir görsel geri bildirim vermeyeceğini unutmayın.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy menüsünden (`Super + Space`) _Yükle > Oyun > Epic Games_ öğesini seçerek [Epic Games Launcher](https://launcher.epicgames.com/) uygulamasını yükleyin. Bu, Epic'in hâlâ önizleme aşamasında olan kendi yerel Linux başlatıcısıdır ve bir Windows oyunu ilk kez ihtiyaç duyduğunda Proton'u kendiliğinden kurar. Fortnite gibi hile önleme sistemine dayanan oyunlar henüz Linux'ta çalışmıyor.

## RetroArch

Omarchy menüsünden (`Super + Space`) _Yükle > Oyun > RetroArch_ öğesini seçerek [RetroArch](https://www.retroarch.com/) uygulamasını yükleyin. Tüm libretro çekirdekleriyle birlikte gelir, bu yüzden tüm klasik sistemler kapsanır.

RetroArch, o mükemmel retro görünüm için güzel CRT Royale shader'ı ile tamamen önceden yapılandırılmış olarak gelir.

Başlamak için:

1. BIOS dosyalarınızı `~/Games/bios` içine ve ROM'larınızı `~/Games/roms` içine bırakın.
2. `Super + Space` ile RetroArch'ı başlatın ve `retro` yazın.
3. `~/Games/roms` dizinini tarayın ve oynamaya hazırsınız.

Ayrıca _Yükle > Oyun > RetroArch Game Launcher_ ile favori bir oyuna uygulama başlatıcıda kendi girişini verebilirsiniz; bu, bir çekirdek ve bir ROM seçmenize ve `Super + Space` üzerinden doğrudan oyuna atlamanıza olanak tanır.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy menüsünden (`Super + Space`) _Yükle > Oyun > Xbox Cloud Gaming_ öğesini seçerek Xbox Cloud Gaming web uygulamasını yükleyin. Bu, hizmet için "sadece" bir web uygulamasıdır, ancak hızlı başlar ve 1080p'de harika çalışır.

Zaten Xbox Game Pass'iniz varsa, bu, Fortnite ve Linux'ta yerel olarak çalıştıramadığınız diğer oyunları oynamanın sağlam bir yoludur.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy menüsünden (`Super + Space`) _Yükle > Oyun > NVIDIA GeForce NOW_ öğesini seçerek bulut oyun hizmeti [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) uygulamasını yükleyin. Linux'ta yerel olarak bulunmayan oyunları oynamanın bir başka harika yolu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy menüsünden (`Super + Space`) _Yükle > Oyun > Minecraft_ öğesini seçerek Minecraft'ı yükleyin.

Steam gibi, giriş yaptıktan veya başlattıktan sonra bir sonraki ekranın görünmesinin biraz zaman alabileceğini ve beklerken herhangi bir geri bildirim almayacağınızı unutmayın.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Kontrol Cihazları

Omarchy menüsünden (`Super + Space`) _Yükle > Oyun > Xbox Controllers_ öğesini seçerek Bluetooth Xbox kontrol cihazları için destek yükleyin. Kontrol cihazlarını Bluetooth üzerinden (`Super + Ctrl + B`) eşleştirin; tüm oyunlarınızda çalışacaklardır. Kontrol cihazınızı bir USB-C kablosuyla kablolu bağlıyorsanız buna ihtiyacınız yok.

## Moonlight (PC'den oyun akışı)

Omarchy menüsünden (`Super + Space`) _Yükle > Oyun > Moonlight_ öğesini seçerek [Moonlight istemcisini](https://github.com/moonlight-stream/moonlight-qt) yükleyin ve [Sunshine](https://app.lizardbyte.dev/Sunshine/) çalıştıran bir Windows PC'den oyun akışı yapabilirsiniz.

Hem Omarchy makineniz hem de uzaktaki oyun PC'niz kablolu bağlıysa, deneyim yerel olarak oynamaktan ayırt edilemez. Çözünürlüğü yerel değere kadar artırın, yenileme hızını 120Hz olarak ayarlayın ve bit hızını en üst düzeye çıkarın — Fortnite gibi rekabetçi nişancı oyunlarını Linux'ta oynamanın en iyi yolu budur.

Ayrıca `omarchy install service sunshine` komutunu çalıştırarak bir Omarchy makinesini ana bilgisayara dönüştürebilirsiniz; bu, Sunshine'ı yükler ve LAN'ınız ve Tailscale için Moonlight akış bağlantı noktalarını açar.

## Battle.net

Omarchy menüsünden (`Super + Space`) _Yükle > Oyun > Battle.net_ öğesini seçerek [Battle.net](https://eu.shop.battle.net/en-us) uygulamasını yükleyin. Bu size Diablo, Starcraft ve World of Warcraft gibi oyunları GE-Proton altında çalışan bağımsız bir kurulum olarak sunar — Steam, Lutris veya Heroic gerekmez.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows oyunları)

Omarchy menüsünden (`Super + Space`) _Yükle > Oyun > Lutris_ öğesini seçerek [Lutris](https://lutris.net/) uygulamasını yükleyin. Lutris, yukarıda kendi yükleyicisi olmayan EA ve Ubisoft Connect gibi mağazalardan Windows oyunları oynamanın yoludur.

Kurulum biraz hantal ilerler ve zaman zaman hiçbir şey olmuyormuş gibi görünür — sabırlı olun, arka planda çalışıyor.

## Heroic Launcher

Omarchy menüsünden (`Super + Space`) _Yükle > Oyun > Heroic Launcher_ öğesini seçerek [Heroic Launcher](https://heroicgameslauncher.com/) uygulamasını yükleyin. Heroic, GOG ve Amazon Prime Gaming oyunları için açık kaynaklı bir başlatıcıdır ve Epic Games kütüphanenizi de çalıştırabilir.

Lutris gibi, oyunları yüklerken yavaş ve hantal hissettirebilir. Ona zaman tanıyın.
