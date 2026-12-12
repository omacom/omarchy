# Masaüstü Uygulamaları

Bunlar, terminalde yapmak istemeyeceğiniz şeyler için Omarchy ile gelen grafik uygulamalardır. Çoğu Omarchy menüsünden (`Super + Space`, ardından adı yazın) başlar ve her gün kullanacaklarınızın kendi kısayol tuşu vardır. Tarayıcıların [kendi bölümü](18-browsers.md) vardır; [web uygulamalarının](19-web-apps.md) ve [terminal uygulamalarının](29-tuis.md) da öyle.

## Dosyalar ve diskler

### Files

Files (Folio) grafik dosya yöneticisidir. `Super + Shift + F` onu açar ve `Super + Shift + Alt + F` onu terminalinizin bulunduğu dizinde açar, bu da bir sürü tıklamadan kurtarır. `Ctrl + L` bir yol yazmanızı sağlar ve herhangi bir dosyada `Space` tuşuna basmak, dosyayı açmadan tam boyutta önizler.

![Files, sütunlar halinde Pictures klasörünü, seçili görüntünün önizlemesi ve ayrıntılarıyla gösteriyor](images/guis-folio.webp)

Bir USB bellek veya SD kart takın, otomatik olarak bağlanır, böylece kenar çubuğunda beliriverir. Daha karmaşık işler için — bir sürücüyü biçimlendirmek, SMART sağlığını kontrol etmek, bölümler oluşturmak — Omarchy menüsünden (`Super + Space`) _Disks_ uygulamasını başlatın. SMART, sürücünün kendi sağlık raporudur.

Şifreli bir sürücü takıldığında parolasını sorar. Kendi kendine kilidinin açılmasını sağlamak için:

1. `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` ile ona bir anahtar dosyası ekleyin.
2. `lsblk -dno UUID /dev/sdX1` ile şifreli bölümün UUID değerini bulun.
3. Anahtar dosyasını, yalnızca sizin okuyabileceğiniz şekilde (`chmod 600`) `~/.config/omarchy/drive-keys/<UUID>` konumuna koyun.

O anahtar dosyası eksikse veya reddedilirse, her zamanki gibi parola sorulur.

Çift tıklama mantıklı varsayılanları izler: resimler, videolar ve müzikler Omaview'da, PDF'ler Document Viewer'da, Markdown Omawrite'ta ve düz metin düzenleyicinizde açılır; _Setup > Defaults > Editor_ altında başka bir tane seçmediğiniz sürece bu Plain'dir.

#### Diğer bilgisayarlar, ağ paylaşımları ve telefonlar

