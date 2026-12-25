# 소프트웨어 설치 및 제거

Omarchy는 Arch를 기반으로 하며, 설치할 준비가 된 방대한 소프트웨어가 패키지로 제공됩니다. 출처는 두 곳입니다. 공식 Arch 저장소와, 커뮤니티가 그 외 거의 모든 것을 패키지로 제공하는 Arch User Repository(AUR)입니다.

모든 작업은 Omarchy 메뉴(`Super + Space`)를 통해 이루어집니다.

| 원하는 작업 | 메뉴 | 터미널 |
| --- | --- | --- |
| 공식 패키지 설치 | _Install > Package_ | `omarchy pkg add [package]` |
| AUR에서 설치 | _Install > AUR_ | |
| 패키지 제거 | _Remove > Package_ | `omarchy pkg drop [package]` |

각 메뉴 항목은 패키지 목록을 열고, 입력하는 내용에 따라 퍼지 필터링합니다. 앱 그리드에서 볼 수 있는 앱을 제거하려면 더 빠른 방법이 있습니다. [앱 제거하기](#uninstalling-an-app)를 참조하세요. 패키지를 제거하면 해당 패키지가 설치한 시스템 전체 설정 파일과, 다른 패키지가 더 이상 필요로 하지 않는 자동 설치된 종속성도 함께 제거됩니다. 홈 디렉터리에 있는 개인 설정은 그대로 남습니다.

다만 AUR은 Arch 팀의 검증을 거치지 않는다는 점을 기억하세요. RubyGems나 npm과 같습니다. 누구나 업로드할 수 있습니다.

_Install_ 메뉴에는 Omarchy에 맞게 설정된, 자주 선택되는 항목들을 위한 원클릭 설치 프로그램도 있습니다. [브라우저](18-browsers.md), [개발 도구](31-development-tools.md), [AI](32-ai.md), [상용 앱 및 서비스](22-commercial-apps-services.md), [웹 앱](19-web-apps.md), [게이밍](23-gaming.md)을 참조하세요. Omarchy와 함께 제공된 소프트웨어를 정리하려면 [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software)를 참조하세요.

## Flatpak

Omarchy는 기본적으로 Flatpak을 설정하지 않습니다. 거의 모든 것이 이미 Arch 또는 AUR 패키지로 제공되며, 시스템의 나머지 부분과 동일한 업데이트를 통해 최신 상태로 유지되기 때문입니다. 하지만 일부 앱은 Flatpak으로만 제공되며, 추가하는 데는 명령 하나면 됩니다.

```
omarchy install flatpak
```

그 이후에는 `flatpak install`이 다른 곳에서와 마찬가지로 작동하고, 앱이 다른 모든 앱과 함께 Omarchy 메뉴와 앱 그리드에 표시됩니다. Omarchy 자체 업데이트의 대상이 되지 않으므로, 가끔 직접 `flatpak update`를 실행하세요. _Install > Gaming_ 아래의 NVIDIA GeForce NOW는 Flatpak으로 제공되며, 이를 대신 설정해 줍니다.

## AppImages

AppImage는 앱 전체가 담긴 단일 파일입니다. 설치할 것이 없습니다. 실행 가능하게 만들고 실행하면 됩니다.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

FUSE에 대해 불평한다면 `--appimage-extract-and-run`을 추가하여 실행하거나, `omarchy pkg add fuse2`로 누락된 부분을 설치하세요.

Omarchy 메뉴나 앱 그리드에는 표시되지 않으며, 자체적으로 업데이트되거나 전혀 업데이트되지 않습니다. 같은 앱이 AUR에 있다면, 그쪽이 보통 더 좋은 경로입니다.

## 앱 제거하기

앱을 제거하는 가장 빠른 방법은 앱 그리드(`Super + Alt + Space`)에서 하는 것입니다. 앱을 마우스 오른쪽 버튼으로 클릭하거나, 선택한 후 `Delete`를 누르세요. 패키지에서 설치했든, Flatpak이든, [웹 앱](19-web-apps.md) 중 하나든 상관없이 작동합니다.

_Install_ 메뉴를 통해 설치하는 대부분의 항목에는 _Remove_ 아래에 대응하는 항목이 있으며, _Remove > Package_가 그 외 모든 것을 처리합니다.
