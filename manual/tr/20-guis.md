# Masaüstü Uygulamaları

Bunlar, terminalde yapmak istemeyeceğiniz şeyler için Omarchy ile gelen grafik uygulamalardır. Çoğu Omarchy menüsünden (`Super + Space`, sonra adını yazın) başlar ve her gün kullanacaklarınızın da kendi kısayolu vardır. Tarayıcıların [kendi bölümü](18-browsers.md) vardır, [web uygulamalarının](19-web-apps.md) ve [terminal uygulamalarının](29-tuis.md) da öyle.

## Dosyalar ve diskler

### Files

Files (Folio) grafik dosya yöneticisidir. `Super + Shift + F` onu açar ve `Super + Shift + Alt + F` onu terminalinizin bulunduğu dizinde açar, bu da bir sürü tıklamadan kurtarır. `Ctrl + L` bir yol yazmanızı sağlar ve herhangi bir dosyada `Space` tuşuna basmak, onu açmadan tam boyutta önizler.

![Files, Resimler klasörünü sütunlar halinde, seçili görselin önizlemesi ve ayrıntılarıyla gösterirken](images/guis-folio.webp)

Bir USB bellek ya da SD kart takın, otomatik olarak bağlanır, böylece kenar çubuğunda beliriverir. Daha karmaşık işler için — bir sürücüyü biçimlendirmek, SMART sağlığını kontrol etmek, bölümler oluşturmak — Omarchy menüsünden (`Super + Space`) _Disks_ uygulamasını başlatın. SMART, sürücünün kendi sağlık raporudur.

Şifreli bir sürücü takıldığında parolasını sorar. Bir sürücünün kendi kendine kilidini açması için:

1. `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` ile ona bir anahtar dosyası ekleyin.
2. `lsblk -dno UUID /dev/sdX1` ile şifreli bölümün UUID değerini bulun.
3. Anahtar dosyasını `~/.config/omarchy/drive-keys/<UUID>` konumuna koyun, yalnızca sizin okuyabileceğiniz şekilde (`chmod 600`).

O anahtar dosyası eksikse ya da reddedilirse, her zamanki gibi parola sorulur.

Çift tıklama mantıklı varsayılanları izler: resimler, videolar ve müzikler Omaview'da, PDF'ler Document Viewer'da, Markdown Omawrite'ta ve düz metin düzenleyicinizde açılır; _Setup > Defaults > Editor_ altında başka birini seçmediyseniz bu düzenleyici Plain olur.

#### Diğer bilgisayarlar, ağ paylaşımları ve telefonlar

