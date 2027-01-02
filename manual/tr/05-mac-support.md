# Mac Desteği

Omarchy her iki Mac türünde de çalışır, ancak iki kurulumun ortak pek bir yanı yoktur:

- **[Apple Silicon Mac'ler](#omarchy-for-apple-silicon)** (M1, M2, M3 ve MacBook Neo) macOS'ten kurulur ve Omarchy macOS'un yanında yaşar.
- **[Intel Mac'ler](#intel-macs)** bir PC gibi USB bellekten kurulur ve Omarchy macOS'un yerini alır.

Omarchy Mac hakkında bir bildirim mi aldınız? [Omarchy Mac'ten geliyorsanız](#coming-from-omarchy-mac) bölümüne gidin.

## Apple Silicon için Omarchy

Apple Silicon için Omarchy resmi bir Omacom çözümüdür. macOS'un yanına kurulur ve Mac'iniz açıldığında ikisi arasında seçim yaparsınız.

Şu Mac'lerde çalışır:

| Mac | Çipler |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 ve daha yeni Mac'ler henüz desteklenmiyor. M4 desteği edge kanalında test ediliyor ve sırada o var. Yükleyici, herhangi bir şeyi değiştirmeden önce Mac'inizi kontrol eder.

M4 ve daha yenileri dahil herhangi bir Apple Silicon Mac'te Omarchy'yi [Try Omarchy](https://github.com/omacom/try-omarchy) ile bir sanal makinede çalıştırabilirsiniz.

### İhtiyacınız olanlar

- macOS 15 Sequoia veya daha yenisi ve bir yönetici hesabı
- Omarchy için boş disk alanı. Yükleyici bir boyut önerir ve değiştirmenize izin verir.
- Mac'inizin yedeği, güç bağlantısı ve bir internet bağlantısı. Kurulum birkaç gigabayt indirir.

### Kurulum

macOS'ten kurarsınız. macOS diskte kalır ve USB sürücüsü gerekmez.

1. Omarchy Installer'ı edinin. [Homebrew](https://brew.sh) ile kurun:

   ```sh
   brew install omacom/mac/omarchy
   ```

   Ya da [omarchy.org](https://omarchy.org/#install) adresinden indirip açın.

2. Yükleyiciyi çalıştırın. Mac'inizi kontrol eder, planı size gösterir ve macOS bölümünü küçülterek Omarchy'ye yer açar.
3. İlk aşama bittiğinde kurulumu, yükleyicinin size yol gösterdiği şekilde macOS Recovery'de tamamlayın: kapatın, "Loading startup options" ifadesi görünene kadar güç düğmesini basılı tutun, Omarchy'yi seçin ve adımları izleyin.
4. İlk açılışta Omarchy'nin diskini şifreleyen parolayı seçin. Kurtarma anahtarı yok: parolayı unutursanız Omarchy dosyalarınız kurtarılamaz.

### Omarchy ile macOS arasında geçiş

Kapatın, ardından başlatma seçenekleri görünene kadar güç düğmesini basılı tutun ve birini seçin.

### Bilmekte fayda var

- M1 ve M2 MacBook'larda kapağı açarak veya güç düğmesine basarak uykudan uyandırın.
- Yeni kurulumlar edge [kanalında](47-updates.md#four-channels) başlar. Diğer tüm Omarchy makinelerinde olduğu gibi bir stable kanalı da var: Omarchy menüsünde _Update > Channel_ altında değiştirin.
- Hazırda bekletme ve Secure Boot Apple Silicon Mac'lerde kullanılamaz.
- Sorular veya sorunlar için: [Discord](https://discord.gg/tXFUdasqhY) içinde sorun.

[Yükleyicinin README'si](https://github.com/omacom/omarchy-mac-installer#readme) sürüm kanallarını, yükleyiciyi güncellemeyi ve Omarchy'yi kaldırmayı kapsar.

## Intel Mac'ler

Basit bir testte 2019 model bir MacBook Pro yalnızca Omarchy kurularak %36 performans kazandı.

![Aynı test paketinin macOS'te 396 saniyede ve Omarchy'de 253 saniyede bitmesi](images/macbook-omarchy.webp)

Bir Intel Mac'te Omarchy kurulu **tek** işletim sistemi olmak zorundadır. Kurulum sırasında sürücü silinir ve macOS artık başlatılamaz. İsterseniz macOS'i daha sonra Internet Recovery ile yine de geri yükleyebilirsiniz.

### Intel Mac'e kurulum

Önce [Omarchy'yi Kurma](02-getting-started.md) bölümünü okuyun ve x86 ISO'sunu içeren USB belleğinizi hazır edin. Ardından Mac'e özgü iki bölüm var: Mac'in USB'den başlatılmasına izin vermek ve bellekten başlatmak.

#### 1. Secure Boot'u devre dışı bırakın

Hem USB belleği hem de Omarchy'nin kendisini başlatmak için Apple's Secure Boot'un kapalı olması gerekir:

1. Mac'inizi kapatın.
2. Açın ve yükleme ekranı görünene kadar _hemen_ `Cmd + R` tuşlarını basılı tutun.
3. Kullanıcınızı seçin ve istenirse parolanızı girin.
4. Kurtarma ekranına geldiğinizde menü çubuğundan _Utilities > Startup Security Utility_ seçeneğini seçin.
5. Kimlik doğrulaması istendiğinde parolanızı girin.
6. Secure Boot seçeneklerinden **No Security** seçeneğini seçin.
7. External Boot seçeneklerinden **Allow booting from external or removable media** seçeneğini seçin.

#### 2. Kurulumu başlatın

1. USB belleği takın.
2. Mac'inizi yeniden başlatın ve başlatma aygıtları ekranını görene kadar _hemen_ `Option` tuşunu basılı tutun.
3. Turuncu EFI Boot aygıtını seçin.
4. [Kurulumla normal şekilde devam edin](02-getting-started.md).

Yükleyici Mac donanımını algılar ve gereken düzeltmeleri otomatik olarak uygular:

- Broadcom Wi-Fi sürücüleri ve donanım yazılımı.
- Broadcom 1570 bulunan makinelerde FaceTime HD kamera sürücüsü. Yükleyici çevrimdışı çalıştığı için donanım yazılımı, Mac çevrimiçi olduktan sonra Apple'dan indirilir.
- İhtiyaç duyan MacBook modellerinde SPI klavye sürücüsü ve aynı modeller için bir NVMe askıya alma düzeltmesi.

### Hangi Intel Mac'ler çalışıyor ve ne kadar iyi çalışıyor

Neyin çalıştığı çoğunlukla Mac'in hangi Apple güvenlik çipine sahip olduğuna bağlıdır.

| Mac | Model | Çip | Ne beklemeli |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | None | Otomatik olarak kurulur |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar ve ses çalışmıyor |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar ve ses çalışmıyor |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar ve ses çalışmıyor |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | None | Bkz. [aşağıda](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Otomatik olarak kurulur |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Otomatik olarak kurulur |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Otomatik olarak kurulur |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Otomatik olarak kurulur |
| Mac mini (2018) | A1998 | T2 | Otomatik olarak kurulur |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Otomatik olarak kurulur |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Otomatik olarak kurulur |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Otomatik olarak kurulur |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Otomatik olarak kurulur |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Otomatik olarak kurulur |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Otomatik olarak kurulur |

T1 çipi yalnızca 2016 sonlarında çıkan, Touch Bar'lı birinci nesil MacBook Pro modellerinde kullanıldı. T2 çipi 2017'de onu izledi ve 2020'de Apple Silicon'a geçişe kadar sürdü.

T2 modellerinde yükleyici yamalı `linux-t2` çekirdeğini, T2 ses yapılandırmasını, Apple'ın Broadcom Wi-Fi/Bluetooth donanım yazılımını ve `t2fanrd` üzerinden fan denetimini otomatik olarak kurar. Touch Bar, çekirdeğin yerleşik Boot Camp tarzı desteği üzerinde çalışır.

Topluluk kalan eksikler üzerinde sürekli çalışıyor, bu yüzden biri sizin için sorunsa [Discord](https://discord.gg/tXFUdasqhY) içinde #omarchy-on-other kanalına katılın ve güncel bir düzeltme olup olmadığına bakın.

#### iMac Retina 5K (2017)

2017 model 27-inch iMac'te T2 çipi yok, bu yüzden yükleyici onu diğer Intel Mac'ler gibi kurar. Bilinen şu sorunları var:

- Ekran doğal 5120×2880 çözünürlüğünde çalışmıyor: panel iki döşemeden oluşuyor ve standart sürücü yalnızca birini çalıştırıyor.
- Ses çalışmıyor.
- Parlaklık denetiminin hiçbir etkisi yok.
- Uyku makineyi kilitliyor ve yalnızca gücü kapatıp açmak düzeltiyor.

Bu model için bir topluluk yamalayıcısı ekranı, sesi ve parlaklığı düzeltiyor: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD kamerası

Intel Mac'lerdeki yerleşik kamera hakkında bilinmesi gereken iki şey var:

**Yalnızca Mac çevrimiçi olduktan sonra çalışır.** Kameranın donanım yazılımı Apple'dan indirilir. İndirme açılışta başlar ve sorun ağ olduğu sürece her 15 dakikada bir yeniden denenir; Apple'ın dosyası değişmişse durur ve bir Omarchy güncellemesini bekler. Kamera görünmezse:

| Komut | Ne yapar |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | İndirmenin neden başarısız olduğunu söyler |
| `sudo systemctl restart facetimehd-firmware-fetcher` | İndirmeyi tekrar dener |

İndirme bitmesine rağmen kamera hâlâ orada değilse sürücüyü yüklemek için yeniden başlatın.

**Hazırda bekletmeden önce kamera uygulamalarını kapatın.** Mac hazırda bekletmeye geçtiğinde kamera sürücüsü yüklüyse makineyi kilitler, bu yüzden Omarchy önce onu kaldırır ve bir uygulama kamerayı açık tutarken kaldırılamaz. Bu durumda hazırda bekletme, uygulamayı adlandıran bir bildirimle iptal edilir: uygulamayı kapatın ve tekrar hazırda bekletin. Buna kritik pilde otomatik olarak hazırda bekletme ve askıya almadan önce reddedilen suspend-then-hibernate de dahildir. Olağan askıya alma, kamera açıkken sürücünün kendisi tarafından bildirim olmadan reddedilir.

## Omarchy Mac'ten geliyorsanız

Apple Silicon Mac'ler için daha önceki Omarchy olan Omarchy Mac artık Apple Silicon için Omarchy'nin bir parçası ve onu çalıştıran her Mac destekleniyor. Mevcut kurulumunuz çalışmaya devam eder ve sistem paketleri hâlâ güncellenir, ancak artık Omarchy güncellemeleri almaz.

Son tarih yok ve yerinde yükseltme yok: yedeklersiniz, eski kurulumu kaldırırsınız, sıfırdan kurarsınız ve geri yüklersiniz. 2 ile 5 arasındaki adımlar macOS'te gerçekleşir, bu yüzden yeniden başlatmadan önce bu sayfayı telefonunuzda açın.

1. **Omarchy içinden, Mac'in dışına yedekleyin.** Eski kurulumu kaldırmak onu siler ve macOS, Omarchy diskini okuyamaz. SSH ve GPG anahtarları, tarayıcı profilleri ve gönderilmemiş çalışmalar dahil ev klasörünüzü harici bir sürücüye veya başka bir bilgisayara kopyalayın. Paket listenizi `pacman -Qqe > ~/packages.txt` ile kaydedin. Kaldırma ve kurulumun ikisi de diskini yeniden boyutlandırdığı için macOS'i de yedekleyin.
2. **Mac'inizi macOS'te başlatın.** Kapatın, başlatma seçenekleri görünene kadar güç düğmesini basılı tutun ve macOS'i seçin.
3. **Omarchy Installer'ı kurun**: [Kurulum](#installing) bölümünde gösterildiği gibi.
4. **Eski kurulumu kaldırın.** Omarchy Installer'ı açın ve _Installation > Remove Omarchy_ seçeneğini seçin. Neyi sileceğini gösterir ve alanı macOS'e geri verir. Kurulumunuzu tanımazsa diski değiştirmeden durur. Bölümleri elle silmek yerine, bu macOS'i silebileceği için [Discord](https://discord.gg/tXFUdasqhY) içinde yardım isteyin.
5. **Apple Silicon için Omarchy'yi** yükleyiciyle kurun.
6. **Dosyalarınızı geri yükleyin.** Eski ayarlar yenilerini ezebileceği için tüm `~/.config` dizinini yeni varsayılanların üzerine kopyalamak yerine ayarlarınızı parça parça geri getirin.
