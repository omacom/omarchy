# Kabuk Eklentileri

Omarchy masaüstünde gördüğünüz neredeyse her şey bir eklentidir: üst çubuk ve üzerindeki her bir widget, ondan aşağı açılan paneller, emoji seçici ve pano yöneticisi gibi tam ekran katmanlar, Omarchy menüsünün kendisi, kilit ekranı ve pilinizi izleyen ve geceleri ekranınızı ısıtan arka plan servisleri. Hepsi Quickshell üzerine inşa edilmiş, uzun ömürlü tek bir program olan `omarchy-shell` içinde çalışır.

Bu sizin için önemlidir çünkü masaüstünün parçalarını kapatabilir, değiştirebilir, başkalarının yaptıklarını ekleyebilir veya kendinizinkileri yazabilirsiniz ve bunu Omarchy'nin kaynak kodunun tek bir satırına bile dokunmadan yapabilirsiniz.

İki çeşit vardır:

- **Yerleşik eklentiler** Omarchy ile birlikte gelir ve `$OMARCHY_PATH/shell/plugins/` içinde yaşar. Kimliklerinin hepsi `omarchy.` ile başlar, örneğin `omarchy.clock`, `omarchy.network` ve `omarchy.notifications`. Bu önek rezerve edilmiştir, yani başka hiç kimsenin eklentisi onu sahiplenemez.
- **Üçüncü taraf eklentiler**, kendiniz eklediğiniz her şeydir; kendi deneyleriniz veya çevrimiçi bulduğunuz bir şey. Bunlar `~/.config/omarchy/plugins/` içinde yaşar ve yerleşik olanlara göre kabuğa daha sınırlı bir bakış elde eder.

## Elinizde ne olduğunu görme

```
omarchy plugin list
```

Bu, her eklentiyi kimliğiyle, etkin olup olmadığıyla, yerleşik mi yoksa üçüncü taraf mı olduğuyla, türleriyle ve görünen adıyla birlikte yazdırır. Başka bir şeye besliyorsanız `--json` ekleyin.

## Onları açma ve kapatma

Omarchy menüsünde (`Super + Space`) _Setup > Plugins_ yolunu kullanın; burada Enable, Disable, Add, Clone ve Remove vardır ve her birinde yalnızca o eylem için anlamlı olan eklentileri sunan bir seçici bulunur. Veya terminalden:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Çubuğun kendisi, kapalı durumu olmayan bir eklentidir. Her zaman tam olarak bir çubuk vardır, bu yüzden onu başka birini etkinleştirerek değiştirirsiniz. Widget'ların çubukta nerede durduğu [üst çubuk](09-the-top-bar.md) bölümünde ele alınmıştır.

## Başka birinin yaptığı bir eklentiyi ekleme

