# Oyun

Omarchy yalnızca _üReTkEnLiK_ için değil, eğlenmek için de var ve oyun oynamaktan daha eğlenceli ne olabilir? Omarchy, eksiksiz bir oyun seçenekleri paketiyle gelir — yerel ve retro oyunlar için Steam ve RetroArch, Steam dışı mağazalar için Epic Games Launcher, Battle.net, Lutris ve Heroic, PC akışı için Moonlight, bulut için Xbox Cloud Gaming + NVIDIA GeForce NOW ve bir de eskimeyen Minecraft.

Valve'ın [proton uyumluluk katmanı](https://en.wikipedia.org/wiki/Proton_(software)) üzerindeki inanılmaz çalışması sayesinde, artık Linux'ta oynanabilir on binlerce modern oyun var. Ha, bir de [Steam Deck](https://store.steampowered.com/steamdeck/)'in aslında Arch çalıştırdığını biliyor muydunuz!

Tüm oyun kurulum araçları, Omarchy menüsünde (`Super + Space`) _Kur > Oyun_ altında yer alır. Birini geri almak isterseniz _Kaldır > Oyun_ yolunu kullanın. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ve Heroic yalnızca x86 makinelerde sunulur.

Bir oyun odaktayken fare imleci aradan çekilir: birkaç saniye hareketsiz kaldıktan sonra gizlenir ve fareyi hareket ettirdiğinizde geri gelir. Kontrol cihazıyla oynarken çok kullanışlıdır.

## Steam

Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Steam_ öğesini seçerek [Steam](https://store.steampowered.com/)'i kurun.

Kurduktan sonra Steam'i `Super + Space` ile başlatabileceksiniz.

Steam'in başlamasının 10-20 saniye sürebileceğini ve yüklenirken hiçbir görsel geri bildirim vermeyeceğini unutmayın.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Epic Games_ öğesini seçerek [Epic Games Launcher](https://launcher.epicgames.com/)'ı kurun.

### Fortnite

Fortnite, Secure Boot kurulmuş Intel ve AMD PC'lerde Epic'in Linux betasında Omarchy üzerinde çalışır:

1. [Secure Boot](48-security.md#secure-boot) kurulumunu yapın.
2. Epic Games Launcher'ı kurun, oturum açın ve Fortnite'ı kurun.
3. Fortnite'ı başlatın ve Easy Anti-Cheat istemlerini izleyin.

Turnuvalar Linux betasında henüz mevcut değil. [Epic'in Linux betası SSS](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)'sine bakın.

## RetroArch

Omarchy menüsünden (`Super + Space`) _Kur > Oyun > RetroArch_ öğesini seçerek [RetroArch](https://www.retroarch.com/)'ı kurun. Eksiksiz libretro çekirdek setiyle birlikte gelir, böylece tüm klasik sistemler kapsanır.

RetroArch, o kusursuz retro görünüm için güzel CRT Royale gölgelendiricisiyle tamamen önceden yapılandırılmış olarak gelir. Menüsü, neon bir ızgara üzerinde piksel sanatı tarzında bir gün batımıdır; mevcut temanızın renkleriyle çizilir ve ROM'larınızı taradıktan sonra her oyunun yanında kapak görseli yer alır. Temayı değiştirin, RetroArch'ı bir sonraki başlatışınızda menü de onu izler.

Başlamak için:

1. BIOS dosyalarınızı `~/Games/bios` içine, ROM'larınızı da `~/Games/roms` içine bırakın.
2. `Super + Space` ile RetroArch'ı başlatın ve `retro` yazın.
3. `~/Games/roms` dizinini tarayın ve oynamaya hazırsınız.

_Kur > Oyun > RetroArch Game Launcher_ ile favori bir oyuna uygulama başlatıcısında kendi girişini de verebilirsiniz; bu, bir çekirdek ve bir ROM seçmenize ve `Super + Space` üzerinden doğrudan oyuna atlamanıza olanak tanır.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Xbox Cloud Gaming_ öğesini seçerek Xbox Cloud Gaming web uygulamasını kurun. Bu, hizmet için "sadece" bir web uygulamasıdır ama hızlı başlar ve 1080p'de harika çalışır.

Hizmetin kullanılabildiği yerlerde Fortnite, bir Microsoft hesabıyla ücretsiz olarak yayınlanır ve bulut oyununu içeren Game Pass planları kataloğun geri kalanının kapısını açar.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy menüsünden (`Super + Space`) _Kur > Oyun > NVIDIA GeForce NOW_ öğesini seçerek bulut oyunu hizmeti [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)'ı kurun. Linux'ta yerel olarak bulunmayan oyunları oynamanın bir başka harika yolu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Minecraft_ öğesini seçerek Minecraft'ı kurun.

Steam gibi, oturum açtıktan veya başlattıktan sonra bir sonraki ekranın görünmesinin biraz zaman alabileceğini ve beklerken hiçbir geri bildirim almayacağınızı unutmayın.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Kontrol Cihazları

Xbox kontrol cihazları sorunsuz çalışır. Birini USB kablosuyla takın veya Bluetooth üzerinden eşleştirin (`Super + Ctrl + B`).

Kablosuz bir kontrol cihazı eşleştirmeden sonra yanıp sönmeye devam ederse, varsa Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Xbox Kontrol Cihazları_ öğesini çalıştırın, ardından kontrol cihazını unutun ve yeniden eşleştirin. Diğer Bluetooth cihazlarının da yeniden eşleştirilmesi gerekebilir.

Başka bir çekirdek kurduysanız veya Omarchy çekirdeğini güncellemelerden geri tuttuysanız, _Kur > Oyun > Xbox Kontrol Cihazları_, Secure Boot kapalıyken kullanım için Bluetooth desteği ekler. İmzalı sürücüye geçmek için yalnızca Omarchy çekirdeğine geri dönün, güncellenmesine izin verin, ardından `omarchy install gaming xbox-controllers` komutunu çalıştırın.

## Oyun Araçları

Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Oyun Araçları_ öğesini seçerek MangoHud, Gamescope ve GameMode'u tek seferde kurun. Bunları Steam'de veya başka bir başlatıcıda bir oyunun başlatma seçeneklerinden kullanın: `MANGOHUD=1 %command%` FPS ve kare süreleriyle bir katman gösterir, `gamemoderun %command%` oyuna CPU önceliği verir ve `gamescope -f -- %command%` oyunu kendi mikro dizgicisinde çalıştırır. GameMode'un öncelik yükseltmelerini uygulayabilmesi için kurulumdan sonra oturumu kapatıp yeniden açın.

## Moonlight (PC'den oyun akışı)

Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Moonlight_ öğesini seçerek [Moonlight istemcisi](https://github.com/moonlight-stream/moonlight-qt)'ni kurun; böylece [Sunshine](https://app.lizardbyte.dev/Sunshine/) çalıştıran bir Windows PC'den oyun akışı yapabilirsiniz.

Her iki makine de kablolu bağlıysa akış yerel gibi hissettirir. Yerel çözünürlüğü, 120Hz'i ve maksimum bit hızını ayarlayın; Valorant veya Call of Duty gibi yalnızca Windows'ta bulunan oyunları Omarchy masaüstünüzden oynayabilirsiniz.

Ayrıca `omarchy install service sunshine` komutunu çalıştırarak bir Omarchy makinesini ana makineye dönüştürebilirsiniz; bu, Sunshine'ı kurar ve LAN ve Tailscale için Moonlight akış bağlantı noktalarını açar.

## Battle.net

Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Battle.net_ öğesini seçerek [Battle.net](https://eu.shop.battle.net/en-us)'i kurun. Bu, Diablo, Starcraft ve World of Warcraft gibi oyunları GE-Proton altında çalışan bağımsız bir kurulum olarak sunar — Steam, Lutris veya Heroic gerekmez.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows oyunları)

Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Lutris_ öğesini seçerek [Lutris](https://lutris.net/)'i kurun. Lutris, yukarıda kendi kurulum aracı bulunmayan EA ve Ubisoft Connect gibi mağazalardaki Windows oyunlarını oynamanın yoludur.

Kurulum biraz hantaldır ve zaman zaman hiçbir şey olmuyormuş gibi görünür — sabırlı olun, arka planda çalışıyor.

## Heroic Launcher

Omarchy menüsünden (`Super + Space`) _Kur > Oyun > Heroic Launcher_ öğesini seçerek [Heroic Launcher](https://heroicgameslauncher.com/)'ı kurun. Heroic, GOG ve Amazon Prime Gaming oyunları için açık kaynaklı bir başlatıcıdır ve Epic Games kütüphanenizi de çalıştırabilir.

Lutris gibi, oyunları kurarken yavaş ve hantal hissettirebilir. Ona zaman tanıyın.
