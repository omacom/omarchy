# Oyun

Omarchy yalnızca _vErİmLiLiK_ için değil, eğlenmek için de var, ve oyun oynamaktan daha eğlenceli ne olabilir? Valve'ın Windows oyunlarının Linux'ta çalışmasını sağlayan [Proton uyumluluk katmanı](https://en.wikipedia.org/wiki/Proton_(software)) üzerindeki inanılmaz çalışması sayesinde, artık burada oynanabilir on binlerce modern oyun var. Ha, bir de [Steam Deck](https://store.steampowered.com/steamdeck/)'in aslında Arch çalıştırdığını biliyor muydunuz?

Her oyun yükleyicisi Omarchy menüsünde (`Super + Space`) _Install > Gaming_ altında bulunur, ve _Remove > Gaming_ bunlardan herhangi birini geri alır. Kurulduktan sonra, her birini başka herhangi bir uygulama gibi, oraya adını yazarak başlatırsınız.

| Yükleyici | Ne işe yarar | Makineler |
| --- | --- | --- |
| [Steam](#steam) | Steam kütüphaneniz, Windows oyunları Proton üzerinden çalışır | Tümü |
| [Epic Games](#epic-games) | Epic Games Launcher, Fortnite dahil | Yalnızca x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Yalnızca x86 |
| [Lutris](#lutris-windows-games) | EA ve Ubisoft Connect gibi mağazalardan Windows oyunları | Yalnızca x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming ve Epic kütüphaneniz | Yalnızca x86 |
| [RetroArch](#retroarch) | Klasik sistemlerin emülasyonu | Tümü |
| [Minecraft](#minecraft) | Minecraft | Yalnızca x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft'tan bulut akışı | Tümü |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA'dan bulut akışı | Yalnızca x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Kendi oyun PC'nizden akış | Tümü |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope ve GameMode | Tümü |
| [Xbox Controllers](#xbox-controllers) | Eşleşmeyen kablosuz kontrolcüler için bir düzeltme | Tümü |

Bir oyuna odaklanıldığında, fare imleci aradan çekilir: birkaç saniye hareketsiz kaldıktan sonra gizlenir ve fareyi hareket ettirdiğinizde geri gelir. Kontrolcüyle oynadığınızda kullanışlıdır.

## Steam

[Steam](https://store.steampowered.com/)'i _Install > Gaming > Steam_ ile kurun.

Steam'in başlamasının 10-20 saniye sürebileceğini ve yüklenirken herhangi bir görsel geri bildirim vermeyeceğini unutmayın.

![Omarchy üzerinde çalışan Steam mağazası](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/)'ı _Install > Gaming > Epic Games_ ile kurun.

### Fortnite

Fortnite, Secure Boot kurulmuş Intel ve AMD PC'lerde, Epic'in Linux beta'sında Omarchy üzerinde çalışır:

1. [Secure Boot](49-security.md#secure-boot)'u kurun.
2. Epic Games Launcher'ı kurun, giriş yapın ve Fortnite'ı kurun.
3. Fortnite'ı başlatın ve Easy Anti-Cheat istemlerinden gelenleri izleyin.

Turnuvalar Linux beta'sında henüz mevcut değil. Bkz. [Epic'in Linux beta SSS'si](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us)'i _Install > Gaming > Battle.net_ ile kurun. Bu size Diablo, Starcraft ve World of Warcraft gibi oyunları GE-Proton (Proton'un bir topluluk yapımı) altında çalışan bağımsız bir kurulum olarak verir, bu yüzden Steam, Lutris veya Heroic gerekmez.

![Battle.net üzerinden çalışan StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows oyunları)

[Lutris](https://lutris.net/)'i _Install > Gaming > Lutris_ ile kurun. Lutris, burada kendi yükleyicisi olmayan EA ve Ubisoft Connect gibi mağazalardan Windows oyunları oynamanın yoludur.

Kurulum biraz dengesizdir ve zaman zaman hiçbir şey olmuyormuş gibi görünür. Sabırlı olun, arka planda çalışıyor.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/)'ı _Install > Gaming > Heroic Launcher_ ile kurun. Heroic, GOG ve Amazon Prime Gaming oyunları için açık kaynaklı bir başlatıcıdır ve Epic Games kütüphanenizi de çalıştırabilir.

Lutris gibi, oyunları kurarken yavaş ve dengesiz hissettirebilir. Ona zaman tanıyın.

## RetroArch

[RetroArch](https://www.retroarch.com/)'ı _Install > Gaming > RetroArch_ ile kurun. Libretro çekirdeklerinin (emülatörlerin kendilerinin) tam setiyle birlikte gelir, bu yüzden tüm klasik sistemler kapsanır.

RetroArch, o mükemmel retro görünüm için güzel CRT Royale gölgelendiricisiyle tamamen önceden yapılandırılmış olarak gelir. Menüsü, mevcut temanızın renkleriyle çizilmiş, neon bir ızgara üzerinde piksel sanatı bir gün batımıdır; ROM'larınızı taradıktan sonra her oyunun yanında kapak resmi bulunur. Temayı değiştirin, RetroArch'ı bir sonraki başlatışınızda menü de onu takip eder.

Başlamak için:

1. BIOS dosyalarınızı `~/Games/bios` içine ve ROM'larınızı `~/Games/roms` içine bırakın.
2. `Super + Space` tuşuna basıp `retro` yazarak RetroArch'ı başlatın.
3. `~/Games/roms` dizinini tarayın ve oynamaya hazırsınız.

Favori bir oyuna _Install > Gaming > RetroArch Game Launcher_ ile Omarchy menüsünde kendi girişini de verebilirsiniz; bu, bir çekirdek ve bir ROM seçmenize ve `Super + Space` üzerinden doğrudan oyuna atlamanıza olanak tanır.

![CRT filtresiyle RetroArch'ta çalışan bir arcade oyunu](images/gaming-retroarch.webp)

## Minecraft

Minecraft'ı _Install > Gaming > Minecraft_ ile kurun.

Steam gibi, giriş yaptıktan veya başlattıktan sonra bir sonraki ekranın görünmesi biraz zaman alabilir ve beklerken herhangi bir geri bildirim almazsınız.

![Minecraft başlatıcısı](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming web uygulamasını _Install > Gaming > Xbox Cloud Gaming_ ile kurun. Bu "sadece" hizmet için bir web uygulaması, ama hızlı başlar ve 1080p'de harika çalışır.

Hizmetin mevcut olduğu yerlerde, Fortnite bir Microsoft hesabıyla ücretsiz olarak akar ve bulut oyununa sahip Game Pass planları kataloğun geri kalanını açar.

![Xbox Cloud Gaming kütüphanesi](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Bulut oyun hizmeti [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)'u _Install > Gaming > NVIDIA GeForce NOW_ ile kurun. Linux'ta yerel olarak mevcut olmayan oyunları oynamanın bir başka harika yolu.

![NVIDIA GeForce NOW oyun kütüphanesi](images/gaming-geforce-now.webp)

## Moonlight (Bir PC'den oyun akışı)

[Moonlight istemcisi](https://github.com/moonlight-stream/moonlight-qt)'ni _Install > Gaming > Moonlight_ ile kurun, ve [Sunshine](https://app.lizardbyte.dev/Sunshine/) çalıştıran bir Windows PC'den oyun akışı yapabilirsiniz.

Her iki makine de kabloluysa, akış yerel gibi hissettirir. Yerel çözünürlüğü, 120Hz'i ve maksimum bit hızını ayarlayın, ve Omarchy masaüstünüzden Valorant veya Call of Duty gibi yalnızca Windows'a özel oyunları oynayabilirsiniz.

Bir Omarchy makinesini `omarchy install service sunshine` çalıştırarak ana makineye de dönüştürebilirsiniz; bu, Sunshine'ı kurar ve LAN'ınız ve Tailscale için Moonlight akış portlarını açar.

## Gaming Tools

MangoHud, Gamescope ve GameMode'u _Install > Gaming > Gaming Tools_ ile tek seferde kurun. Bunları Steam'de veya başka bir başlatıcıda bir oyunun başlatma seçeneklerinden kullanırsınız:

| Başlatma seçeneği | Ne yapar |
| --- | --- |
| `MANGOHUD=1 %command%` | FPS ve kare süreleriyle bir katman gösterir |
| `gamemoderun %command%` | Oyuna CPU önceliği verir |
| `gamescope -f -- %command%` | Oyunu masaüstünden yalıtılmış, kendi küçük compositor'ında tam ekran çalıştırır |

GameMode'un öncelik artışlarını uygulayabilmesi için kurulumdan sonra oturumu kapatıp tekrar açın.

## İki GPU'lu dizüstü bilgisayarlar

ASUS ROG Zephyrus G14 gibi bazı oyun dizüstü bilgisayarlarında hem güç tasarruflu tümleşik bir GPU hem de oyunlar için ayrılmış bir GPU bulunur. Bunlarda, Omarchy menüsünde _Trigger > Hardware_ (`Super + Ctrl + H`) altında bir anahtar bulunur:

- _Switch to iGPU_ yalnızca tümleşik GPU'yu kullanır ve ayrılmış olanı kapalı tutar. Pil ömrü için olan budur.
- _Switch to dGPU_ ayrılmış GPU'nun oyunlar için mevcut olduğu hibrit moda geri döner.

Yalnızca içinde olmadığınız gösterilir. Onu seçmek sizden onay ister, ardından yeniden başlatır, çünkü değişiklik yalnızca yeni bir başlangıçta etkili olur. İlk seferde, geçişi yapan `supergfxctl` aracını da kurar.

Bir terminalden, `omarchy device gpu hybrid` aynısını yapar. Tek GPU'lu bir makinede, giriş menüde hiç bulunmaz.

## Xbox Controllers

Xbox kontrolcüleri sorunsuz çalışır. Birini USB kablosuyla takın veya Bluetooth üzerinden eşleştirin (`Super + Ctrl + B`).

Kablosuz bir kontrolcü eşleştirmeden sonra yanıp sönmeye devam ederse, varsa _Install > Gaming > Xbox Controllers_'ı çalıştırın, ardından kontrolcüyü unutun ve tekrar eşleştirin. Diğer Bluetooth cihazlarının da tekrar eşleştirilmesi gerekebilir.

Başka bir çekirdek kurduysanız veya Omarchy'nin çekirdeğini güncellemelerden geri tuttuysanız, _Install > Gaming > Xbox Controllers_ yalnızca [Secure Boot](49-security.md#secure-boot) kapalıyken çalışan Bluetooth desteği ekler. İmzalı sürücüye geçmek için yalnızca Omarchy'nin çekirdeğine geri dönün, güncellenmesine izin verin, ardından `omarchy install gaming xbox-controllers` çalıştırın.
