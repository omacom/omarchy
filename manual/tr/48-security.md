# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_'da _Gerçek İş_ yapmak için kullanabileceğiniz bir işletim sistemi olacak şekilde tasarlandı. Dizüstü bilgisayarınızı kaybetmenin bir güvenlik acil durumuna yol açamayacağı bir sistem. İşte yaptıklarımız:

1. *Tam disk şifrelemesi her zaman açıktır*: Bu, verilerinizin fiziksel korunmasını sağlamak için en önemli adımdır. Bilgisayarınız kaybolur veya çalınırsa veriler, standart LUKS (Linux Unified Key Setup) kullanılarak tamamen şifrelenir.
2. *Güvenlik duvarı varsayılan olarak etkindir*: Gelen tüm trafik varsayılan olarak engellenir; birkaç istisna vardır: [LocalSend](https://localsend.org/) için 53317 numaralı bağlantı noktası; Docker köprü adresindeki (172.17.0.1) bilgisayarın kendi çözümleyicisine yapılan DNS sorguları; bunlar Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilir; ve yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlayan, ayrıca bilgisayarınızın adını orada duyuran çok noktaya yayın DNS (5353 numaralı bağlantı noktası). Bunların üzerine güvenlik duvarı, ping, yönlendiricinizden adres alma (DHCP) ve UPnP keşfi için UFW'nin standart izinlerini korur. ssh bile, _Kurulum > Güvenlik > SSHD_ yoluyla açana kadar kapalıdır; bu, SSH anahtarınızı yetkilendirir, parolayla oturum açmayı kapatır ve ancak ondan sonra 22 numaralı bağlantı noktasını açar (kaba kuvvete karşı hız sınırlamalıdır). Kapsayıcılarınızın yanlışlıkla dünyaya açılmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanarak Docker erişimini bile kısıtlarız.
3. *Arch her zaman en son güncellemelere sahiptir*: Omarchy'nin üzerine inşa edildiği alttaki dağıtım olan Arch, sürekli güncellenen bir dağıtımdır. Bu, herhangi bir pakette keşfedilen ve yamalanan herhangi bir güvenlik açığının `omarchy-update` kullanılarak hızlıca kurulabileceği anlamına gelir. Böylece her zaman her şeyin en son, en güvenli sürümlerini çalıştırırsınız.
4. *Omarchy kendi paketlerini ve yansısını korur*: Omarchy varsayılan olarak yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın, ayrıca Apple Silicon üzerinde Asahi ALARM'ın) paketlere ve kendi Omarchy Package Repository'sine güvenir. Yazılımı doğrudan AUR'dan kurabilirsiniz, ancak temel kurulum bunu yapmaz — yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.
5. *Cloudflare bizi DDoS'tan korur*: Omarchy dağıtım altyapısı — ISO'lar, Omarchy paketleri, Arch yansısı — Cloudflare'ın zorlu DDoS kalkanının arkasında korunur ve onların CDN'inde barındırılır. Bu, mükemmel bir kullanılabilirlik sağlar.

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parolanız vardır: biri önyüklemede sürücünün kilidini açar, diğeri oturum açarken ve `sudo` ile kullandığınızdır. Kurulum ikisini aynı yapar. Omarchy menüsündeki _Güncelle > Parola_, ikisini aynı anda değiştirir, böylece aynı kalırlar: geçerli sürücü parolasını, ardından yeni parolayı sorar, sürücününkini değiştirir ve sonra oturum açma parolanızı buna uyacak şekilde ayarlar. Sürücü şifrelemesi olmadan yalnızca oturum açma parolanızı değiştirir. Bir değişiklik yarıda kesilirse _Güncelle > Parola_'yı tekrar çalıştırın: sürücünün kilidini şimdi açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı buna ayarlar. Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy-drive-password` çalıştırın.

## Zaten kullandığınız bir makineyi başkasına verme

Makinenizi başkasına devredecekseniz yeniden kurulum yapmanız gerekmez. Omarchy menüsünde _Kaldır > Fabrika Ayarlarına Sıfırla_'yı çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın. Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini — ağ bağlantılarını, ana bilgisayar anahtarlarını ve her şeyi — temizler. Açıldığında karşınıza ilk önyüklemedeki kurulum sihirbazı gelir; yeni sahibinin kendi adını, parolasını ve şifreleme parolasını girmesi için hazırdır.

Kurulum programının aldığı temel anlık görüntüyü geri yükleyerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir. Ve eski kurulum programlarının izin verdiği gibi şifreleme olmadan kurulmuş bir sürücüde sıfırlama, güvenli silme değil silme işlemidir; bu yüzden veriler hassassa bunun yerine sıfırdan kurulum yapın.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz; en sık da bir AI agent sizin için uzun süreli sistem işleri yaparken. _Kurulum > Güvenlik > Parolasız Sudo_, erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim etkinken diğer menü çubuğu göstergelerinin yanında kırmızı bir uyarı simgesi görünür. Erişimi kapatmak için simgeye tıklayın veya komutu tekrar çalıştırın. Ayrıca `omarchy-sudo-passwordless 30` ile kendi dakika sayınızı (1 ile 1440 arasında) geçirebilir veya `omarchy-sudo-passwordless permanent` kullanabilirsiniz.

Süreli erişim, son tarihi aşan bir askıya alma durumundan devam edildikten hemen sonra da dahil olmak üzere otomatik olarak sona erer. Bilgisayarı yeniden başlatmak bunu erken bitirir. Kalıcı erişim yeniden başlatmalardan sonra da devam eder ve siz devre dışı bırakana kadar etkin kalır.

Omarchy'nin ayarlar paketini güncellemek veya kaldırmak, sona erme desteği değişmeden önce geçici bir izni sona erdirir. Komut bir yetkilendirme veya temizleme hatası bildirirse başka bir izin etkinleştirmeye çalışmadan önce bunu giderin; bir hata, parolasız erişimin etkin olmadığı anlamına gelmez.

Bu konuda net olun: bu açıkken, kullanıcınız olarak çalışan her şey sizden sorulmadan root olarak her şeyi yapabilir. İşte bütün mesele budur ve bütün risk de budur.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir agent'a teslim ettiğiniz bir makine. _Kurulum > Güvenlik > Parolasız Oturum Açma_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne yerleştirir, böylece makine **Sonraki önyükleme**, **Sonraki 3 önyükleme** veya **Her zaman** için doğrudan masaüstünüze önyükleme yapar. Uykudan uyanmak da parolanızı sormayı bırakır. Kapatmak için tekrar çalıştırın; bu, anahtarı diskten kaldırır.

Bu açıkken şifreleme makineyi onu ele geçiren birine karşı artık korumaz: anahtar makineyle birlikte gider. Yalnızca ihtiyacınız olduğu sürece açık bırakın.

## İmzalama Anahtarları

Tüm ISO imzaları ve Omarchy repo paketi için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` şeklindedir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve olası güncellemelerin sorunsuz bir şekilde sunulması için kullanılacaktır.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
