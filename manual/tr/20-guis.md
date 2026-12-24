# Masaüstü Uygulamaları

Bunlar, terminalde yapmayı tercih etmeyeceğiniz şeyler için Omarchy ile birlikte gelen grafik uygulamalardır. Çoğu Omarchy menüsünden başlar (`Super + Space`, ardından adı yazın) ve her gün kullanacaklarınızın kendi kısayolu vardır. Tarayıcıların [kendi bölümü](18-browsers.md) vardır, [web uygulamalarının](19-web-apps.md) ve [terminal uygulamalarının](29-tuis.md) da öyle.

## Dosyalar ve diskler

### Files

Files (Folio) grafik dosya yöneticisidir. `Super + Shift + F` onu açar ve `Super + Shift + Alt + F` terminalinizin bulunduğu dizinde açar, bu da sizi bir sürü tıklamadan kurtarır. `Ctrl + L` bir yol yazmanızı sağlar ve herhangi bir dosyada `Space` tuşuna basmak, dosyayı açmadan tam boyutta önizler.

![Files, seçili görselin önizlemesi ve ayrıntılarıyla birlikte Pictures klasörünü sütunlar halinde gösteriyor](images/guis-folio.webp)

Bir USB bellek veya SD kart takın ve otomatik olarak bağlanır, böylece kenar çubuğunda hemen görünür. Daha kapsamlı işler için — bir sürücüyü biçimlendirmek, SMART sağlığını denetlemek, bölümler oluşturmak — Omarchy menüsünden (`Super + Space`) _Disks_ uygulamasını başlatın. SMART, sürücünün kendi sağlık raporudur.

Şifreli bir sürücü takıldığında parolasını ister. Birinin kendi kendine kilidini açması için:

1. `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` ile ona bir anahtar dosyası ekleyin.
2. `lsblk -dno UUID /dev/sdX1` ile şifreli bölümün UUID değerini bulun.
3. Anahtar dosyasını yalnızca sizin okuyabileceğiniz şekilde (`chmod 600`) `~/.config/omarchy/drive-keys/<UUID>` konumuna koyun.

Bu anahtar dosyası eksikse veya reddedilirse, her zamanki gibi parola sorulur.

Çift tıklama mantıklı varsayılanları izler: resimler, videolar ve müzik Omaview içinde, PDF'ler Document Viewer içinde, Markdown Omawrite içinde ve düz metin düzenleyicinizde açılır; _Setup > Defaults > Editor_ altında başka bir tane seçmediğiniz sürece bu düzenleyici Plain olur.

#### Diğer bilgisayarlar, ağ paylaşımları ve telefonlar

