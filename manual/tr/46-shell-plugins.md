# Kabuk Eklentileri

Omarchy masaüstünde gördüğünüz neredeyse her şey bir eklentidir: üst çubuk ve üzerindeki her widget, ondan aşağı açılan paneller, emoji seçici ve pano yöneticisi gibi tam ekran katmanlar, Omarchy menüsünün kendisi, kilit ekranı ve geceleri pilinizi izleyip ekranınızı ısıtan arka plan hizmetleri. Hepsi, Quickshell üzerine inşa edilmiş, `omarchy-shell` adlı uzun ömürlü tek bir programın içinde çalışır.

Bu sizin için önemlidir, çünkü masaüstünün parçalarını kapatabilir, değiştirebilir, başkalarının yaptığı parçaları ekleyebilir veya kendi parçalarınızı yazabilirsiniz; hem de Omarchy'nin kaynak kodunun tek bir satırına bile dokunmadan.

İki tür vardır:

- **Yerleşik eklentiler** Omarchy ile birlikte gelir ve `$OMARCHY_PATH/shell/plugins/` içinde yaşar. Kimliklerinin hepsi `omarchy.` ile başlar; örneğin `omarchy.clock`, `omarchy.network` ve `omarchy.notifications`. Bu önek ayrılmıştır, bu yüzden başka hiç kimsenin eklentisi onu sahiplenemez.
- **Üçüncü taraf eklentiler**, kendiniz eklediğiniz her şeydir; kendi denemeleriniz veya internette bulduğunuz bir şey. Bunlar `~/.config/omarchy/plugins/` içinde yaşar ve kabuğa yerleşiklere göre daha sınırlı bir açıdan bakar.

## Elinizde ne olduğunu görme

```
omarchy plugin list
```

Bu, her eklentiyi kimliği, etkin olup olmadığı, yerleşik mi yoksa üçüncü taraf mı olduğu, türleri ve görünen adıyla birlikte yazdırır. Başka bir şeye besliyorsanız `--json` ekleyin.

## Onları açıp kapatma

Omarchy menüsünde (`Super + Space`) _Setup > Plugins_ yolunu kullanın; burada Etkinleştir, Devre Dışı Bırak, Ekle, Klonla ve Kaldır seçenekleri vardır ve her birinde yalnızca o işlem için mantıklı olan eklentileri sunan bir seçici bulunur. Veya terminalden:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Çubuğun kendisi, kapalı durumu olmayan bir eklentidir. Her zaman tam olarak bir çubuk olur, bu yüzden onu başka birini etkinleştirerek değiştirirsiniz. Widget'ların çubukta nereye oturduğu [üst çubuk](09-the-top-bar.md) bölümünde anlatılmıştır.

## Başkasının yaptığı bir eklentiyi ekleme

