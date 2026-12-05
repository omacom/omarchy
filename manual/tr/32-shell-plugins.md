# Kabuk Eklentileri

Omarchy masaüstü, `omarchy-shell` adlı tek ve uzun ömürlü bir Quickshell süreci olarak çalışır ve ekranda gördüğünüz hemen her şey onun içindeki bir eklentidir. Çubuk bir eklentidir. Ondan aşağı açılan paneller, emoji seçici ve pano yöneticisi gibi tam ekran kaplamalar, Omarchy menüsünün kendisi, kilit ekranı, polkit iletişim kutusu ve geceleri pilinizi izleyip ekranınızı ısıtan başsız hizmetler de öyle.

Bu yalnızca bir uygulama ayrıntısı değil. Masaüstünün parçalarını kapatabilir, başkalarıyla değiştirebilir veya Omarchy'nin kaynak kodunun tek satırına bile dokunmadan kendi eklentilerinizi yazabilirsiniz demektir.

Birinci taraf eklentiler Omarchy ile birlikte gelir ve `$OMARCHY_PATH/shell/plugins/` içinde yaşar. Kendiniz eklediğiniz her şey — kendi denemeleriniz veya GitHub'da bulduğunuz bir şey — `~/.config/omarchy/plugins/` içinde yaşar. İkisi de başlangıçta aynı şekilde keşfedilir, ancak yerleşikler güvenilir kabuk arayüzleri alırken üçüncü taraf eklentiler, kendi hizmetleri ve yaşam döngüleriyle sınırlı bir arayüz alır. Yerleşiklerin klonları, yalnızca özgün davranış için gereken kaynağa özgü yapılandırmayı ve kullanıcı arayüzü çağrılarını korur.

## Elinizde ne olduğunu görme

```
omarchy plugin list
```

Bu, keşfedilen her eklentiyi kimliğiyle, etkin olup olmadığıyla, birinci taraf mı üçüncü taraf mı olduğuyla, türleriyle ve görünen adıyla yazdırır. Başka bir şeye besliyorsanız `--json` ekleyin.

Eklenti kimlikleri ad alanıyla ayrılır. Yerleşiklerin hepsi `omarchy.` ile başlar — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — ve bu ad alanı ayrılmıştır, yani hiçbir üçüncü taraf eklenti onu asla sahiplenemez.

## Onları açıp kapatma

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Ya da menüyü kullanın: _Kurulum > Eklentiler_ altında Etkinleştir, Devre Dışı Bırak, Ekle, Klonla ve Kaldır vardır; her birinin, yalnızca o eylem için anlamlı olan eklentileri sunan bir seçicisi bulunur.

Etkin durumu `~/.config/omarchy/shell.json` içinde saklanır ve kural, iki eklenti türü için biraz farklıdır. Bir üçüncü taraf eklenti, kimliği o dosyanın bir yerinde göründüğünde tam olarak etkin olur — bir çubuk düzeni girdisi olarak, `plugins[]` içinde bir girdi olarak veya `bar.id` olarak. Çubuk bileşeni olmayan birinci taraf eklentilerde durum tam tersidir: varsayılan olarak açıktırlar ve yalnızca `disabledPlugins[]` içinde listelenerek kapanırlar.

Tam bir çubuk eklentisinin kapalı durumu hiç yoktur. Her zaman tam olarak bir çubuk olur, bu yüzden onu başka birini etkinleştirerek değiştirirsiniz. Çubuk bileşenlerinin yerleşimi [üst çubuk](05-the-top-bar.md) bölümünde anlatılır.

## Git'ten bir eklenti ekleme

Üçüncü taraf bir eklenti, kökünde bir `manifest.json` bulunan bir git deposundan ibarettir.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Herhangi bir şey yapmadan önce, eklentilerin uzun ömürlü kabuk sürecinizin içinde rastgele, yalıtılmamış kod olarak çalıştığını açıkça söyler, size URL'yi gösterir ve onaylamanızı ister. Bunu ciddiye alın. Üçüncü taraf eklenti arayüzü kimlik doğrulama hizmetlerini doğrudan açığa çıkarmaz ve yedek bir çubuk, yapılandırılmış kimlik doğrulama dışı kullanıcı arayüzü için yalnızca sınırlı yetenekler alır. Görsel eklentiler hâlâ kabuğun QML sahnesini paylaşır ve sıradan üst nesnelerde gezinebilir; tüm eklenti kodu ise kullanıcı hesabınızın ulaşabildiği her şeyle çalışır. Kimlik doğrulama durumu, bu hizmetler ulaşılabilir ana nesne grafiğinin dışında tutularak ayrıca korunur. Yalnızca çalıştırmaya razı olduğunuz depoları ekleyin ve etkinleştirmeden önce onları okuyun.

Yedek bir çubuk kurulu bileşenleri işleyebilir, ancak hizmet destekli üçüncü taraf bileşenlerin işlevselliği orada azalmış olabilir, çünkü çubuğun başka bir eklentinin canlı hizmet nesnesini istemesine izin verilmez. Böyle bir bileşenin eşlikçi hizmetine ihtiyacı varsa yerleşik `omarchy.bar` çubuğuna geri dönün.

Sonra depoyu bir hazırlık dizinine klonlar, manifest'i doğrular, başka bir eklenti o kimliği zaten sahipleniyorsa kurulumu reddeder ve onu `~/.config/omarchy/plugins/<id>/` içine taşır. `--enable` olmadan, onu şimdi açmak isteyip istemediğinizi sorar; hayır diyebilir ve önce gidip kodu okuyabilirsiniz. Bir çubuk bileşeninin nereye gideceğini söylemek için ona bir yerleşim verin — `--section tray`, `--index 2` veya başka bir bileşenden `--before`/`--after` — bu onu tam orada açar, soru sorulmaz. Eklentiden asla hiçbir şey çalıştırmaz, asla bir kurulum kancası yürütmez ve asla sudo istemez — dosyaları klonlar, manifest'i denetler ve IPC üzerinden bir biti çevirir.