[Tailscale](36-networking.md#tailscale) ağınızdaki makineler Files'ın kenar çubuğunda kendiliğinden görünür ve SFTP üzerinden açılır. Kendi bilgisayarlarınıza ulaşmanın en kolay yolu budur.

Bir Windows paylaşımı veya bir NAS için önce terminalde tek bir komut gerekir. Omarchy bunları bağlamak için gerekenlerle birlikte gelir, ancak Files'da bunun için bir düğme yoktur:

```
gio mount smb://nas.local/photos
```

Paylaşım isterse bir kullanıcı adı ve parola sorar. Paylaşım daha sonra `/run/user/$UID/gvfs/` altında bir klasör olarak görünür; `Ctrl + L` tuşlarına basıp o yolu yazarak Files'da açabilir ve `Ctrl + P` ile sabitleyebilirsiniz, böylece bir dahaki sefere tek tıkla ulaşırsınız. NFS de `nfs://server/path` ile aynı şekilde çalışır. `gio mount -u smb://nas.local/photos` bağlantısını keser.

Bir Android telefon da bir USB kablosu üzerinden aynı şekilde çalışır. Telefon, kablonun ne için olduğunu sorduğunda _File transfer_ ayarını yapın, ardından adresini görmek için `gio mount -li` çalıştırın (`mtp://` ile başlar), `gio mount` ile bağlayın ve depolaması aynı klasörde görünür.

iPhone'lar kablo üzerinden desteklenmez. Bunun yerine aynı Wi-Fi üzerindeki herhangi bir telefonla çalışan ve hiç kablo gerektirmeyen [LocalSend](#localsend) uygulamasını kullanın.

#### Bir dosyayı farklı bir uygulamada açma

Bir dosyayı varsayılan dışında bir şeyde açmak için Files'da ona sağ tıklayın (veya `Alt + Enter` tuşlarına basın) ve başka bir uygulamayla açmayı seçin.

Tarayıcınız, terminaliniz ve düzenleyiciniz Omarchy menüsünde _Setup > Defaults_ altında seçilir ve her uygulama bu seçimi izler.

Başka türden herhangi bir dosya için varsayılanı terminalden değiştirirsiniz. PDF'lerin Document Viewer yerine Chrome'da açılmasını istediğinizi varsayalım:

1. Ne tür bir dosya olduğunu sorun: `xdg-mime query filetype ~/Documents/report.pdf` komutu `application/pdf` yanıtını verir.
2. Uygulamanın adını bulun: `ls /usr/share/applications ~/.local/share/applications` her uygulamayı bir `.desktop` dosyası olarak listeler ve Chrome'un dosyası `google-chrome.desktop` dosyasıdır.
3. İkisini bir araya getirin: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` şu anda neyin ayarlı olduğunu gösterir.

### Disktree

Sürücü dolduğunda ve onu neyin yediğine dair hiçbir fikriniz olmadığında, Omarchy menüsünden (`Super + Space`) [Disktree](https://github.com/tobi/disktree) uygulamasını başlatın. Ev dizininizin grafik ağaç haritasını gösterir. Daha büyük bloklar daha fazla yer kaplar; klavye veya fareyle dizinlere girin, gitmesi gerekenleri işaretleyin ve bir şey kaldırmadan önce seçimlerinizi gözden geçirin. Tüm diski taramak için `disktree --disk` çalıştırın.

## Yazı yazma ve ofis

### Plain

[Plain](https://github.com/omacom/plain), `Ctrl + S`, `Ctrl + Z` ve `Ctrl + F` gibi normal tuşları olan, yapılandırma dosyaları için Omarchy'nin kendi son derece basit metin düzenleyicisidir. Yeni kurulumlarda varsayılan düzenleyicidir, dolayısıyla _Setup > Defaults > Editor_ altında başka bir tane seçmediğiniz sürece yapılandırma ve metin dosyalarını açan şey budur.

![Plain, kenar çubuğunda bir dosya listesiyle bir Lua yapılandırma dosyasını düzenliyor](images/guis-plain.webp)

Plain'i `Super + Shift + N` ile veya Omarchy menüsü (`Super + Space`) aracılığıyla _Text Editor_ olarak başlatırsınız.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite), Omarchy'nin kendi son derece basit Markdown yazma uygulamasıdır. Kasalar yok, eklentiler yok, sadece siz ve sözcükler var.

Omawrite'ı `Super + Shift + W` ile başlatırsınız.

### Obsidian

[Obsidian](https://obsidian.md/), depolama için basit Markdown dosyalarını kullanan, ücretsiz ve son derece genişletilebilir bir not alma uygulamasıdır.

Obsidian kişisel, ticari ve kâr amacı gütmeyen kullanım da dahil olmak üzere tüm amaçlar için ücretsizdir. Ayrıca iOS ve Android'deki mobil uygulamalarla senkronizasyon için [ticari bir eklenti](https://obsidian.md/sync) de sunar (bkz. [fiyatlandırma](https://obsidian.md/pricing)).

Obsidian'ı `Super + Shift + O` ile başlatırsınız. Omarchy temanızı izlemesini sağlamak için uygulama içinde _Appearance > Themes_ aracılığıyla Omarchy temasını seçin.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/), kelime işlemci, hesap tablosu, sunumlar, çizim uygulaması ve daha fazlasını içeren eksiksiz bir ofis paketidir. Microsoft Office dosyalarıyla uyumludur, bu nedenle bu, o Word belgelerini açabilmenin harika bir yoludur.

LibreOffice'i Omarchy menüsü (`Super + Space`) aracılığıyla başlatırsınız.

### Hype

[Hype](https://github.com/omacom/hype), Omarchy'nin kendi sunum uygulamasıdır. Sunum desteniz, resimleri ve videoları yanında olan tek bir Markdown dosyasıdır: her slaytı canlı bir önizlemenin altına yazın, slaytları sıraya sürükleyin, ardından tam ekran sunun veya PDF ve PowerPoint olarak dışa aktarın. Omarchy temanızı bile alır.

![Hype, solda slayt küçük resimleri ve önizlemenin altında slaytın Markdown içeriğiyle bir slaytı düzenliyor](images/guis-hype.webp)

Hype'ı Omarchy menüsü (`Super + Space`) aracılığıyla başlatırsınız. Her kısayol tuşunu görmek için içinde `?` tuşuna basın.

### Signed

[Signed](https://github.com/omacom/signed), Omarchy'nin PDF'leri imzalama ve doldurma yöntemidir. Kaydedilmiş imzanızı, metninizi ve bugünün tarihini bir sayfanın herhangi bir yerine koyun, ardından imzalanmış bir kopyayı orijinalin yanına kaydedin. Nasıl yapılacağını görmek için [PDF'leri Doldurma](21-filling-out-pdfs.md) bölümüne bakın.

![Signed içinde tarihler ve bir imzayla doldurulmuş bir kira sözleşmesi](images/guis-signed.webp)

Signed'ı Omarchy menüsü (`Super + Space`) aracılığıyla başlatırsınız veya dosya yöneticisinden onunla bir PDF açarsınız.

## Resimler, video ve müzik

### Omaview

[Omaview](https://github.com/omacom/omaview), Omarchy'nin kendi resim görüntüleyicisi ve medya oynatıcısıdır: fotoğraflarınız, videolarınız ve müziğiniz için tek bir pencere. Bir fotoğraf açın, ok tuşları klasörünün geri kalanında adım adım ilerler; `N` ve `P` bunu her şey için yapar ve `Ctrl + M` tüm klasörü bir ızgara olarak gösterir. HEIC, AVIF ve JPEG XL fotoğraflarını da gösterir ve uzun olan her şeyde kaldığınız yerden devam eder.

![Omaview, bir resim klasörünü küçük resimlerden oluşan bir ızgara olarak gösteriyor](images/guis-omaview.webp)

Tam ekran için `F`, bir resmi Omasnap'te düzenlemek veya bir videoyu Omacut'ta kırpmak için `E`, bir resmi yazdırmak için `Ctrl + P` ve bir dosyayı Trash'e taşımak için `Delete` tuşuna basın (`Ctrl + Z` geri getirir). Her kısayol tuşunu görmek için içinde `?` tuşuna basın.

Omaview'u Omarchy menüsü (`Super + Space`) aracılığıyla _Media Viewer_ olarak başlatırsınız veya dosya yöneticisinde bir resme, videoya veya şarkıya çift tıklarsınız.

### Omacut

[Omacut](https://github.com/omacom-io/omacut), Omarchy'nin kendi video kırpıcısıdır. Tek ihtiyacınız bir klibin başını ve sonunu kesmek olduğunda, tam bir video düzenleyiciyi çalıştırmaktan daha iyidir.

Omacut'ı Omarchy menüsü (`Super + Space`) aracılığıyla başlatırsınız.

### Monologue

[Monologue](https://github.com/omacom/monologue), Omarchy'nin kendi webcam kaydedicisidir. Kameranızı ve mikrofonunuzu bir kez seçin, ardından kaydetmek için `Space` tuşuna basın ve aynı çekimi duraklatıp devam ettirmek için tekrar basın. Her zaman kameranızın en yüksek çözünürlüğünde kaydeder ve başlamadan önce seviyelerinizi kontrol edebilmeniz için canlı bir mikrofon ölçeri vardır.

Çekimi durdurun, hemen yerleşik bir düzenleyicide açılır. Bir klibi bölmek için çift tıklayın, her parçayı kırpmak için tutamaçları sürükleyin ve istemediğiniz kısımları kaldırın. Ardından MP4 olarak kaydedin. Orijinal kaydınız siz atana kadar saklanır, böylece her zaman geri gelip farklı şekilde kesebilirsiniz.

Monologue'u Omarchy menüsü (`Super + Space`) aracılığıyla başlatırsınız.

### Pinta

[Pinta](https://www.pinta-project.com/), kırpma, yeniden boyutlandırma ve diğer temel işlemler için harika, temel bir resim düzenleme aracıdır. Sadece bir Photoshop alternatifi beklemeyin. Ama yine de Magic Wand ve katmanları var!

Pinta'yı Omarchy menüsü (`Super + Space`) aracılığıyla başlatırsınız.

### Fantasi

[Fantasi](https://github.com/omacom/fantasi), Omarchy'nin [yerel modelleriyle](32-ai.md#local-models) kendi makinenizde resimler, video klipler ve şarkılar yapar. Bir resmi tarif edin ve belirmesini izleyin, ardından neyin değişmesi gerektiğini söyleyerek değiştirin.

![Fantasi, yan tarafta önceki sonuçlar ve oluşturulmuş bir resim gösteriyor](images/guis-fantasi.webp)

Fantasi'yi Omarchy menüsü (`Super + Space`) aracılığıyla başlatırsınız.

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes), seçtiğiniz türde, yerel müzik modeli tarafından kendi makinenizde yapılan sonsuz müzik çalar.

![Flowtunes, bir dalga formu ve oynatma kontrolleriyle lo-fi bir melodi çalıyor](images/guis-flowtunes.webp)

Flowtunes'u Omarchy menüsü (`Super + Space`) aracılığıyla başlatırsınız.

## Paylaşma ve mesajlaşma

### LocalSend

[LocalSend](https://localsend.org/), uygulamayı çalıştıran aynı ağdaki diğer cihazlara dosya göndermenizi sağlar; Apple'ın AirDrop'u gibi. Ancak platformlar arası çalışır, böylece Windows, macOS, Android, iOS ve tabii ki Linux arasında dosya gönderip alabilirsiniz.

Share menüsünü `Super + Ctrl + S` ile veya Omarchy menüsünde _Trigger > Share_ altında açabilirsiniz. Size dört seçenek sunar:

- **Clipboard** kopyaladığınız her şeyi bir metin dosyası olarak gönderir. Kendinize e-posta göndermeden telefonunuza bir bağlantı veya bir kod parçacığı almak için harikadır.
- **File** aynı anda birkaç tane seçebileceğiniz bir dosya seçici açar.
- **Folder** tüm bir dizini gönderir.
- **Receive** başka bir cihazın size bir şey gönderebilmesi için asıl LocalSend'i açar.

Aynı şey terminalden `omarchy share clipboard`, `omarchy share file [path]` ve `omarchy share folder [path]` ile de çalışır. Yolu bırakırsanız seçiciyi görürsünüz.

Dosya yöneticisinden de doğrudan gönderebilirsiniz: Files'da herhangi bir seçime sağ tıklayın ve LocalSend ile paylaşın.

Omarchy'nin güvenlik duvarı LocalSend'in portu dışında varsayılan olarak kapalıdır, bu nedenle bu yeni bir kurulumda kutudan çıktığı gibi çalışır. Bkz. [güvenlik](49-security.md).

### Signal

[Signal](https://signal.org/), uçtan uca şifreli mesajlaşmanın öncüsüdür ve büyük teknoloji holdinglerinden birinin üzerinden geçmemeyi tercih eden herkes için harika bir iletişim seçeneğidir.

Signal'i `Super + Shift + G` ile başlatırsınız. Temel kurulumun parçası değildir, bu nedenle ilk kez bu tuşlara bastığınızda Omarchy onu sizin için kurmayı teklif edecektir (ayrıca Omarchy menüsünde _Install > Service_ altındadır).

## Yardımcı programlar ve oyunlar

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc), yüzen bir pencerede açılan, Omarchy'nin kendi hesap makinesidir.

Omacalc'ı `Super + Shift + Q` ile başlatırsınız (veya klavyenizde varsa hesap makinesi tuşuyla).

### Aether

[Aether](https://github.com/bjarneo/aether), bir arka plan resminden renkler çıkarabilen ve bunları eksiksiz, tutarlı bir temaya dönüştürebilen bir temalandırma uygulamasıdır. [Kendi temanızı yapmanın](43-making-your-own-theme.md) en kolay yoludur.

Aether'ı Omarchy menüsü (`Super + Space`) aracılığıyla başlatırsınız.

### Game Vibes

Omarchy menüsündeki (`Super + Space`) Game Vibes, Omarchy'nin küçük oyunlarının yaşadığı yerdir. Her biri temanızı izleyen tek bir web sayfasıdır:

![Cards seçili ve sağda daha fazla oyun bulunan Game Vibes başlatıcısı](images/guis-game-vibes.webp)

- **Checkmate**, bir arkadaşa veya yerleşik rakibe karşı 3D bir satranç oyunudur.
- **Cards**, Klondike solitaire'dir.
- **Death Wish**, sivri uçlar ve testerelerle dolu on odadan oluşan, piksel hassasiyetinde bir platform oyunudur.
- **Neon Swarm**, bir arcade nişancı oyunudur.

Game Vibes tam ekran açılır: `Super + F` onu bir pencere yapar ve `Super + W` kapatır.

| Tuş | İşlev |
| --- | --- |
| Ok tuşları ve `Return` | Bir oyun seçin |
| Bir oyunun başlık ekranından `Esc` veya duraklatılmışken `Q` | Listeye geri dönün |
| Listedeki `N` | [agent](32-ai.md) ile yeni bir oyun başlatın |
| Bir oyundaki `V` | Onu agent sohbeti yanındayken açın ve canlı olarak üzerinde çalışmaya devam edin |

Bir agent ile yaptığınız oyunlar da burada görünür: agents panelinde _Make something cool > Game_ seçeneğini seçin ve bir tane tarif edin veya üzerinde çalışmaya devam etmek için Game Vibes'da zaten bulunan bir oyunu adlandırın. Agent onu, değiştirmeniz için size ait olduğu `~/Games/vibes` içine kopyalar ve bittiğinde açar. Bu kopyayı kendiniz de `omarchy games vibes copy <game>` ile yapabilirsiniz.

Başka birinin paylaştığı bir oyun bir tema gibi kurulur: _Install > Gaming > Game Vibes_ seçeneğini seçin ve git adresini yapıştırın veya `omarchy games vibes install <git-repo-url>` çalıştırın. _Remove > Gaming_ birini tekrar çıkarır ve _Update > Game Vibes Games_ yeni sürümleri getirir. Oyunlar Omarchy ile gelen three.js kopyasını kullanır, böylece bağlantı olmadan oynarlar.
