# Oyun

Omarchy yalnızca _vErİmLiLiK_ için değil, aynı zamanda eğlenmek için de var ve oyun oynamaktan daha eğlenceli ne olabilir? Valve'ın, Windows oyunlarının Linux'ta çalışmasını sağlayan [Proton uyumluluk katmanı](https://en.wikipedia.org/wiki/Proton_(software)) üzerindeki inanılmaz çalışması sayesinde, artık burada oynanabilen on binlerce modern oyun var. Ah, bir de [Steam Deck](https://store.steampowered.com/steamdeck/)'in aslında Arch çalıştırdığını biliyor muydunuz?

Her oyun yükleyicisi Omarchy menüsünde (`Super + Space`) _Install > Gaming_ altında bulunur ve _Remove > Gaming_ bunların herhangi birini geri alır. Kurulduktan sonra, her birini diğer uygulamalar gibi orada adını yazarak başlatırsınız.

| Yükleyici | Ne için | Makineler |
| --- | --- | --- |
| [Steam](#steam) | Steam kütüphaneniz; Windows oyunları Proton üzerinden çalışır | Tümü |
| [Epic Games](#epic-games) | Fortnite dahil Epic Games Launcher | yalnızca x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | yalnızca x86 |
| [Lutris](#lutris-windows-games) | EA ve Ubisoft Connect gibi mağazalardan Windows oyunları | yalnızca x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming ve Epic kütüphaneniz | yalnızca x86 |
| [RetroArch](#retroarch) | Klasik sistemlerin emülasyonu | Tümü |
| [Minecraft](#minecraft) | Minecraft | yalnızca x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft'tan bulut akışı | Tümü |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA'dan bulut akışı | yalnızca x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Kendi oyun PC'nizden akış | Tümü |
| [Xbox Controllers](#xbox-controllers) | Eşleşmeyen kablosuz kontrolcüler için bir düzeltme | Tümü |

Bir oyun odaktayken fare imleci yoldan çekilir: birkaç saniye hareketsiz kaldıktan sonra gizlenir ve fareyi hareket ettirdiğinizde geri gelir. Kontrolcüyle oynadığınızda kullanışlıdır.

## Steam

[Steam](https://store.steampowered.com/)'i _Install > Gaming > Steam_ ile kurun.

Steam'in başlamasının 10-20 saniye sürebileceğini ve yüklenirken herhangi bir görsel geri bildirim sağlamayacağını unutmayın.

![Omarchy üzerinde çalışan Steam mağazası](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/)'ı _Install > Gaming > Epic Games_ ile kurun.

### Fortnite

Fortnite, Secure Boot kurulmuş Intel ve AMD PC'lerde Epic'in Linux betasıyla Omarchy üzerinde çalışır:

1. [Secure Boot](49-security.md#secure-boot)'u kurun.
2. Epic Games Launcher'ı kurun, oturum açın ve Fortnite'ı kurun.
3. Fortnite'ı başlatın ve Easy Anti-Cheat istemlerini izleyin.

Turnuvalar Linux betasında henüz mevcut değil. Bkz. [Epic'in Linux betası SSS'si](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us)'i _Install > Gaming > Battle.net_ ile kurun. Bu, Diablo, Starcraft ve World of Warcraft gibi oyunları, GE-Proton (Proton'ın topluluk yapımı) altında çalışan bağımsız bir kurulum olarak sunar; dolayısıyla Steam, Lutris veya Heroic gerekmez.

![Battle.net üzerinden çalışan StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows oyunları)

[Lutris](https://lutris.net/)'i _Install > Gaming > Lutris_ ile kurun. Lutris, burada kendi yükleyicisi olmayan EA ve Ubisoft Connect gibi mağazalardan Windows oyunları oynamanın yoludur.

Kurulum biraz aksaktır ve zaman zaman hiçbir şey olmuyormuş gibi görünür. Sabırlı olun; arka planda çalışıyor.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/)'ı _Install > Gaming > Heroic Launcher_ ile kurun. Heroic, GOG ve Amazon Prime Gaming oyunları için açık kaynaklı bir başlatıcıdır ve Epic Games kütüphanenizi de çalıştırabilir.

Lutris gibi, oyunları kurarken yavaş ve aksak hissettirebilir. Zaman tanıyın.

## RetroArch

[RetroArch](https://www.retroarch.com/)'ı _Install > Gaming > RetroArch_ ile kurun. Tam libretro çekirdek setiyle (emülatörlerin kendileri) birlikte gelir, dolayısıyla tüm klasik sistemler kapsanır.

RetroArch, o mükemmel retro görünüm için güzel CRT Royale gölgelendiricisiyle tamamen önceden yapılandırılmış olarak gelir. Menüsü, mevcut temanızın renkleriyle çizilmiş, neon bir ızgara üzerinde piksel sanatı bir gün batımıdır; ROM'larınızı taradıktan sonra her oyunun yanında kapak görseli yer alır. Temayı değiştirin; RetroArch'ı bir sonraki başlatışınızda menü de onu izler.

Başlamak için:

1. BIOS dosyalarınızı `~/Games/bios` içine ve ROM'larınızı `~/Games/roms` içine bırakın.
2. `Super + Space` tuşuna basıp `retro` yazarak RetroArch'ı başlatın.
3. `~/Games/roms` dizinini tarayın; oynamaya hazırsınız.

Ayrıca _Install > Gaming > RetroArch Game Launcher_ ile favori bir oyuna Omarchy menüsünde kendi girişini verebilirsiniz; bu, bir çekirdek ve bir ROM seçmenize ve `Super + Space` üzerinden doğrudan oyuna atlamanıza olanak tanır.

![CRT filtresiyle RetroArch'ta çalışan bir arcade oyunu](images/gaming-retroarch.webp)

## Minecraft

Minecraft'ı _Install > Gaming > Minecraft_ ile kurun.

Steam gibi, oturum açtıktan veya başladıktan sonra bir sonraki ekranın görünmesi biraz zaman alabilir ve beklerken herhangi bir geri bildirim almazsınız.

![Minecraft başlatıcısı](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming web uygulamasını _Install > Gaming > Xbox Cloud Gaming_ ile kurun. Bu, hizmet için "sadece" bir web uygulamasıdır, ancak hızlı başlar ve 1080p'de harika çalışır.

Hizmetin mevcut olduğu yerlerde Fortnite, bir Microsoft hesabıyla ücretsiz olarak akışla oynanır ve bulut oynama içeren Game Pass planları kataloğun geri kalanını açar.

![Xbox Cloud Gaming kütüphanesi](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Bulut oyun hizmeti [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)'u _Install > Gaming > NVIDIA GeForce NOW_ ile kurun. Linux'ta yerel olarak mevcut olmayan oyunları oynamanın bir başka harika yolu.

![NVIDIA GeForce NOW oyun kütüphanesi](images/gaming-geforce-now.webp)

## Moonlight (Bir PC'den oyun akışı)

[Moonlight istemcisi](https://github.com/moonlight-stream/moonlight-qt)'ni _Install > Gaming > Moonlight_ ile kurun; [Sunshine](https://app.lizardbyte.dev/Sunshine/) çalıştıran bir Windows PC'den oyun akışı yapabilirsiniz.

Her iki makine de kabloluysa akış yerel gibi hissettirir. Yerel çözünürlüğü, 120Hz'i ve maksimum bit hızını ayarlayın; Omarchy masaüstünüzden Valorant veya Call of Duty gibi yalnızca Windows'a özel oyunları oynayabilirsiniz.

Ayrıca `omarchy install service sunshine` komutunu çalıştırarak bir Omarchy makinesini ana makineye dönüştürebilirsiniz; bu, Sunshine'ı kurar ve LAN'ınız ile Tailscale için Moonlight akış bağlantı noktalarını açar.

## İki GPU'lu dizüstü bilgisayarlar

ASUS ROG Zephyrus G14 gibi bazı oyun dizüstü bilgisayarlarında hem güç tasarruflu bir tümleşik GPU hem de oyunlar için ayrılmış bir GPU bulunur. Bunlarda Omarchy menüsünde _Trigger > Hardware_ (`Super + Ctrl + H`) altında bir anahtar vardır:

- _Switch to iGPU_ yalnızca tümleşik GPU'yu kullanır ve ayrılmış olanı kapalı tutar. Pil ömrü için olan budur.
- _Switch to dGPU_ hibrit moda geri döner; burada ayrılmış GPU oyunlar için kullanılabilir.

Yalnızca içinde olmadığınız gösterilir. Onu seçmek onaylamanızı ister, ardından yeniden başlatır, çünkü değişiklik yalnızca yeni bir başlatmada geçerli olur. İlk seferde, geçişi yapan `supergfxctl` aracını da kurar.

Terminalden `omarchy device gpu hybrid` de aynısını yapar. Tek GPU'lu bir makinede bu giriş menüde hiç yer almaz.

## Xbox Controllers

Xbox kontrolcüleri sorunsuz çalışır. Birini USB kablosuyla takın veya Bluetooth üzerinden eşleştirin (`Super + Ctrl + B`).

Kablosuz bir kontrolcü eşleştirmeden sonra yanıp sönmeye devam ederse, varsa _Install > Gaming > Xbox Controllers_'ı çalıştırın, ardından kontrolcüyü unutun ve tekrar eşleştirin. Diğer Bluetooth cihazlarının da tekrar eşleştirilmesi gerekebilir.

Başka bir çekirdek kurduysanız veya Omarchy çekirdeğini güncellemelerden geri tuttuysanız, _Install > Gaming > Xbox Controllers_, yalnızca [Secure Boot](49-security.md#secure-boot) kapalıyken çalışan Bluetooth desteği ekler. İmzalı sürücüye geçmek için yalnızca Omarchy çekirdeğine geri dönün, güncellenmesine izin verin, ardından `omarchy install gaming xbox-controllers` komutunu çalıştırın.
