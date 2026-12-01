# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_da _Gerçek İşler_ yapmak için kullanabileceğiniz bir işletim sistemi olmak üzere tasarlandı. Bir dizüstü bilgisayarı kaybetmenin bir güvenlik acil durumuna yol açamayacağı bir işletim sistemi. İşte yaptıklarımız:

1. *Tam disk şifrelemesi her zaman açık*: Bu, verilerinizin fiziksel korunmasını sağlamak için en önemli adımdır. Bilgisayarınız kaybolur veya çalınırsa, veriler standart LUKS (Linux Unified Key Setup) kullanılarak tamamen şifrelenir.
2. *Güvenlik duvarı varsayılan olarak etkin*: Gelen tüm trafik varsayılan olarak engellenir, birkaç istisna dışında: [LocalSend](https://localsend.org/) için 53317 numaralı port; bilgisayarın Docker köprü adresindeki (172.17.0.1) kendi çözümleyicisine yapılan DNS sorguları, Docker'ın konteynerlerine verdiği özel adres aralıklarından kabul edilir; ve çok noktaya yayın DNS'i (5353 numaralı port), bu da yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar ve ayrıca bilgisayarınızın adını orada anons eder. Bunların üzerine, güvenlik duvarı ping, yönlendiricinizden adres alma (DHCP) ve UPnP keşfi için UFW'nin standart izinlerini korur. ssh bile, _Kurulum > Güvenlik > SSHD_ üzerinden açana kadar kapalıdır; bu, SSH anahtarınızı yetkilendirir, şifreyle oturum açmayı kapatır ve ancak ondan sonra 22 numaralı portu açar (kaba kuvvete karşı hız sınırlı). Konteynerlerinizin yanlışlıkla dünyaya açılmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanarak Docker erişimini bile kilitliyoruz.
3. *Arch her zaman en son güncellemelere sahip*: Omarchy'nin üzerine inşa edildiği alttaki dağıtım olan Arch, sürekli güncellenen bir dağıtımdır. Bu, herhangi bir pakette keşfedilen ve yamalanan herhangi bir güvenlik açığının, `omarchy-update` kullanılarak hızla kurulabilir hale geldiği anlamına gelir. Bu şekilde her zaman her şeyin en son, en güvenli sürümlerini çalıştırırsınız.
4. *Omarchy kendi paketlerini ve yansısını korur*: Omarchy varsayılan olarak yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine dayanır. Yazılımı doğrudan AUR'dan kurabilirsiniz, ancak temel kurulum bunu yapmaz — yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.
5. *Cloudflare bizi DDoS'tan korur*: Omarchy dağıtım altyapısı — ISO'lar, Omarchy paketleri, Arch yansısı — Cloudflare'ın müthiş DDoS kalkanının arkasında korunur ve onların CDN'inde barındırılır. Bu, mükemmel kullanılabilirlik sağlar.

## Şifrelerinizi değiştirme

Şifreli bir kurulumda iki şifreniz vardır: açılışta sürücünün kilidini açan ve oturum açmak ve `sudo` için kullandığınız. Kurulum bunları aynı yapar. Omarchy menüsündeki _Güncelle > Şifre_, ikisini birden değiştirir, böylece aynı kalırlar: geçerli sürücü şifresini, ardından yeni şifreyi sorar, sürücününkini değiştirir ve ardından oturum açma şifrenizi onunla eşleşecek şekilde ayarlar. Sürücü şifrelemesi olmadan yalnızca oturum açma şifrenizi değiştirir. Bir değişiklik yarıda kesilirse, _Güncelle > Şifre_'yi tekrar çalıştırın: sürücünün kilidini şu anda açan şifreyi sorar, değişikliği tamamlar ve oturum açma şifrenizi ona ayarlar. Başka bir şifreli sürücünün şifresini değiştirmek için bir terminalde `omarchy-drive-password` çalıştırın.

## Zaten kullandığınız bir makineyi başkasına verme

Makinenizi başkasına veriyorsanız, yeniden kurmak zorunda değilsiniz. Omarchy menüsünde _Kaldır > Fabrika Sıfırlaması_'nı çalıştırın, onaylamak için `reset` yazın, sorulursa sürücü şifreleme şifrenizi girin ve yeniden başlatın. Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler — ağ bağlantıları, ana bilgisayar anahtarları ve hepsi. Geri gelen, ilk açılıştaki kurulum sihirbazıdır; yeni sahibinin kendi adını ve sürücü şifreliyse onun da kilidini açan bir şifreyi girmesi için hazırdır.

Yükleyicinin aldığı temel anlık görüntüyü geri yükleyerek çalışır, bu nedenle yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir. Ve eskiden yükleyicilerin izin verdiği gibi şifreleme olmadan kurulan bir sürücüde, sıfırlama güvenli bir silme değil bir silme işlemidir, bu nedenle veriler hassassa bunun yerine sıfırdan kurulum yapın.

## Şifresiz sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz, en sık da bir yapay zekâ ajanı sizin için uzun süreli bir sistem işini yaparken. _Kurulum > Güvenlik > Şifresiz Sudo_, erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim aktifken diğer menü çubuğu göstergelerinin yanında kırmızı bir uyarı simgesi görünür. Tıklayın veya kapatmak için komutu tekrar çalıştırın. `omarchy-sudo-passwordless 30` ile kendi dakikanızı (1 ile 1440 arasında) da geçirebilir veya `omarchy-sudo-passwordless permanent` kullanabilirsiniz.

Süreli erişim, son tarihi geçen bir askıya alma durumundan devam ettikten hemen sonra da dahil olmak üzere otomatik olarak sona erer. Bilgisayarı yeniden başlatmak bunu erken sonlandırır. Kalıcı erişim yeniden başlatmalardan sonra da kalır ve siz devre dışı bırakana kadar etkin kalır.

Omarchy'nin ayarlar paketini güncellemek veya kaldırmak, sona erme desteği değişmeden önce herhangi bir geçici yetkiyi sonlandırır. Komut bir yetkilendirme veya temizleme hatası bildirirse, başka bir yetkiyi etkinleştirmeye çalışmadan önce bunu çözün; bir hata, şifresiz erişimin etkin olmadığı anlamına gelmez.

Bu konuda net olun: açıkken, kullanıcınız olarak çalışan her şey, sorulmadan root olarak her şeyi yapabilir. Bütün mesele budur ve bütün risk de budur.

## Şifresiz oturum açma

Bazı makinelerin, disk şifresini yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir ajana verdiğiniz bir makine. _Kurulum > Güvenlik > Şifresiz Oturum Açma_, diskin kilidini açan bir anahtarı açılış görüntüsüne koyar, böylece makine **Sonraki açılış**, **Sonraki 3 açılış** veya **Her zaman** için doğrudan masaüstünüze açılır. Uykudan uyanmak da şifrenizi sormayı bırakır. Kapatmak için tekrar çalıştırın; bu, anahtarı diskten kaldırır.

Açıkken, şifreleme artık makineyi onu alan birine karşı korumaz: anahtar onunla birlikte gider. Yalnızca ihtiyacınız olduğu sürece açın.

## İmzalama Anahtarları

Tüm ISO imzaları ve Omarchy repo paketi için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` şeklindedir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve olası güncellemeleri sorunsuz bir şekilde dağıtmak için kullanılacaktır.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz, örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
