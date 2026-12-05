# Geçişler, Boşta Kalma ve Ekran Koruyucu

Günden güne değiştirdiğiniz şeylerin çoğu aslında bir ayar değildir. Bir saatliğine açıp sonra tekrar kapattığınız bir moddur: gece geç saatlere kadar çalışırken gece ışığı, sunum yaparken rahatsız etme, bir şey izlerken uyanık kalma. Omarchy bunlara geçişler diyor ve hepsi aynı şekilde çalışır — bir kısayol tuşu, bir menü girişi ve bir komut, hepsi aynı anahtara basar.

### Geçiş menüsü

`Super + Ctrl + O` doğrudan _Trigger > Toggle_ menüsünü açar ya da Omarchy menüsünden (`Super + Space`) oraya yürüyebilirsiniz. O listedeki her şey, durumun nerede tutulduğunu düşünmeden çevirebileceğiniz bir anahtardır. Masaüstünün nasıl göründüğüne dair anahtarlar hemen yanında, _Appearance_ altında durur.

Terminalden, aynı anahtarlar `omarchy toggle <thing>` şeklindedir. Bütün grubu görmek için tek başına `omarchy toggle` çalıştırın.

| Geçiş | Kısayol Tuşu | Komut |
| ------ | ------ | ------- |
| Gece ışığı | — | `omarchy toggle nightlight` |
| Bildirimleri sessize al | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Uyanık kal (boşta kilidi yok) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Çökme yakalama | — | `omarchy toggle crash-capture` |
| Ekran koruyucu | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) tema senkronizasyonu | — | `omarchy toggle theme sync` |
| Menü çubuğu | `Super + Shift + Space` | `omarchy toggle bar` |
| Tam ekran masaüstü (çubuk yok, boşluk yok) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasyonlar, bulanıklık ve gölgeler | — | `omarchy toggle animations` |
| Dokunmatik yüzey | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Dokunmatik ekran | — | `omarchy device touchscreen` |
| Askıya al | — | `omarchy toggle suspend` |
| Hibrit GPU | — | `omarchy device gpu hybrid` |

Dokunmatik yüzey, dokunmatik ekran ve hibrit GPU anahtarları Toggle altında değil, _Trigger > Hardware_ (`Super + Ctrl + H`) altında yaşar, çünkü yalnızca o donanıma gerçekten sahipseniz görünürler. Dokunmatik yüzey ve dokunmatik ekran olanlar bir Hyprland yeniden yüklemesinden sağ çıkar — devre dışı bırakılan aygıtın adı, Hyprland'ın başlangıçta tekrar devre dışı bırakmak için okuduğu küçük bir durum dosyasına kaydedilir.

_Appearance_, menü çubuğunu ve animasyonları barındırır, ayrıca `omarchy toggle` komutları olmayan ama aynı şekilde davranan birkaç şeyi de barındırır: çubuktaki pil yüzdesi, varsayılan çalışma alanı düzeni ve _Windows_ altında, pencere boşlukları (`Super + Shift + Backspace`) ve 1 pencereli kare en boy oranı (`Super + Ctrl + Backspace`).

Hyprland'ın çizecek bir GPU'su olmadığında ve bunun yerine CPU üzerinde render yaptığında (llvmpipe), GPU'su henüz desteklenmeyen Mac'lerde olduğu gibi, çoğu sanal makinede veya bir grafik sürücüsü yüklenemediğinde, Omarchy o oturum için animasyonları, bulanıklığı ve gölgeleri kapatır ve bunu size bir kez bir bildirimle söyler. _Appearance > Animations On_ onları geri getirir ve Omarchy bunu sonraki oturumlar için de hatırlar.

Bunların çoğu yalnızca `~/.local/state/omarchy/toggles/` altında bir bayrak dosyasıdır. Bir script'te birine göre dallanmak isterseniz, `omarchy-toggle-enabled` sizi aramaya göndermek yerine size bir çıkış kodu verir:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Bayraklar kapalı durum için adlandırılır — `screensaver-off`, `suspend-off`, `bar-off` — bu yüzden varlıkları özelliğin devre dışı olduğu anlamına gelir.

### Çubuktaki göstergeler

Bir mod açıkken, üst çubuğun ortasında saatin yanında küçük bir glif alırsınız. Bu, göstergeler widget'ıdır ve ekran kaydını, bekleyen hatırlatıcıları, gece ışığını, rahatsız etme modunu ve uyanık kalmayı taşır, ayrıca parolasız sudo veya parolasız giriş açıkken ya da birisi uzak bir oturuma bağlıyken uyarılar da taşır.

Etkin olmayan göstergeler gizlidir. Etkin olanların hemen yanında, gizli olanların oturacağı yerde üzerine gelin, soluk bir şekilde belirirler, böylece kısayol tuşunu bilmeden birine tıklayıp açabilirsiniz. Etkin birine tıklamak onu tekrar kapatır. Hepsini her zaman görmek isterseniz, `~/.config/omarchy/shell.json` içindeki `omarchy.indicators` girişinde `alwaysShow` değerini `true` olarak ayarlayın — çubuk widget'larının nasıl yapılandırıldığı için bkz. [üst çubuk](05-the-top-bar.md).

