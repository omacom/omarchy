# Instalowanie i usuwanie oprogramowania

Omarchy opiera się na Archu, który ma niesamowite bogactwo oprogramowania spakowanego i gotowego do instalacji. Istnieją dwa źródła: oficjalne repozytoria Archa oraz Arch User Repository (AUR), w którym społeczność pakuje niemal wszystko inne.

Wszystko odbywa się przez menu Omarchy (`Super + Space`):

| Chcesz | Menu | Terminal |
| --- | --- | --- |
| Zainstalować oficjalny pakiet | _Zainstaluj > Pakiet_ | `omarchy pkg add [package]` |
| Zainstalować z AUR | _Zainstaluj > AUR_ | |
| Usunąć pakiet | _Usuń > Pakiet_ | `omarchy pkg drop [package]` |

Każda pozycja menu otwiera listę pakietów i filtruje ją w sposób rozmyty podczas pisania. Aby usunąć aplikację, którą widzisz w siatce aplikacji, istnieje szybszy sposób: zobacz [odinstalowywanie aplikacji](#uninstalling-an-app). Usunięcie pakietu usuwa również ogólnosystemowe pliki konfiguracyjne, które zainstalował, oraz wszelkie automatycznie zainstalowane zależności, których nie potrzebuje żaden inny pakiet. Twoje własne ustawienia dla niego, w Twoim katalogu domowym, pozostają.

Pamiętaj tylko, że AUR nie jest sprawdzane przez zespół Archa. Jest jak RubyGems czy npm. Każdy może coś przesłać.

Menu _Zainstaluj_ ma również instalatory jednym kliknięciem dla popularnych wyborów, skonfigurowane tak, aby pasowały do Omarchy: zobacz [przeglądarki](18-browsers.md), [narzędzia programistyczne](31-development-tools.md), [AI](32-ai.md), [komercyjne aplikacje i usługi](22-commercial-apps-services.md), [aplikacje webowe](19-web-apps.md) i [gry](23-gaming.md). Aby wyczyścić oprogramowanie, z którym dostarczono Omarchy, zobacz [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy nie konfiguruje Flatpaka od razu po instalacji, ponieważ niemal wszystko jest już pakietem Archa lub AUR, a te są utrzymywane na bieżąco przez tę samą aktualizację co reszta systemu. Ale niektóre aplikacje są dostępne tylko jako Flatpak, a dodanie go wymaga jednego polecenia:

```
omarchy install flatpak
```

Po tym `flatpak install` działa tak jak wszędzie indziej, a aplikacje pojawiają się w menu Omarchy i w siatce aplikacji obok wszystkiego innego. Nie są objęte własnymi aktualizacjami Omarchy, więc od czasu do czasu sam uruchom `flatpak update`. NVIDIA GeForce NOW, w _Zainstaluj > Gry_, jest dostępne jako Flatpak i konfiguruje to za Ciebie.

## AppImages

AppImage to pojedynczy plik, który jest całą aplikacją. Nie ma nic do instalowania: nadaj mu prawa wykonywania i uruchom go.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Jeśli zgłasza problem z FUSE, uruchom go z dodanym `--appimage-extract-and-run` lub zainstaluj brakujący element za pomocą `omarchy pkg add fuse2`.

Nie będzie go w menu Omarchy ani w siatce aplikacji, a aktualizuje się sam albo wcale. Jeśli ta sama aplikacja jest w AUR, to zwykle lepsza droga.

## Odinstalowywanie aplikacji

Najszybszym sposobem usunięcia aplikacji jest siatka aplikacji (`Super + Alt + Space`): kliknij aplikację prawym przyciskiem myszy albo wybierz ją i naciśnij `Delete`. Działa to niezależnie od tego, czy pochodzi z pakietu, z Flatpaka, czy jest jedną z Twoich [aplikacji webowych](19-web-apps.md).

Większość tego, co instalujesz przez menu _Zainstaluj_, ma odpowiadającą pozycję w _Usuń_, a _Usuń > Pakiet_ obsługuje wszystko inne. Odinstalowywanie aplikacji prosi o Twoje hasło i informuje Cię, gdy zniknie.
