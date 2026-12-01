# Oyun

Omarchy sadece _pRoDUcTiVItY_ için değil, aynı zamanda eğlenmek için de var ve oyun oynamaktan daha eğlenceli ne olabilir? Omarchy, eksiksiz bir oyun seçenekleri paketiyle birlikte gelir — yerel ve retro oyunlar için Steam ve RetroArch, Steam dışı mağazalar için Epic Games Launcher, Battle.net, Lutris ve Heroic, PC'den akış için Moonlight, bulut için Xbox Cloud Gaming + NVIDIA GeForce NOW ve bir de hiç eskimeyen Minecraft.

Valve'ın [proton uyumluluk katmanı](https://en.wikipedia.org/wiki/Proton_(software)) üzerindeki inanılmaz çalışması sayesinde, artık Linux'ta oynanabilir on binlerce modern oyun var. Ha, bir de [Steam Deck](https://store.steampowered.com/steamdeck/)'in aslında Arch çalıştırdığını biliyor muydunuz!

Tüm oyun kurulum araçları, Omarchy menüsünde (`Super + Space`) _Install > Gaming_ altında yer alır. Birini geri almak isterseniz _Remove > Gaming_ yolunu kullanın. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ve Heroic yalnızca x86 makinelerde sunulur.

## Steam

Omarchy menüsünden (`Super + Space`) _Install > Gaming > Steam_ seçeneğini seçerek [Steam](https://store.steampowered.com/)'i kurun.

Kurduktan sonra Steam'i `Super + Space` ile başlatabileceksiniz.

Steam'in başlamasının 10-20 saniye sürebileceğini ve yüklenirken size hiçbir görsel geri bildirim vermeyeceğini unutmayın.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy menüsünden (`Super + Space`) _Install > Gaming > Epic Games Launcher_ seçeneğini seçerek [Epic Games Launcher](https://launcher.epicgames.com/)'ı kurun. Bu, Epic'in kendi yerel Linux başlatıcısı, hâlâ önizleme aşamasında ve bir Windows oyunu ilk kez ihtiyaç duyduğunda Proton'u kendiliğinden kuruyor. Fortnite gibi anti-cheat'e dayanan oyunlar Linux'ta henüz çalışmıyor.

## RetroArch

Omarchy menüsünden (`Super + Space`) _Install > Gaming > RetroArch_ seçeneğini seçerek [RetroArch](https://www.retroarch.com/)'ı kurun. Libretro çekirdeklerinin tam setiyle birlikte gelir, böylece tüm klasik sistemler kapsanır.

RetroArch, o kusursuz retro görünüm için güzel CRT Royale shader'ı ile tamamen önceden yapılandırılmış olarak gelir.

Başlamak için:

1. BIOS dosyalarınızı `~/Games/bios` içine ve ROM'larınızı `~/Games/roms` içine bırakın.
2. `Super + Space` ile RetroArch'ı başlatın ve `retro` yazın.
3. `~/Games/roms` dizinini tarayın ve oynamaya hazırsınız.

Favori bir oyuna uygulama başlatıcıda kendi girişini de verebilirsiniz _Install > Gaming > RetroArch Game Launcher_ ile; bu, bir çekirdek ve bir ROM seçmenize ve `Super + Space` üzerinden doğrudan oyuna atlamanıza olanak tanır.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy menüsünden (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_ seçeneğini seçerek Xbox Cloud Gaming web uygulamasını kurun. O "sadece" bir web uygulaması ama hızlı başlıyor ve 1080p'de harika çalışıyor.

Zaten Xbox Game Pass'iniz varsa, bu Fortnite ve Linux'ta yerel olarak çalıştıramadığınız diğer oyunları oynamanın sağlam bir yolu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy menüsünden (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_ seçeneğini seçerek bulut oyun hizmeti [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)'ı kurun. Linux'ta yerel olarak bulunmayan oyunları oynamanın bir başka harika yolu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy menüsünden (`Super + Space`) _Install > Gaming > Minecraft_ seçeneğini seçerek Minecraft'ı kurun.

Steam gibi, giriş yaptıktan veya başlattıktan sonra bir sonraki ekranın görünmesinin biraz sürebileceğini ve beklerken hiçbir geri bildirim almayacağınızı unutmayın.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy menüsünden (`Super + Space`) _Install > Gaming > Xbox Controllers_ seçeneğini seçerek Bluetooth Xbox kontrolcüleri için destek kurun. Kontrolcüleri Bluetooth üzerinden eşleştirin (`Super + Ctrl + B`) ve tüm oyunlarınızda çalışacaklar. Kontrolcünüzü bir USB-C kablosuyla kabloyla bağlıyorsanız buna ihtiyacınız yok.

## Moonlight (Bir PC'den oyun akışı)

Omarchy menüsünden (`Super + Space`) _Install > Gaming > Moonlight_ seçeneğini seçerek [Moonlight istemcisini](https://github.com/moonlight-stream/moonlight-qt) kurun ve [Sunshine](https://app.lizardbyte.dev/Sunshine/) çalıştıran bir Windows PC'den oyun akışı yapabilirsiniz.

Hem Omarchy makineniz hem de uzak oyun PC'si kabloyla bağlıysa, deneyim yerel olarak oynamaktan ayırt edilemez. Çözünürlüğü yerel çözünürlüğe kadar artırın, yenileme hızını 120Hz'e ayarlayın ve bit hızını en yükseğe çıkarın — Linux'ta Fortnite gibi rekabetçi nişancı oyunlarını oynamanın en iyi yolu budur.

Bir Omarchy makinesini `omarchy install service sunshine` komutunu çalıştırarak ana bilgisayara da dönüştürebilirsiniz; bu, Sunshine'ı kurar ve Moonlight akış bağlantı noktalarını LAN'ınız ve Tailscale için açar.

## Battle.net

Omarchy menüsünden (`Super + Space`) _Install > Gaming > Battle.net_ seçeneğini seçerek [Battle.net](https://eu.shop.battle.net/en-us)'i kurun. Bu size Diablo, Starcraft ve World of Warcraft gibi oyunları GE-Proton altında çalışan bağımsız bir kurulum olarak sunar — Steam, Lutris veya Heroic gerekmez.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows oyunları)

Omarchy menüsünden (`Super + Space`) _Install > Gaming > Lutris_ seçeneğini seçerek [Lutris](https://lutris.net/)'i kurun. Lutris, yukarıda kendi kurulum aracı olmayan EA ve Ubisoft Connect gibi mağazalardan Windows oyunlarını oynamanın yoludur.

Kurulum biraz aksak ilerliyor ve zaman zaman hiçbir şey olmuyormuş gibi görünüyor — sabırlı olun, arka planda çalışıyor.

## Heroic Launcher

Omarchy menüsünden (`Super + Space`) _Install > Gaming > Heroic Launcher_ seçeneğini seçerek [Heroic Launcher](https://heroicgameslauncher.com/)'ı kurun. Heroic, GOG ve Amazon Prime Gaming oyunları için açık kaynaklı bir başlatıcıdır ve Epic Games kütüphanenizi de çalıştırabilir.

Lutris gibi, oyunları kurarken yavaş ve aksak hissettirebilir. Zaman tanıyın.