### Gece ışığı

Gece ışığı ekranı 4000K'ye ısıtır ve tekrar çevirmek onu 6500K'ye geri getirir. Geçiş menüsünden (`Super + Ctrl + O`) veya `omarchy toggle nightlight` ile çevirin. hyprsunset tarafından sürülür ve zaten çalışmıyorsa geçiş onu sizin için başlatır.

Varsayılan olarak hyprsunset ekranınıza hiçbir şey yapmaz. `~/.config/hypr/hyprsunset.conf`, siz sıcaklık isteyene kadar ekranın dokunulmamış kalması için tam olarak bir kimlik profiliyle gelir. Saate göre geçiş yapmasını tercih ederseniz, bunu bir zaman profiliyle değiştirin:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ardından `~/.config/hypr/autostart.lua` dosyasına `o.launch_on_start("hyprsunset")` ekleyerek hyprsunset'i girişte başlatın. Geçiş tarafından kullanılan 4000K/6500K çifti sabittir, bu yüzden farklı bir sıcaklık isterseniz gideceğiniz yer yapılandırma dosyasıdır.

### Rahatsız etme

`Super + Ctrl + Alt + ,` bildirimleri sessize alır. Açıkken hiçbir toast açılmaz ve üstü çizili zil göstergesi, masaüstünün neden sessizleştiğini hatırlatmak için çubukta oturur.

Ancak hiçbir şey kaybolmaz. Sessize alınan bildirimler geri tutulur: son birkaçını `Super + Shift + Alt + ,` ile tekrar ekrana getirin. Geri kalanı için bkz. [bildirimler](10-notices.md).

Üç tür mesaj yine de geçer: az önce yaptığınız bir şey için Omarchy'nin kendi onay toast'ları ("Theme changed", "Screenshot saved"), komut satırından gönderilen kritik uyarılar ve doğrulama kodları. Önünüze çıkmak için her şeyi kritik olarak işaretleyen sohbet uygulamaları buna hak kazanmaz.

### Boşta Kalma

Omarchy kabuğu boşta kalma davranışının sahibidir ve zamanlamalar `~/.config/omarchy/shell.json` içinde üst düzey bir `idle` bloğudur:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Her iki sayı da boşta kaldığınız andan itibaren sayılan saniyelerdir — birbirinden değil. Yani varsayılanlarla, ekran koruyucu iki buçuk dakika sonra gelir ve kilit ekranı, ekran koruyucu çalışmış olsun ya da olmasın, beş dakikada devralır. Dosyayı kaydedin ve kabuk yeni zamanlamaları hemen alır.

Kilit son tarihinden önce ekran koruyucuyu kapatırsanız, bu etkinlik sayılır ve bekleyen kilit iptal edilir. Makinenize göz attığınız için kilitlenmezsiniz.

Boşta kilitlemeyi tamamen durdurmak için, `Super + Ctrl + I` — veya `omarchy toggle idle` — uyanık kalmayı açar ve kahve fincanı göstergesi çubukta görünür. Uzun bir sunumdan veya izlemek istediğiniz bir derlemeden önce basılacak olan budur. Normale dönmek için tekrar basın. `omarchy toggle idle status`, bir script'ten ihtiyacınız olursa mevcut durumu JSON olarak yazdırır.

Bu, güçle değil, kilitleme ve ekran koruyucuyla ilgilidir. Askıya alma ve hazırda bekletmenin [sistem uykusu](36-system-sleep.md) içinde kendi kurulumu vardır.

### Ekran koruyucu

Omarchy'nin ekran koruyucusu, monitör başına bir örnek olmak üzere rastgele metin efektleriyle çalışan ASCII sanatıdır. Herhangi bir tuş veya fare hareketi ondan çıkar.

İsteğe bağlı olarak _System > Screensaver_ (`Super + Esc`) üzerinden başlatabilirsiniz; bu, boşta ekran koruyucuyu kapattıysanız bile onu zorla açar. Varsayılan olarak ona bağlı bir kısayol tuşu yoktur.

Doğrudan çalışmaktan kilitli duruma geçmeyi tercih ederseniz, boşta olanı kapatan şey `omarchy toggle screensaver` komutudur. Herhangi bir tuş, tıklama, kaydırma veya fare hareketi onu kapatır.

Çizdiği logo, _Appearance > Branding > Screensaver_ altında değiştirebileceğiniz sizindir. Bir png veya svg yükleyin ve Omarchy onu ASCII'ye dönüştürür. Bkz. [markalama](41-branding.md).

### Kilit ekranı

`Super + Ctrl + L` makineyi kilitler. Bu, Omarchy kabuğundan kilit ekranını çalıştırır, ekranı karartır, parolanızı yanlış alfabede yazmamanız için klavye düzeninizi ilkine sıfırlar ve — çalıştırıyorsanız — çıkış yolunda 1Password'ü kilitler.

Kilit ekranı bir parola alır ve bir parmak izi ayarladıktan sonra onu da alır. Bu ve kimlik doğrulamanın diğer yolları [donanım kimlik doğrulaması](37-hardware-authentication.md) içinde ele alınır.