[Tailscale](36-networking.md#tailscale) ağınızdaki makineler Files kenar çubuğunda kendiliğinden görünür ve SFTP üzerinden açılır. Kendi bilgisayarlarınıza ulaşmanın en kolay yolu budur.

Bir Windows paylaşımı veya NAS için önce terminalde tek bir komut gerekir. Omarchy bunları bağlamak için gereken her şeyle birlikte gelir, ancak Files içinde bunun için bir düğme yoktur:

```
gio mount smb://nas.local/photos
```

Paylaşım isterse bir kullanıcı adı ve parola sorar. Paylaşım daha sonra `/run/user/$UID/gvfs/` altında bir klasör olarak görünür; bunu Files içinde `Ctrl + L` tuşlarına basıp o yolu yazarak açabilir ve `Ctrl + P` ile sabitleyerek bir dahaki sefere tek tıklamayla ulaşabilirsiniz. NFS de `nfs://server/path` ile aynı şekilde çalışır. `gio mount -u smb://nas.local/photos` bağlantısını keser.

Bir Android telefon USB kablosu üzerinden aynı şekilde çalışır. Telefon, kablonun ne için kullanılacağını sorduğunda _File transfer_ seçeneğini ayarlayın, ardından adresini görmek için `gio mount -li` komutunu çalıştırın (adres `mtp://` ile başlar), bunu `gio mount` ile bağlayın ve depolama alanı aynı klasörde görünür.

iPhone'lar kablo üzerinden desteklenmez. Bunun yerine, aynı Wi-Fi üzerindeki herhangi bir telefonla çalışan ve hiç kablo gerektirmeyen [LocalSend](#localsend) uygulamasını kullanın.

#### Bir dosyayı farklı bir uygulamada açma

Tek bir dosyayı varsayılan dışında bir şeyde açmak için Files içinde dosyaya sağ tıklayın (veya `Alt + Enter` tuşlarına basın) ve başka bir uygulamayla açmayı seçin.

Tarayıcınız, terminaliniz ve düzenleyiciniz Omarchy menüsünde _Setup > Defaults_ altında seçilir ve her uygulama bu seçime uyar.

Diğer her türlü dosya için varsayılanı bir terminalden değiştirirsiniz. Diyelim ki PDF'lerin Document Viewer yerine Chrome içinde açılmasını istiyorsunuz:

1. Ne tür bir dosya olduğunu sorun: `xdg-mime query filetype ~/Documents/report.pdf` komutu `application/pdf` yanıtını verir.
2. Uygulamanın adını bulun: `ls /usr/share/applications ~/.local/share/applications` her uygulamayı bir `.desktop` dosyası olarak listeler ve Chrome'un dosyası `google-chrome.desktop` olur.
3. İkisini bir araya getirin: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` şu anda neyin ayarlandığını gösterir.

### Disktree

Sürücü dolduğunda ve onu neyin tükettiğine dair hiçbir fikriniz olmadığında, Omarchy menüsünden (`Super + Space`) [Disktree](https://github.com/tobi/disktree) uygulamasını başlatın. Ana dizininizin grafik bir ağaç haritasını gösterir. Daha büyük bloklar daha fazla yer kaplar; klavye veya fareyle dizinlerin içine girin, gitmesi gerekenleri işaretleyin ve herhangi bir şeyi kaldırmadan önce seçimlerinizi gözden geçirin. Tüm diski taramak için `disktree --disk` komutunu çalıştırın.

## Yazı ve ofis

### Plain

[Plain](https://github.com/omacom/plain), `Ctrl + S`, `Ctrl + Z` ve `Ctrl + F` gibi normal tuşlara sahip, yapılandırma dosyaları için Omarchy'nin kendi son derece basit metin düzenleyicisidir. Yeni kurulumlarda varsayılan düzenleyicidir, bu yüzden _Setup > Defaults > Editor_ altında başka bir tane seçmediğiniz sürece yapılandırma ve metin dosyalarını o açar.

![Plain, kenar çubuğunda bir dosya listesiyle bir Lua yapılandırma dosyasını düzenliyor](images/guis-plain.webp)

Plain uygulamasını `Super + Shift + N` ile veya Omarchy menüsü (`Super + Space`) üzerinden _Text Editor_ olarak başlatırsınız.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite), Omarchy'nin kendi son derece basit Markdown yazı uygulamasıdır. Kasalar yok, eklentiler yok, sadece siz ve kelimeler var.

Omawrite uygulamasını `Super + Shift + W` ile başlatırsınız.

### Obsidian

[Obsidian](https://obsidian.md/), depolama için basit Markdown dosyalarını kullanan, ücretsiz ve son derece genişletilebilir bir not alma uygulamasıdır.

Obsidian kişisel, ticari ve kâr amacı gütmeyen kullanım da dahil olmak üzere tüm amaçlar için ücretsizdir. Ayrıca iOS ve Android üzerindeki mobil uygulamalarla [eşitleme için ticari bir eklenti](https://obsidian.md/sync) sunar (bkz. [fiyatlandırma](https://obsidian.md/pricing)).

Obsidian uygulamasını `Super + Shift + O` ile başlatırsınız. Omarchy temanızı izlemesi için uygulama içinde _Appearance > Themes_ üzerinden Omarchy temasını seçin.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/), kelime işlemci, hesap tablosu, sunumlar, çizim uygulaması ve daha fazlasıyla eksiksiz bir ofis paketidir. Microsoft Office dosyalarıyla uyumludur, bu yüzden o Word belgelerini açabilmek için harika bir yoldur.

LibreOffice uygulamasını Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

### Hype

[Hype](https://github.com/omacom/hype), Omarchy'nin kendi sunum uygulamasıdır. Sunumunuz, görselleri ve videoları yanında bulunan tek bir Markdown dosyasıdır: her slaytı canlı bir önizlemenin altına yazın, slaytları sıraya sürükleyin, ardından tam ekran sunun veya PDF ve PowerPoint olarak dışa aktarın. Omarchy temanızı bile alır.

![Hype, solda slayt küçük resimleri ve önizlemenin altında slaytın Markdown içeriğiyle bir slaytı düzenliyor](images/guis-hype.webp)

Hype uygulamasını Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız. Her kısayolu görmek için içinde `?` tuşuna basın.

### Signed

[Signed](https://github.com/omacom/signed), Omarchy'nin PDF'leri imzalamak ve doldurmak için kendi yöntemidir. Kaydedilmiş imzanızı, metni ve bugünün tarihini bir sayfada herhangi bir yere koyun, ardından orijinalin yanına imzalı bir kopya kaydedin. Nasıl yapılacağı için bkz. [PDF'leri doldurma](21-filling-out-pdfs.md).

![Signed, tarihler ve bir imzayla doldurulmuş bir kira sözleşmesiyle](images/guis-signed.webp)

Signed uygulamasını Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız veya dosya yöneticisinden bir PDF'yi onunla açarsınız.

## Resimler, video ve müzik

### Omaview

[Omaview](https://github.com/omacom/omaview), Omarchy'nin kendi resim görüntüleyicisi ve medya oynatıcısıdır: fotoğraflarınız, videolarınız ve müziğiniz için tek bir pencere. Bir fotoğraf açın ve ok tuşları aynı klasördeki diğer dosyalar arasında adım adım ilerler, `N` ve `P` bunu her şey için yapar ve `Ctrl + M` tüm klasörü bir ızgara olarak gösterir. HEIC, AVIF ve JPEG XL fotoğrafları da gösterir ve uzun olan her şeyde kaldığınız yerden devam eder.

![Omaview, bir resim klasörünü küçük resimlerden oluşan bir ızgara olarak gösteriyor](images/guis-omaview.webp)

Tam ekran için `F`, bir resmi Omasnap içinde düzenlemek veya bir videoyu Omacut içinde kırpmak için `E`, bir resmi yazdırmak için `Ctrl + P` ve bir dosyayı Trash konumuna taşımak için `Delete` tuşuna basın (`Ctrl + Z` geri getirir). Her kısayolu görmek için içinde `?` tuşuna basın.

Omaview uygulamasını Omarchy menüsü (`Super + Space`) üzerinden _Media Viewer_ olarak başlatırsınız veya dosya yöneticisinde bir resme, videoya ya da şarkıya çift tıklarsınız.

### Omacut

[Omacut](https://github.com/omacom-io/omacut), Omarchy'nin kendi video kırpıcısıdır. Tek ihtiyacınız bir klibin başını ve sonunu kesmek olduğunda, tam bir video düzenleyiciyi açmaktan daha iyidir.

Omacut uygulamasını Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

### Monologue

[Monologue](https://github.com/omacom/monologue), Omarchy'nin kendi web kamerası kaydedicisidir. Kameranızı ve mikrofonunuzu bir kez seçin, ardından kaydetmek için `Space` tuşuna basın ve aynı çekimi duraklatıp sürdürmek için tekrar basın. Her zaman kameranızın en yüksek çözünürlüğünde kaydeder ve başlamadan önce seviyelerinizi denetleyebilmeniz için canlı bir mikrofon ölçeri sunar.

Çekimi durdurun ve hemen yerleşik bir düzenleyicide açılır. Bir klibi bölmek için çift tıklayın, her parçayı kırpmak için tutamaçları sürükleyin ve istemediğiniz kısımları kaldırın. Ardından MP4 olarak kaydedin. Orijinal kaydınız siz atana kadar saklanır, böylece her zaman geri gelip farklı şekilde kesebilirsiniz.

Monologue uygulamasını Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

### Fantasi

[Fantasi](https://github.com/omacom/fantasi), Omarchy'nin [yerel modelleriyle](32-ai.md#local-models) kendi makinenizde resimler, video klipler ve şarkılar yapar. Bir resim tarif edin ve belirmesini izleyin, ardından neyin değişmesi gerektiğini söyleyerek değiştirin.

![Fantasi, kenarda daha önceki sonuçlarla oluşturulmuş bir görseli gösteriyor](images/guis-fantasi.webp)

Fantasi uygulamasını Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes), seçtiğiniz türde sonsuz müzik çalar; müzik, yerel müzik modeli tarafından kendi makinenizde yapılır.

![Flowtunes, bir dalga biçimi ve oynatma kontrolleriyle lo-fi bir şarkı çalıyor](images/guis-flowtunes.webp)

Flowtunes uygulamasını Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

## Paylaşım ve mesajlaşma

### LocalSend

[LocalSend](https://localsend.org/), Apple'ın AirDrop uygulaması gibi, aynı ağda uygulamayı çalıştıran diğer cihazlara dosya göndermenizi sağlar. Ancak platformlar arası çalışır, bu yüzden Windows, macOS, Android, iOS ve elbette Linux ile karşılıklı dosya gönderebilirsiniz.

Share menüsünü `Super + Ctrl + S` ile veya Omarchy menüsünde _Trigger > Share_ altında açabilirsiniz. Size dört seçenek sunar:

- **Clipboard**, kopyaladığınız her şeyi bir metin dosyası olarak gönderir. Kendinize e-posta göndermeden telefonunuza bir bağlantı veya kod parçacığı aktarmak için harikadır.
- **File**, aynı anda birkaç tane seçebileceğiniz bir dosya seçici açar.
- **Folder**, tüm bir dizini gönderir.
- **Receive**, başka bir cihazın size bir şey gönderebilmesi için LocalSend'in kendisini açar.

Aynı şey terminalden `omarchy share clipboard`, `omarchy share file [path]` ve `omarchy share folder [path]` ile de çalışır. Yolu belirtmezseniz seçiciyi alırsınız.

Doğrudan dosya yöneticisinden de gönderebilirsiniz: Files içinde herhangi bir seçime sağ tıklayın ve LocalSend ile paylaşın.

Omarchy'nin güvenlik duvarı LocalSend bağlantı noktası dışında varsayılan olarak kapalıdır, bu yüzden bu özellik yeni bir kurulumda kutudan çıktığı gibi çalışır. Bkz. [güvenlik](49-security.md).

### Signal

[Signal](https://signal.org/), uçtan uca şifreli mesajlaşmanın öncüsüdür ve büyük teknoloji holdinglerinden biri üzerinden gitmeyi tercih etmeyen herkes için harika bir iletişim seçeneğidir.

Signal uygulamasını `Super + Shift + G` ile başlatırsınız. Temel kurulumun bir parçası değildir, bu yüzden bu tuşlara ilk bastığınızda Omarchy size onu kurmayı önerecektir (Omarchy menüsünde _Install > Service_ altında da bulunur).

## Yardımcı programlar ve oyunlar

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc), kayan bir pencerede açılan, Omarchy'nin kendi hesap makinesidir.

Omacalc uygulamasını `Super + Shift + Q` ile başlatırsınız (veya klavyenizde varsa hesap makinesi tuşuyla).

### Aether

[Aether](https://github.com/bjarneo/aether), bir arka plan görselinden renkler çıkarabilen ve bunları eksiksiz, uyumlu bir temaya dönüştürebilen bir tema uygulamasıdır. [Kendi temanızı yapmanın](43-making-your-own-theme.md) en kolay yoludur.

Aether uygulamasını Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

### Game Vibes

Omarchy menüsündeki (`Super + Space`) Game Vibes, Omarchy'nin küçük oyunlarının bulunduğu yerdir. Her biri temanızı izleyen tek bir web sayfasıdır:

![Cards seçili ve sağda daha fazla oyun bulunan Game Vibes başlatıcısı](images/guis-game-vibes.webp)

- **Checkmate**, bir arkadaşa veya yerleşik rakibe karşı oynanan bir 3D satranç oyunudur.
- **Cards**, Klondike solitaire oyunudur.
- **Death Wish**, sivri uçlar ve testerelerle dolu on odadan oluşan, piksel duyarlıklı bir platform oyunudur.
- **Neon Swarm**, bir arcade nişancı oyunudur.

Game Vibes tam ekran açılır: `Super + F` onu bir pencere yapar ve `Super + W` kapatır.

| Tuş | İşlev |
| --- | --- |
| Oklar ve `Return` | Bir oyun seçin |
| Bir oyunun başlık ekranında `Esc` veya duraklatıldığında `Q` | Listeye geri dönün |
| Listedeyken `N` | [ajanınızla](32-ai.md) yeni bir oyun başlatın |
| Listedeyken `T` | Başlatıcının temasını değiştirin: Cracktro, Synthwave, Arcade veya Terminal |
| Bir oyunda `V` | Yanında ajan sohbetiyle açın ve üzerinde canlı çalışmaya devam edin |

Bir ajanla yaptığınız oyunlar da burada görünür: ajanlar panelinde _Make something cool > Game_ seçeneğini seçin ve bir oyun tarif edin veya üzerinde çalışmaya devam etmek için Game Vibes içinde zaten bulunan bir oyunu adlandırın. Ajan oyunu, değiştirmeniz için sizin olduğu `~/Games/vibes` içine kopyalar ve işi bittiğinde açar. Bu kopyayı kendiniz `omarchy games vibes copy <game>` ile yapabilirsiniz.

Başka birinin paylaştığı bir oyun tema gibi kurulur: _Install > Gaming > Game Vibes_ seçeneğini seçin ve git adresini yapıştırın veya `omarchy games vibes install <git-repo-url>` komutunu çalıştırın. _Remove > Gaming_ bir oyunu tekrar çıkarır ve _Update > Game Vibes Games_ yeni sürümleri getirir. Oyunlar Omarchy ile birlikte gelen three.js kopyasını kullanır, bu yüzden bağlantı olmadan oynanırlar.
