# Oyun

Omarchy sadece _pRoDUcTiVItY_ için değil, aynı zamanda eğlenmek için de var ve oyun oynamaktan daha eğlenceli ne olabilir? Omarchy, eksiksiz bir oyun seçenekleri paketiyle geliyor — yerel ve retro oyunlar için Steam ve RetroArch, Steam dışı mağazalar için Epic Games Launcher, Battle.net, Lutris ve Heroic, PC yayın akışı için Moonlight, bulut için Xbox Cloud Gaming + NVIDIA GeForce NOW ve bir de eskimeyen Minecraft.

Valve'ın [proton uyumluluk katmanı](https://en.wikipedia.org/wiki/Proton_(software)) üzerindeki inanılmaz çalışması sayesinde, artık Linux'ta oynanabilir on binlerce modern oyun var. Bir de, [Steam Deck](https://store.steampowered.com/steamdeck/)'in aslında Arch çalıştırdığını biliyor muydunuz!

Tüm oyun kurucuları Omarchy menüsünde (`Super + Space`) _Install > Gaming_ altında yer alır. Birini geri almak isterseniz _Remove > Gaming_ öğesini kullanın. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ve Heroic yalnızca x86 makinelerde sunulur.

Bir oyun odaktayken fare imleci aradan çekilir: birkaç saniye hareketsiz kaldıktan sonra gizlenir ve fareyi hareket ettirdiğinizde geri gelir. Kontrolcüyle oynarken çok işe yarar.

## Steam

[Steam](https://store.steampowered.com/)'i Omarchy menüsünden (`Super + Space`) _Install > Gaming > Steam_ öğesini seçerek kurun.

Kurduktan sonra Steam'i `Super + Space` ile başlatabileceksiniz.

Steam'in başlamasının 10-20 saniye sürebileceğini ve yüklendiğine dair herhangi bir görsel geribildirim vermeyeceğini unutmayın.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/)'ı Omarchy menüsünden (`Super + Space`) _Install > Gaming > Epic Games_ öğesini seçerek kurun.

### Fortnite

Fortnite, Secure Boot kurulmuş Intel ve AMD PC'lerde Epic'in Linux betasıyla Omarchy'de çalışır:

1. [Secure Boot](48-security.md#secure-boot) özelliğini kurun.
2. Epic Games Launcher'ı kurun, oturum açın ve Fortnite'ı kurun.
3. Fortnite'ı başlatın ve Easy Anti-Cheat istemlerini takip edin.

Turnuvalar Linux betasında henüz mevcut değil. Bkz. [Epic'in Linux betası SSS'si](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

[RetroArch](https://www.retroarch.com/)'ı Omarchy menüsünden (`Super + Space`) _Install > Gaming > RetroArch_ öğesini seçerek kurun. Tüm libretro çekirdekleriyle birlikte gelir, böylece tüm klasik sistemler kapsanır.

RetroArch, o kusursuz retro görünüm için güzel CRT Royale gölgelendiricisiyle tamamen önceden yapılandırılmış olarak gelir. Menüsü, mevcut temanızın renkleriyle çizilmiş, neon bir ızgara üzerinde piksel sanatı tarzında bir gün batımıdır; ROM'larınızı taradıktan sonra her oyunun yanında kapak görseli yer alır. Temayı değiştirin, menü RetroArch'ı bir sonraki başlatışınızda temayı takip eder.

Başlamak için:

1. BIOS dosyalarınızı `~/Games/bios` içine ve ROM'larınızı `~/Games/roms` içine bırakın.
2. RetroArch'ı `Super + Space` ile başlatıp `retro` yazın.
3. `~/Games/roms` dizinini tarayın, oynamaya hazırsınız.

Sevdiğiniz bir oyuna _Install > Gaming > RetroArch Game Launcher_ ile uygulama başlatıcıda kendi girdisini de verebilirsiniz; bu, bir çekirdek ve bir ROM seçmenize ve `Super + Space` üzerinden doğrudan oyuna atlamanıza olanak tanır.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming web uygulamasını Omarchy menüsünden (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_ öğesini seçerek kurun. Hizmet için "sadece" bir web uygulaması ama hızlı başlıyor ve 1080p'de harika çalışıyor.

Hizmetin mevcut olduğu yerlerde Fortnite, bir Microsoft hesabıyla ücretsiz olarak yayın akışıyla oynanabilir ve bulut oyunu içeren Game Pass planları kataloğun geri kalanını açar.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Bulut oyunu hizmeti [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)'u Omarchy menüsünden (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_ öğesini seçerek kurun. Linux'ta yerel olarak mevcut olmayan oyunları oynamanın bir başka harika yolu.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraft'ı Omarchy menüsünden (`Super + Space`) _Install > Gaming > Minecraft_ öğesini seçerek kurun.

Steam gibi, oturum açtıktan veya başlattıktan sonra bir sonraki ekranın görünmesinin biraz zaman alabileceğini ve beklerken herhangi bir geribildirim almayacağınızı unutmayın.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Kontrolcüleri

Xbox kontrolcüleri doğrudan çalışır. Birini USB kablosuyla takın veya Bluetooth üzerinden eşleştirin (`Super + Ctrl + B`).

Kablosuz bir kontrolcü eşleştirmeden sonra yanıp sönmeye devam ederse, varsa Omarchy menüsünden (`Super + Space`) _Install > Gaming > Xbox Controllers_ öğesini çalıştırın, ardından kontrolcüyü unutun ve tekrar eşleştirin. Diğer Bluetooth cihazlarının da tekrar eşleştirilmesi gerekebilir.

Başka bir çekirdek kurduysanız veya Omarchy'nin çekirdeğini güncellemelerden geri tuttuysanız, _Install > Gaming > Xbox Controllers_, Secure Boot kapalıyken kullanım için Bluetooth desteği ekler. İmzalı sürücüye geçmek için yalnızca Omarchy'nin çekirdeğine geri dönün, güncellenmesine izin verin, ardından `omarchy install gaming xbox-controllers` komutunu çalıştırın.

## Moonlight (PC'den oyun yayın akışı)

[Moonlight istemcisini](https://github.com/moonlight-stream/moonlight-qt) Omarchy menüsünden (`Super + Space`) _Install > Gaming > Moonlight_ öğesini seçerek kurun; böylece [Sunshine](https://app.lizardbyte.dev/Sunshine/) çalıştıran bir Windows PC'den oyun yayın akışı yapabilirsiniz.

Her iki makine de kablolu bağlıysa yayın akışı yerel gibi hissettirir. Yerel çözünürlüğü, 120Hz'i ve maksimum bit hızını ayarlayın; Valorant veya Call of Duty gibi yalnızca Windows'ta olan oyunları Omarchy masaüstünüzden oynayabilirsiniz.

`omarchy install service sunshine` komutunu çalıştırarak bir Omarchy makinesini ana makineye de dönüştürebilirsiniz; bu, Sunshine'ı kurar ve LAN'ınız ile Tailscale için Moonlight yayın akışı bağlantı noktalarını açar.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us)'i Omarchy menüsünden (`Super + Space`) _Install > Gaming > Battle.net_ öğesini seçerek kurun. Bu, Diablo, Starcraft ve World of Warcraft gibi oyunları GE-Proton altında çalışan bağımsız bir kurulum olarak sunar — Steam, Lutris veya Heroic gerekmez.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows oyunları)

[Lutris](https://lutris.net/)'i Omarchy menüsünden (`Super + Space`) _Install > Gaming > Lutris_ öğesini seçerek kurun. Lutris, yukarıda kendi kurucusu olmayan EA ve Ubisoft Connect gibi mağazalardaki Windows oyunlarını oynamanın yoludur.

Kurulum biraz hantal ve zaman zaman hiçbir şey olmuyormuş gibi görünüyor — sabırlı olun, arka planda çalışıyor.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/)'ı Omarchy menüsünden (`Super + Space`) _Install > Gaming > Heroic Launcher_ öğesini seçerek kurun. Heroic, GOG ve Amazon Prime Gaming oyunları için açık kaynaklı bir başlatıcıdır ve Epic Games kütüphanenizi de çalıştırabilir.

Lutris gibi, oyun kurarken yavaş ve hantal hissettirebilir. Ona zaman tanıyın.