Güncelleme, aynı kopyanın hızlı ileri çekilmesidir:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Kimlik verilmezse, sahip olduğunuz git ile yönetilen her eklentiyi günceller. Uygulamadan önce size farkı gösterir, hızlı ileri geçemeyeceği yerel değişiklikleriniz varsa güncellemeyi reddeder ve yeni sürüm doğrulamadan geçemezse geri alır.

```
omarchy plugin remove acme.weather
```

Kaldırma önce eklentiyi devre dışı bırakır, sonra bir git kopyasıysa onu siler (depo hâlâ üst kaynakta durur) veya bir sembolik bağlantıysa bağlantıyı kaldırır. Git deposu olmayan, elle yapılmış bir eklenti klasörü, düpedüz silinmek yerine eklentiler dizininin içindeki zaman damgalı bir yedeğe taşınır.

## Değiştirmek için yerleşik bir eklentiyi klonlama

Bu benim en sevdiğim kısım. Yerleşik bir bileşenin nasıl davrandığını değiştirmek istiyorsanız, `$OMARCHY_PATH` altındaki dosyaları düzenlemeyin — onlar pakete aittir ve bir sonraki güncelleme üzerlerine yazacaktır. Onun yerine klonlayın:

```
omarchy plugin clone omarchy.clock
```

Bu, eklentinin tamamını `~/.config/omarchy/plugins/dhh.clock` içine kopyalar (benim kullanıcı adım değil, sizinki), adını "Saatim" olarak değiştirir, etkinleştirir ve kabuğu yerleşik olandan sizin kopyanıza geçirir — mevcut bir çubuk bileşeninin konumunu ve ayarlarını koruyarak. Yeni dizini hemen `$EDITOR` içinde açmak için `--edit` ekleyin; menüdeki _Kurulum > Eklentiler > Eklentiyi Klonla_ sizin için tam bunu yapar.

Kullanıcı adı öneki, klonunuzun kimliğini sizinki yapar, yani onu paylaşmak başka hiç kimseninkiyle çakışmaz. Özgün yerleşik kimliğe yapılan çağrılar klonunuza yönlendirilir, bu yüzden `omarchy.clock` kimliğine atıfta bulunan hiçbir şeyin güncellenmesi gerekmez. Ve ortalığı batırırsanız, `omarchy plugin remove dhh.clock` yerleşik olanı geri getirir.

`~/.config/omarchy/plugins/` altındaki herhangi bir yere bir dosya kaydetmek eklenti kodunu otomatik olarak yeniden yükler, yani düzenleyiciyi açık bırakıp değişikliklerinizin hayata geçişini izleyebilirsiniz.

## Kendi eklentinizi yazma

Bir eklenti, bir `manifest.json` ve biraz QML içeren bir dizindir. Manifest, `schemaVersion: 1`, bir `id`, `name`, `version`, bir veya daha fazla `kinds` ve her tür için QML dosyasını işaret eden bir `entryPoints` nesnesi bildirir:

| Tür | Ne olduğu |
|------|------------|
| `bar-widget` | Aktif çubuğun bir bölüme bırakabileceği bir bileşen |
| `panel` | Kalıcı veya çağrılan yüzen bir pencere |
| `overlay` | Tam ekran bir kaplama |
| `menu` | Çağrılan bir menü yüzeyi |
| `service` | Kullanıcı arayüzü olmayan başsız bir tekil hizmet |
| `bar` | Yerleşik olanın yerini alan tam bir çubuk |

Bir eklenti aynı anda birkaç tür bildirebilir — medya eklentisi hem bir `service` hem de bir `bar-widget` eklentisidir. Çubuk bileşenleri, bir görünen ad, bir kategori, isteğe bağlı bir `defaultSection` ve çubukta birden fazla olmasının anlamlı olup olmadığını söyleyen `allowMultiple` içeren fazladan bir `barWidget` bloğu alır. Çoğu bileşen bunu `false` olarak ayarlar; aralayıcılar ve göstergeler `true` olarak ayarlar.

Herhangi bir şeyi yayımlamadan önce onu denetleyin:

```
omarchy plugin validate ./my-plugin
```

Bu, kabuğun yükleme zamanında yaptığı denetimlerin aynısını çalıştırır: şema sürümü, gerekli alanlar, ayrılmış olmayan bir kimlik, güvenli göreli yollar olan ve gerçekten var olan giriş noktaları, sahiplendiğiniz her tür için bir giriş noktası ve klasörün içinde hiçbir yerde sembolik bağlantı olmaması.

Eklenti geliştirme için [kabuk referansına](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ve [birinci taraf eklenti kataloğuna](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md) bakın.

## Sizinkini dünyayla paylaşma

Beğendiğiniz bir şey yaptığınızda, onu herkese açık bir git deposuna koyun. Dağıtım mekanizmasının tamamı budur — sonra herkes URL'nize karşı `omarchy plugin add` çalıştırabilir ve saniyeler içinde onu çalışır durumda elde edebilir.

İnsanların onu gerçekten bulmasına yardımcı olmak için [plugins.omarchy.org](https://plugins.omarchy.org) adresinde listeleyin. Burası Omarchy kabuk eklentileri için pazar yeridir ve yazmak üzere olduğunuz bileşeni birinin zaten yapıp yapmadığını merak ettiğinizde bakılacak ilk yerdir. Başlamadan önce ona göz atın!
