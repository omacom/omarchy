# Instalowanie i usuwanie oprogramowania

Omarchy opiera się na Archu, który ma niesamowite bogactwo oprogramowania spakowanego i gotowego do instalacji. Są dwa źródła: oficjalne repozytoria Archa oraz Arch User Repository (AUR), gdzie społeczność pakuje niemal wszystko pozostałe.

Wszystko przechodzi przez menu Omarchy (`Super + Space`):

| Co chcesz zrobić | Menu | Terminal |
| --- | --- | --- |
| Zainstalować oficjalny pakiet | _Zainstaluj > Pakiet_ | `omarchy pkg add [package]` |
| Zainstalować z AUR | _Zainstaluj > AUR_ | |
| Usunąć pakiet | _Usuń > Pakiet_ | `omarchy pkg drop [package]` |

Każda pozycja menu otwiera listę pakietów i filtruje ją w przybliżeniu na bieżąco, w miarę jak piszesz. Aby usunąć aplikację, którą widać w siatce aplikacji, jest szybszy sposób: zobacz [odinstalowywanie aplikacji](#uninstalling-an-app). Usunięcie pakietu usuwa też ogólnosystemowe pliki konfiguracyjne, które ten pakiet zainstalował, oraz wszelkie automatycznie zainstalowane zależności, których nie potrzebuje żaden inny pakiet. Twoje własne ustawienia dla niego, w Twoim katalogu domowym, zostają.

Pamiętaj tylko, że AUR nie jest weryfikowane przez zespół Archa. Jest jak RubyGems albo npm. Każdy może coś wgrać.

Menu _Zainstaluj_ ma też instalatory jednym kliknięciem dla popularnych wyborów, skonfigurowane tak, aby pasowały do Omarchy: zobacz [przeglądarki](18-browsers.md), [narzędzia deweloperskie](31-development-tools.md), [AI](32-ai.md), [aplikacje i usługi komercyjne](22-commercial-apps-services.md), [aplikacje webowe](19-web-apps.md) oraz [gry](23-gaming.md). Aby pozbyć się oprogramowania, z którym przyszło Omarchy, zobacz [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy nie konfiguruje Flatpaka od razu po instalacji, ponieważ niemal wszystko jest już dostępne jako pakiet Archa lub AUR, a te są utrzymywane w aktualności przez tę samą aktualizację co reszta systemu. Ale niektóre aplikacje są dostępne tylko jako Flatpak, a dodanie go wymaga jednego polecenia:

```
omarchy install flatpak
```

Po tym `flatpak install` działa tak jak wszędzie indziej, a aplikacje pojawiają się w menu Omarchy i w siatce aplikacji obok wszystkiego innego. Nie obejmują ich własne aktualizacje Omarchy, więc co jakiś czas samodzielnie uruchamiaj `flatpak update`. NVIDIA GeForce NOW, w _Zainstaluj > Gry_, jest dostępne jako Flatpak i konfiguruje to za Ciebie.

## AppImages

AppImage to pojedynczy plik, który jest całą aplikacją. Nie ma nic do instalowania: nadaj mu uprawnienia do wykonywania i uruchom go.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Jeśli zgłasza problem z FUSE, uruchom go z dodanym `--appimage-extract-and-run` albo zainstaluj brakujący element za pomocą `omarchy pkg add fuse2`.

Nie będzie go w menu Omarchy ani w siatce aplikacji i aktualizuje się sam albo wcale. Jeśli ta sama aplikacja jest w AUR, to zwykle lepsza droga.

## Odinstalowywanie aplikacji

Najszybszy sposób na usunięcie aplikacji to zrobienie tego z siatki aplikacji (`Super + Alt + Space`): kliknij aplikację prawym przyciskiem myszy albo zaznacz ją i naciśnij `Delete`. Działa to niezależnie od tego, czy pochodzi ona z pakietu, z Flatpaka, czy jest jedną z Twoich [aplikacji webowych](19-web-apps.md).

Większość tego, co instalujesz przez menu _Zainstaluj_, ma odpowiadającą pozycję w _Usuń_, a _Usuń > Pakiet_ zajmie się wszystkim pozostałym.