[Tailscale](36-networking.md#tailscale) ağınızdaki makineler Files kenar çubuğunda kendiliğinden belirir ve SFTP üzerinden açılır. Kendi bilgisayarlarınıza ulaşmanın en kolay yolu budur.

Bir Windows paylaşımı ya da NAS için önce terminalde tek bir komut gerekir. Omarchy, bunları bağlamak için gerekenlerle birlikte gelir ama Files'ta bunun için bir düğme yoktur:

```
gio mount smb://nas.local/photos
```

Paylaşım isterse kullanıcı adı ve parola sorar. Paylaşım daha sonra `/run/user/$UID/gvfs/` altında bir klasör olarak belirir; bunu Files'ta `Ctrl + L` tuşlarına basıp o yolu yazarak açabilir ve `Ctrl + P` ile sabitleyerek bir dahaki sefere tek tıklamayla ulaşabilirsiniz. NFS de `nfs://server/path` ile aynı şekilde çalışır. `gio mount -u smb://nas.local/photos` bağlantıyı keser.

Bir Android telefon da USB kablosuyla aynı şekilde çalışır. Telefon kablonun ne için olduğunu sorduğunda _File transfer_ seçeneğini ayarlayın, sonra adresini görmek için `gio mount -li` çalıştırın (adres `mtp://` ile başlar), onu `gio mount` ile bağlayın ve depolaması aynı klasörde belirir.

iPhone'lar kabloyla desteklenmez. Bunun yerine [LocalSend](#localsend) kullanın; aynı Wi-Fi ağındaki her telefonla çalışır ve hiç kablo gerektirmez.

#### Bir dosyayı farklı bir uygulamada açma

Bir dosyayı varsayılan dışında bir şeyde açmak için Files'ta ona sağ tıklayın (ya da `Alt + Enter` tuşlarına basın) ve başka bir uygulamayla açmayı seçin.

Tarayıcınız, terminaliniz ve düzenleyiciniz Omarchy menüsünde _Setup > Defaults_ altında seçilir ve her uygulama bu seçime uyar.

Başka türden herhangi bir dosya için varsayılanı terminalden değiştirirsiniz. Diyelim PDF'lerin Document Viewer yerine Chrome'da açılmasını istiyorsunuz:

1. Ne tür bir dosya olduğunu sorun: `xdg-mime query filetype ~/Documents/report.pdf` komutu `application/pdf` yanıtını verir.
2. Uygulamanın adını bulun: `ls /usr/share/applications ~/.local/share/applications` her uygulamayı bir `.desktop` dosyası olarak listeler ve Chrome'un dosyası `google-chrome.desktop` olur.
3. İkisini bir araya getirin: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` şu anda neyin ayarlı olduğunu gösterir.

### Disktree

Sürücü dolduğunda ve neyin onu yediğine dair hiçbir fikriniz olmadığında, Omarchy menüsünden (`Super + Space`) [Disktree](https://github.com/tobi/disktree) uygulamasını başlatın. Ana dizininizin grafik ağaç haritasını gösterir. Daha büyük bloklar daha fazla yer kaplar; klavye ya da fareyle dizinlerin içine girin, gidecekleri işaretleyin ve bir şey kaldırmadan önce seçimlerinizi gözden geçirin. Tüm diski taramak için `disktree --disk` çalıştırın.

## Yazı ve ofis

### Plain

[Plain](https://github.com/omacom/plain), Omarchy'nin yapılandırma dosyaları için kendi son derece sade metin düzenleyicisidir ve `Ctrl + S`, `Ctrl + Z` ve `Ctrl + F` gibi alışıldık tuşları vardır. Yeni kurulumlarda varsayılan düzenleyicidir, yani _Setup > Defaults > Editor_ altında başka birini seçmediyseniz yapılandırma ve metin dosyalarını o açar.

![Plain, kenar çubuğunda dosya listesiyle bir Lua yapılandırma dosyasını düzenlerken](images/guis-plain.webp)

Plain'i `Super + Shift + N` ile ya da Omarchy menüsünden (`Super + Space`) _Text Editor_ olarak başlatırsınız.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite), Omarchy'nin kendi son derece sade Markdown yazma uygulamasıdır. Kasa yok, eklenti yok, sadece siz ve sözcükler var.

Omawrite'ı `Super + Shift + W` ile başlatırsınız.

### Obsidian

[Obsidian](https://obsidian.md/), depolama için basit Markdown dosyaları kullanan, ücretsiz ve son derece genişletilebilir bir not alma uygulamasıdır.

Obsidian kişisel, ticari ve kâr amacı gütmeyen kullanım dahil her amaç için ücretsizdir. Ayrıca iOS ve Android mobil uygulamalarıyla [senkronizasyon için ticari bir eklenti](https://obsidian.md/sync) sunar (bkz. [fiyatlandırma](https://obsidian.md/pricing)).

Obsidian'ı `Super + Shift + O` ile başlatırsınız. Omarchy temanızı izlemesini sağlamak için uygulama içinde _Appearance > Themes_ üzerinden Omarchy temasını seçin.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/), kelime işlemci, elektronik tablo, sunumlar, çizim uygulaması ve daha fazlasını içeren eksiksiz bir ofis paketidir. Microsoft Office dosyalarıyla uyumludur, yani o Word belgelerini açabilmenin harika bir yoludur.

LibreOffice'i Omarchy menüsünden (`Super + Space`) başlatırsınız.

### Hype

[Hype](https://github.com/omacom/hype), Omarchy'nin kendi sunum uygulamasıdır. Sunumunuz, görselleri ve videoları yanında duran tek bir Markdown dosyasıdır: her slaytı canlı önizlemenin altında yazın, slaytları sürükleyerek sıralayın, sonra tam ekran sunun ya da PDF ve PowerPoint olarak dışa aktarın. Omarchy temanızı bile algılar.

![Hype, solda slayt küçük resimleri ve önizlemenin altında slaytın Markdown içeriğiyle bir slaytı düzenlerken](images/guis-hype.webp)

Hype'ı Omarchy menüsünden (`Super + Space`) başlatırsınız. Her kısayolu görmek için içinde `?` tuşuna basın.

### Signed

[Signed](https://github.com/omacom/signed), Omarchy'nin PDF'leri imzalama ve doldurma yöntemidir. Kayıtlı imzanızı, metni ve bugünün tarihini sayfada istediğiniz yere koyun, sonra imzalı bir kopyayı orijinalin yanına kaydedin. Nasıl yapılacağı için bkz. [PDF'leri doldurma](21-filling-out-pdfs.md).

![Signed, tarihler ve bir imzayla doldurulmuş bir kira sözleşmesiyle](images/guis-signed.webp)

Signed'ı Omarchy menüsünden (`Super + Space`) başlatırsınız ya da dosya yöneticisinden bir PDF'yi onunla açarsınız.

## Resimler, video ve müzik

### Omaview

[Omaview](https://github.com/omacom/omaview), Omarchy'nin kendi resim görüntüleyicisi ve medya oynatıcısıdır: fotoğraflarınız, videolarınız ve müziğiniz için tek pencere. Bir fotoğraf açın ve ok tuşları klasörünün geri kalanında adım adım gezsin, `N` ve `P` bunu her şey için yapar ve `Ctrl + M` tüm klasörü ızgara olarak gösterir. HEIC, AVIF ve JPEG XL fotoğrafları da gösterir ve uzun olan her şeyde kaldığınız yerden devam eder.

![Omaview, bir resim klasörünü küçük resimlerden oluşan bir ızgara olarak gösterirken](images/guis-omaview.webp)

Tam ekran için `F` tuşuna, bir resmi Omasnap'te düzenlemek ya da bir videoyu Omacut'ta kırpmak için `E` tuşuna, bir resmi yazdırmak için `Ctrl + P` tuşuna ve bir dosyayı Trash'e taşımak için `Delete` tuşuna basın (`Ctrl + Z` onu geri getirir). Her kısayolu görmek için içinde `?` tuşuna basın.

Omaview'u Omarchy menüsünden (`Super + Space`) _Media Viewer_ olarak başlatırsınız ya da dosya yöneticisinde bir resme, videoya veya şarkıya çift tıklamanız yeter.

### Omacut

[Omacut](https://github.com/omacom-io/omacut), Omarchy'nin kendi video kırpıcısıdır. Tek ihtiyacınız bir klibin başını ve sonunu kesmek olduğunda, tam teşekküllü bir video düzenleyiciyi açmaktan iyidir.

Omacut'ı Omarchy menüsünden (`Super + Space`) başlatırsınız.

### Monologue

[Monologue](https://github.com/omacom/monologue), Omarchy'nin kendi web kamerası kaydedicisidir. Kameranızı ve mikrofonunuzu bir kez seçin, sonra kaydetmek için `Space` tuşuna basın ve aynı çekimi duraklatıp sürdürmek için yine aynı tuşa basın. Her zaman kameranızın en yüksek çözünürlüğünde kaydeder ve başlamadan önce seviyelerinizi kontrol edebilmeniz için canlı bir mikrofon göstergesi vardır.

Çekimi durdurun, hemen yerleşik bir düzenleyicide açılır. Bir klibi bölmek için çift tıklayın, her parçayı kırpmak için tutamaçları sürükleyin ve istemediğiniz kısımları kaldırın. Sonra MP4 olarak kaydedin. Orijinal kaydınız siz atana kadar saklanır, yani her zaman geri gelip onu farklı şekilde kesebilirsiniz.

Monologue'u Omarchy menüsünden (`Super + Space`) başlatırsınız.

### Fantasi

[Fantasi](https://github.com/omacom/fantasi), Omarchy'nin [yerel modelleriyle](32-ai.md#local-models) kendi makinenizde resimler, video klipler ve şarkılar yapar. Bir resmi tarif edin ve belirmesini izleyin, sonra neyin değişmesi gerektiğini söyleyerek onu değiştirin.

![Fantasi, kenarda önceki sonuçlarla oluşturulmuş bir görseli gösterirken](images/guis-fantasi.webp)

Fantasi'yi Omarchy menüsünden (`Super + Space`) başlatırsınız.

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes), seçtiğiniz türde sonsuz müzik çalar; müzik, yerel müzik modeli tarafından kendi makinenizde yapılır.

![Flowtunes, dalga biçimi ve oynatma denetimleriyle bir lo-fi parça çalarken](images/guis-flowtunes.webp)

Flowtunes'u Omarchy menüsünden (`Super + Space`) başlatırsınız.

## Paylaşım ve mesajlaşma

### LocalSend

[LocalSend](https://localsend.org/), Apple'ın AirDrop'u gibi, uygulamayı çalıştıran aynı ağdaki diğer cihazlara dosya göndermenizi sağlar. Ama platformlar arasıdır, yani Windows, macOS, Android, iOS ve elbette Linux'a dosya gönderebilir ve onlardan alabilirsiniz.

Paylaşım menüsünü `Super + Ctrl + S` ile ya da Omarchy menüsünde _Trigger > Share_ altında açabilirsiniz. Size dört seçenek sunar:

- **Clipboard** kopyaladığınız her şeyi bir metin dosyası olarak gönderir. Kendinize e-posta göndermeden telefonunuza bir bağlantı ya da bir parça aktarmanız için harikadır.
- **File** aynı anda birkaç tane seçebileceğiniz bir dosya seçici açar.
- **Folder** tüm bir dizini gönderir.
- **Receive** başka bir cihazın size bir şey gönderebilmesi için LocalSend'in kendisini açar.

Aynı şey terminalden `omarchy share clipboard`, `omarchy share file [path]` ve `omarchy share folder [path]` ile de çalışır. Yolu yazmazsanız seçiciyi alırsınız.

Dosya yöneticisinden de doğrudan gönderebilirsiniz: Files'ta herhangi bir seçime sağ tıklayın ve LocalSend ile paylaşın.

Omarchy'nin güvenlik duvarı, LocalSend'in bağlantı noktası dışında varsayılan olarak kapalıdır, yani bu, yeni bir kurulumda kutudan çıktığı gibi çalışır. Bkz. [güvenlik](49-security.md).

### Signal

[Signal](https://signal.org/), uçtan uca şifreli mesajlaşmanın öncüsüdür ve büyük teknoloji topluluklarından birinden geçmemeyi tercih eden herkes için harika bir iletişim seçeneğidir.

Signal'i `Super + Shift + G` ile başlatırsınız. Temel kurulumun parçası değildir, yani o tuşlara ilk bastığınızda Omarchy sizin için kurmayı teklif eder (ayrıca Omarchy menüsünde _Install > Service_ altındadır).

## Yardımcı araçlar ve oyunlar

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc), yüzen bir pencerede açılan, Omarchy'nin kendi hesap makinesidir.

Omacalc'ı `Super + Shift + Q` ile başlatırsınız (ya da klavyenizde varsa hesap makinesi tuşuyla).

### Aether

[Aether](https://github.com/bjarneo/aether), bir arka plan görselinden renkler çıkarıp onları eksiksiz, tutarlı bir temaya dönüştürebilen bir tema uygulamasıdır. [Kendi temanızı yapmanın](43-making-your-own-theme.md) en kolay yoludur.

Aether'ı Omarchy menüsünden (`Super + Space`) başlatırsınız.

### Game Vibes

Omarchy menüsündeki (`Super + Space`) Game Vibes, Omarchy'nin küçük oyunlarının yaşadığı yerdir. Her biri temanızı izleyen tek bir web sayfasıdır:

![Game Vibes başlatıcısı, Cards seçili ve sağda daha fazla oyunla](images/guis-game-vibes.webp)

- **Checkmate**, bir arkadaşınıza ya da yerleşik rakibe karşı bir 3D satranç oyunudur.
- **Cards**, Klondike solitaire'dir.
- **Death Wish**, dikenler ve testerelerle dolu on odadan oluşan, piksel hassasiyetinde bir platform oyunudur.
- **Neon Swarm**, bir arcade nişancı oyunudur.

Game Vibes tam ekran açılır: `Super + F` onu bir pencere yapar ve `Super + W` kapatır.

| Tuş | İşlev |
| --- | --- |
| Ok tuşları ve `Return` | Bir oyun seçin |
| Bir oyunun başlık ekranında `Esc` ya da duraklatılmışken `Q` | Listeye geri dönün |
| Listede `N` | [ajanınızla](32-ai.md) yeni bir oyun başlatın |
| Listede `T` | Başlatıcının temasını değiştirin: Cracktro, Synthwave, Arcade ya da Terminal |
| Bir oyunda `V` | Onu yanında ajan sohbetiyle açın ve üzerinde canlı çalışmaya devam edin |

Bir ajanla yaptığınız oyunlar da burada görünür: ajanlar panelinde _Vibe Studios > Game_ seçeneğini seçin ve bir oyun tarif edin ya da üzerinde çalışmaya devam etmek için Game Vibes'ta zaten bulunan bir oyunun adını verin. Ajan onu `~/Games/vibes` içine kopyalar, orada değiştirmek sizindir ve bitince açar. O kopyayı kendiniz `omarchy games vibes copy <game>` ile yapabilirsiniz.

Başkasının paylaştığı bir oyun bir tema gibi kurulur: _Install > Gaming > Game Vibes_ seçeneğini seçin ve git adresini yapıştırın ya da `omarchy games vibes install <git-repo-url>` çalıştırın. _Remove > Gaming_ bir oyunu tekrar kaldırır ve _Update > Game Vibes Games_ yeni sürümleri getirir. Oyunlar Omarchy ile gelen three.js kopyasını kullanır, yani bağlantı olmadan oynanırlar.