Omarchy kabuk eklentileri için pazar yeri olan [plugins.omarchy.org](https://plugins.omarchy.org) adresinden başlayın. Üçüncü taraf bir eklenti, kökünde bir `manifest.json` bulunan bir git deposundan ibarettir, bu yüzden birini URL'si ile, _Setup > Plugins > Add_ yolundan veya terminalden eklersiniz:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Herhangi bir şey yapmadan önce size URL'yi gösterir ve onaylamanızı ister. Bunu ciddiye alın: bir eklenti, masaüstünüzün içinde çalışan, kullanıcı hesabınızın ulaşabildiği her şeye erişebilen, kum havuzuna alınmamış koddur. Omarchy, kimlik doğrulama servislerini üçüncü taraf bir eklentinin erişiminin dışında tutar, ancak tek duvar budur. Yalnızca çalıştırmaya razı olduğunuz depoları ekleyin ve etkinleştirmeden önce onları okuyun.

Bir eklenti eklemek yalnızca dosyaları kopyalar. Depoyu indirir, geçerli bir eklenti olup olmadığını kontrol eder, başka bir eklenti zaten aynı kimliği sahiplenmişse reddeder ve onu `~/.config/omarchy/plugins/<id>/` içine taşır. Eklentiden asla hiçbir şey çalıştırmaz, asla bir kurulum kancası yürütmez ve asla sudo istemez. `--enable` olmadan, onu şimdi açmak isteyip istemediğinizi sorar ve hayır deyip önce kodu okumaya gidebilirsiniz.

Bir çubuk widget'ının nereye gideceğini söylemek için ona bir yerleşim verin: `--section tray`, `--index 2` veya başka bir widget'a göre `--before`/`--after`. Bu, onu sormadan tam orada açar.

### Güncelleme

```
omarchy plugin update acme.weather
omarchy plugin update
```

Kimlik verilmezse, git'ten eklediğiniz her eklentiyi günceller. Uygulamadan önce size farkı gösterir, üzerinden hızlı ileri sarma yapamadığı yerel değişiklikleriniz varsa güncellemeyi reddeder ve yeni sürüm doğrulamadan geçemezse geri alır.

### Kaldırma

```
omarchy plugin remove acme.weather
```

Kaldırma işlemi önce eklentiyi devre dışı bırakır, ardından git'ten geldiyse siler (depo hâlâ çevrimiçidir) veya bir sembolik bağlantıysa bağlantısını kaldırır. Git deposu olmayan, el yapımı bir eklenti klasörü, doğrudan silinmek yerine eklentiler dizini içinde zaman damgalı bir yedeğe taşınır.

## Değiştirmek için yerleşik bir eklentiyi klonlama

Bu, benim en sevdiğim kısım. Yerleşik bir widget'ın nasıl davrandığını değiştirmek istiyorsanız, `$OMARCHY_PATH` altındaki dosyaları düzenlemeyin. Bunlar pakete aittir ve bir sonraki güncelleme üzerlerine yazacaktır. Onun yerine klonlayın:

```
omarchy plugin clone omarchy.clock
```

Bu, tüm eklentiyi `~/.config/omarchy/plugins/dhh.clock` içine kopyalar (benim kullanıcı adım değil, sizinki), adını "My Clock" olarak değiştirir, etkinleştirir ve kabuğu yerleşik olandan sizin kopyanıza geçirir, mevcut bir çubuk widget'ının konumunu ve ayarlarını korur. Yeni dizini hemen `$EDITOR` içinde açmak için `--edit` ekleyin; menüdeki _Setup > Plugins > Clone_ sizin için bunu yapar.

Kullanıcı adı öneki, klonunuzun kimliğini size ait tutar, bu yüzden onu paylaşmak başka hiç kimseninkiyle çakışmaz. `omarchy.clock` öğesine atıfta bulunan her şey klonunuza yönlendirilir, bu yüzden başka hiçbir şeyin güncellenmesi gerekmez. Ve ortalığı batırırsanız, `omarchy plugin remove dhh.clock` yerleşik olanı geri getirir.

`~/.config/omarchy/plugins/` altında herhangi bir yere bir dosya kaydetmek eklentiyi otomatik olarak yeniden yükler, bu yüzden düzenleyiciyi açık bırakıp değişikliklerinizin gerçekleştiğini izleyebilirsiniz.

## Kendi eklentinizi yazma

Bir eklenti, bir `manifest.json` ve Quickshell arayüzlerinin yazıldığı dil olan biraz QML içeren bir dizindir. Manifest, `schemaVersion: 1`, bir `id`, `name`, `version`, bir veya daha fazla `kinds` ve her tür için QML dosyasına işaret eden bir `entryPoints` nesnesi bildirir:

| Tür | Nedir |
|------|------------|
| `bar-widget` | Etkin çubuğun bir bölüme bırakabileceği bir bileşen |
| `panel` | Kalıcı veya çağrılan bir yüzen pencere |
| `overlay` | Tam ekran bir katman |
| `menu` | Çağrılan bir menü yüzeyi |
| `service` | UI'sı olmayan başsız bir singleton |
| `bar` | Yerleşik olanın yerini alan eksiksiz bir çubuk |

Bir eklenti aynı anda birkaç tür bildirebilir: medya eklentisi hem bir `service` hem de bir `bar-widget` türündedir. Çubuk widget'ları, bir görünen ad, bir kategori, isteğe bağlı bir `defaultSection` ve çubukta birden fazla olmasının anlamlı olup olmadığını söyleyen `allowMultiple` içeren ekstra bir `barWidget` bloğu alır. Çoğu widget bunu `false` olarak ayarlar; aralayıcılar ve göstergeler `true` olarak ayarlar.

Herhangi bir şey yayınlamadan önce kontrol edin:

```
omarchy plugin validate ./my-plugin
```

Bu, kabuğun yükleme zamanında yaptığı kontrollerin aynısını çalıştırır: şema sürümü, gerekli alanlar, rezerve edilmemiş bir kimlik, güvenli göreli yollar olan ve gerçekten var olan giriş noktaları, sahiplendiğiniz her tür için bir giriş noktası ve klasörün içinde hiçbir yerde sembolik bağlantı olmaması.

Eklenti geliştirme için, [kabuk referansı](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ve [birinci taraf eklenti kataloğu](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md) bölümlerine bakın.

### Üçüncü taraf eklentiler ne yapabilir ve ne yapamaz

- Üçüncü taraf bir eklenti, kimlik doğrulama servislerine doğrudan erişim olmaksızın, kendi servisi ve yaşam döngüsüyle sınırlı bir arayüz elde eder. Görsel eklentiler hâlâ kabuğun QML sahnesini paylaşır ve tüm eklenti kodu, kullanıcı hesabınızın ulaşabildiği her şeyle çalışır.
- Yerleşik bir eklentinin klonu, yalnızca orijinalinin ihtiyaç duyduğu yapılandırma ve UI çağrılarını korur.
- Yedek bir çubuk kurulu widget'ları gösterebilir, ancak kendi arka plan servisine bağımlı olan üçüncü taraf bir widget orada azaltılmış işlevselliğe sahip olabilir, çünkü çubuğun başka bir eklentinin canlı servisini istemesine izin verilmez. Böyle bir widget'ın eşlik eden servisine ihtiyacı varsa, yerleşik `omarchy.bar` öğesine geri dönün.

### Etkin durumu nasıl saklanır

Etkin durumu `~/.config/omarchy/shell.json` içinde yaşar. Üçüncü taraf bir eklenti, tam olarak kimliği o dosyanın bir yerinde göründüğünde etkindir: bir çubuk düzeni girişi olarak, `plugins[]` içinde bir giriş olarak veya `bar.id` olarak. Çubuk widget'ı olmayan yerleşik eklentilerde durum tam tersidir: varsayılan olarak açıktırlar ve yalnızca `disabledPlugins[]` içinde listelenerek kapanırlar.

## Eklentinizi dünyayla paylaşma

Hoşunuza giden bir şey yaptıktan sonra, onu herkese açık bir git deposuna koyun. Tüm dağıtım mekanizması budur: ondan sonra herkes URL'nize karşı `omarchy plugin add` çalıştırabilir ve saniyeler içinde çalışır hale getirebilir.

İnsanların onu gerçekten bulmasına yardımcı olmak için, onu [plugins.omarchy.org](https://plugins.omarchy.org) adresinde listeleyin. Yazmak üzere olduğunuz widget'ı birinin zaten yapıp yapmadığını merak ettiğinizde bakılacak ilk yer de burasıdır. Başlamadan önce göz atın!