Omarchy kabuk eklentilerinin pazar yeri olan [plugins.omarchy.org](https://plugins.omarchy.org) adresinden başlayın. Üçüncü taraf bir eklenti, kökünde bir `manifest.json` bulunan bir git deposundan ibarettir, bu yüzden birini URL'si ile, _Setup > Plugins > Add Plugin_ üzerinden veya terminalden eklersiniz:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Herhangi bir şey yapmadan önce size URL'yi gösterir ve onaylamanızı ister. Bunu ciddiye alın: bir eklenti, masaüstünüzün içinde çalışan, kullanıcı hesabınızın ulaşabildiği her şeye sahip, korumalı alana alınmamış bir koddur. Omarchy, kimlik doğrulama hizmetlerini üçüncü taraf bir eklentinin erişiminin dışında tutar, ancak tek duvar budur. Yalnızca çalıştırmaya istekli olduğunuz depoları ekleyin ve etkinleştirmeden önce onları okuyun.

Bir eklenti eklemek yalnızca dosyaları kopyalar. Depoyu indirir, geçerli bir eklenti olduğunu kontrol eder, başka bir eklenti zaten aynı kimliği sahipleniyorsa reddeder ve onu `~/.config/omarchy/plugins/<id>/` içine taşır. Eklentiden hiçbir şeyi asla çalıştırmaz, asla bir kurulum kancasını yürütmez ve asla sudo istemez. `--enable` olmadan, şimdi açık olmasını isteyip istemediğinizi sorar; hayır deyip önce kodu okumaya gidebilirsiniz.

Bir çubuk widget'ının nereye gideceğini söylemek için ona bir yerleşim verin: `--section tray`, `--index 2` veya başka bir widget'a göre `--before`/`--after`. Bu, onu sormadan tam oracıkta açar.

### Güncelleme

```
omarchy plugin update acme.weather
omarchy plugin update
```

Kimlik verilmezse, git'ten eklediğiniz her eklentiyi günceller. Uygulamadan önce size farkı gösterir, ileriye hızlı sarma ile geçemeyeceği yerel değişiklikleriniz varsa güncellemeyi reddeder ve yeni sürüm doğrulamadan geçemezse geri alır.

### Kaldırma

```
omarchy plugin remove acme.weather
```

Kaldırma, önce eklentiyi devre dışı bırakır, ardından git'ten geldiyse siler (depo hâlâ çevrimiçidir) veya bir sembolik bağlantıysa bağlantısını kaldırır. Git deposu olmayan, el yapımı bir eklenti klasörü, doğrudan silinmek yerine eklentiler dizininin içinde zaman damgalı bir yedeğe taşınır.

## Değiştirmek için yerleşik bir eklentiyi klonlama

Bu benim en sevdiğim kısım. Yerleşik bir widget'ın nasıl davrandığını değiştirmek istiyorsanız, `$OMARCHY_PATH` altındaki dosyaları düzenlemeyin. Bunlar pakete aittir ve bir sonraki güncelleme bunların üzerine yazacaktır. Onun yerine klonlayın:

```
omarchy plugin clone omarchy.clock
```

Bu, eklentinin tamamını `~/.config/omarchy/plugins/dhh.clock` içine kopyalar (sizin kullanıcı adınız, benimki değil), adını "My Clock" olarak değiştirir, etkinleştirir ve kabuğu yerleşik olandan sizin kopyanıza geçirirken var olan bir çubuk widget'ının konumunu ve ayarlarını korur. Yeni dizini hemen `$EDITOR` içinde açmak için `--edit` ekleyin; menüdeki _Setup > Plugins > Clone Plugin_ de sizin için bunu yapar.

Kullanıcı adı öneki, klonunuzun kimliğini sizinki olarak tutar, böylece paylaşmak başka hiç kimseninkiyle çakışmaz. `omarchy.clock` öğesine atıfta bulunan her şey klonunuza yönlendirilir, bu yüzden başka hiçbir şeyin güncellenmesi gerekmez. Ve ortalığı batırırsanız, `omarchy plugin remove dhh.clock` yerleşik olanı geri getirir.

`~/.config/omarchy/plugins/` altındaki herhangi bir yere bir dosya kaydetmek eklentiyi otomatik olarak yeniden yükler, böylece düzenleyiciyi açık bırakıp değişikliklerinizin gerçekleştiğini izleyebilirsiniz.

## Kendi eklentinizi yazma

Bir eklenti, bir `manifest.json` ve Quickshell arayüzlerinin yazıldığı dil olan biraz QML içeren bir dizindir. Bildirim dosyası `schemaVersion: 1`, bir `id`, `name`, `version`, bir veya daha fazla `kinds` ve her tür için QML dosyasını işaret eden bir `entryPoints` nesnesi bildirir:

| Tür | Nedir |
|------|------------|
| `bar-widget` | Aktif çubuğun bir bölüme yerleştirebileceği bir bileşen |
| `panel` | Kalıcı veya çağrılan yüzen bir pencere |
| `overlay` | Tam ekran bir katman |
| `menu` | Çağrılan bir menü yüzeyi |
| `service` | Kullanıcı arayüzü olmayan başsız bir tekil örnek |
| `bar` | Yerleşik olanın yerini alan tam bir çubuk |

Bir eklenti aynı anda birkaç tür bildirebilir: medya eklentisi hem bir `service` hem de bir `bar-widget` öğesidir. Çubuk widget'ları, bir görünen ad, bir kategori, isteğe bağlı bir `defaultSection` ve çubukta birden fazla olmasının mantıklı olup olmadığını söyleyen `allowMultiple` içeren fazladan bir `barWidget` bloğu alır. Çoğu widget bunu `false` olarak ayarlar; aralayıcılar ve göstergeler `true` olarak ayarlar.

Herhangi bir şey yayımlamadan önce kontrol edin:

```
omarchy plugin validate ./my-plugin
```

Bu, kabuğun yükleme zamanında yaptığı kontrollerin aynısını çalıştırır: şema sürümü, gerekli alanlar, ayrılmış olmayan bir kimlik, güvenli göreli yollar olan ve gerçekten var olan giriş noktaları, sahiplendiğiniz her tür için bir giriş noktası ve klasörün içinde hiçbir yerde sembolik bağlantı olmaması.

Eklenti geliştirme için [kabuk referansına](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ve [birinci taraf eklenti kataloğuna](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md) bakın.

### Üçüncü taraf eklentiler ne yapabilir ve ne yapamaz

- Üçüncü taraf bir eklenti, kimlik doğrulama hizmetlerine doğrudan erişimi olmadan, kendi hizmeti ve yaşam döngüsüyle sınırlı bir arayüz alır. Görsel eklentiler yine de kabuğun QML sahnesini paylaşır ve tüm eklenti kodları, kullanıcı hesabınızın ulaşabildiği her şeyle çalışır.
- Yerleşik bir eklentinin klonu, yalnızca orijinalinin ihtiyaç duyduğu yapılandırma ve kullanıcı arayüzü çağrılarını korur.
- Yedek bir çubuk, kurulu widget'ları gösterebilir, ancak kendi arka plan hizmetine bağımlı olan bir üçüncü taraf widget orada azalmış işlevselliğe sahip olabilir, çünkü çubuğun başka bir eklentinin canlı hizmetini istemesine izin verilmez. Böyle bir widget'ın eşlik eden hizmetine ihtiyacı varsa yerleşik `omarchy.bar` öğesine geri dönün.

### Etkin durumu nasıl saklanır

Etkin durumu `~/.config/omarchy/shell.json` içinde yaşar. Bir üçüncü taraf eklenti, tam olarak kimliği o dosyanın bir yerinde göründüğünde etkindir: bir çubuk düzeni girişi olarak, `plugins[]` içinde bir giriş olarak veya `bar.id` olarak. Çubuk widget'ı olmayan yerleşik eklentilerde durum tam tersidir: varsayılan olarak açıktırlar ve yalnızca `disabledPlugins[]` içinde listelenerek kapanırlar.

## Sizinkini dünyayla paylaşma

Beğendiğiniz bir şey yaptıktan sonra, onu herkese açık bir git deposuna koyun. Tüm dağıtım mekanizması budur: ondan sonra herkes URL'nize karşı `omarchy plugin add` çalıştırabilir ve saniyeler içinde çalışır hâle getirebilir.

İnsanların onu gerçekten bulmasına yardımcı olmak için [plugins.omarchy.org](https://plugins.omarchy.org) adresinde listeleyin. Yazmak üzere olduğunuz widget'ı birinin zaten yapıp yapmadığını merak ettiğinizde bakılacak ilk yer de burasıdır. Başlamadan önce göz atın!
