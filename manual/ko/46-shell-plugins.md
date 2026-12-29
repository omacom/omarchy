# 셸 플러그인

Omarchy 데스크톱에서 보는 거의 모든 것은 플러그인이다: 상단 바와 그 위의 각 위젯, 거기서 드롭다운되는 패널, 이모지 선택기와 클립보드 관리자 같은 전체 화면 오버레이, Omarchy 메뉴 자체, 잠금 화면, 그리고 배터리 상태를 감시하고 밤에 화면을 따뜻하게 해주는 백그라운드 서비스까지. 이들 모두는 Quickshell 기반으로 구축된 `omarchy-shell`이라는 하나의 상주 프로그램 안에서 실행된다.

그건 당신에게 중요하다. 데스크톱의 일부를 끄거나, 교체하거나, 다른 사람이 만든 것을 추가하거나, 직접 만들 수 있기 때문이다. Omarchy 소스 코드를 한 줄도 건드리지 않고 말이다.

두 종류가 있다:

- **내장 플러그인**은 Omarchy와 함께 제공되며 `$OMARCHY_PATH/shell/plugins/`에 있다. id는 모두 `omarchy.`로 시작한다. 예를 들어 `omarchy.clock`, `omarchy.network`, `omarchy.notifications`가 그렇다. 그 접두사는 예약되어 있어서, 다른 누구의 플러그인도 그 접두사를 주장할 수 없다.
- **서드파티 플러그인**은 당신이 직접 추가하는 모든 것이다. 당신의 실험이든 온라인에서 찾은 무언가든 상관없다. `~/.config/omarchy/plugins/`에 위치하며, 내장 플러그인보다 셸에 대한 더 제한된 뷰를 받는다.

## 보유한 플러그인 확인하기

```
omarchy plugin list
```

이는 모든 플러그인을 id, 활성화 여부, 내장인지 서드파티인지, kinds, 표시 이름과 함께 출력한다. 다른 무언가에 입력으로 넣으려면 `--json`을 추가하라.

## 플러그인 켜고 끄기

Omarchy 메뉴(`Super + Space`)의 _Setup > Plugins_를 사용하라. 거기에는 Enable, Disable, Add, Clone, Remove가 있으며, 각 항목마다 해당 동작에 의미 있는 플러그인만 제공하는 선택기가 있다. 또는 터미널에서:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

바 자체는 끌 수 없는 플러그인이다. 바는 항상 정확히 하나만 존재하므로, 다른 바를 활성화해서 교체한다. 위젯이 바의 어디에 위치하는지는 [상단 바](09-the-top-bar.md)에서 다룬다.

Omarchy의 데스크톱 인증 프롬프트(Polkit)는 당신이 잠금 해제 상태임을 확인하기 위해 잠금 화면을 필요로 한다. 작동하는 대체품 없이 `omarchy.lock`을 비활성화하면, 데스크톱을 사용 중이더라도 프롬프트를 표시하지 않고 요청을 거부한다. `omarchy plugin enable omarchy.lock`을 실행하고 작업을 다시 시도하라. 이는 터미널에서 `sudo`가 작동하는 방식에는 영향을 주지 않는다.

## 다른 사람이 만든 플러그인 추가하기

Omarchy 셸 플러그인을 위한 마켓플레이스인 [plugins.omarchy.org](https://plugins.omarchy.org)에서 시작하라. 서드파티 플러그인은 루트에 `manifest.json`이 있는 git repo일 뿐이므로, URL로 _Setup > Plugins > Add_ 또는 터미널에서 추가한다:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

무언가를 하기 전에, URL을 보여주고 확인을 요청한다. 진지하게 받아들여라: 플러그인은 데스크톱 내부에서 실행되는 샌드박스 없는 코드로, 당신의 사용자 계정으로 접근할 수 있는 모든 것에 접근할 수 있다. Omarchy는 인증 서비스를 서드파티 플러그인이 닿을 수 없게 막아두지만, 벽은 그뿐이다. 실행해도 괜찮다고 판단한 repo만 추가하고, 활성화하기 전에 코드를 읽어라.

플러그인을 추가하는 것은 파일을 복사하는 것만 한다. repo를 다운로드하고, 유효한 플러그인인지 검사하고, 다른 플러그인이 이미 같은 id를 주장하면 거부하고, `~/.config/omarchy/plugins/<id>/`로 이동시킨다. 플러그인의 어떤 것도 실행하지 않고, install hook도 실행하지 않으며, sudo를 요청하지도 않는다. `--enable` 없이 추가하면 지금 켤지 물어보며, 아니라고 답하고 먼저 코드를 읽으러 갈 수 있다.

바 위젯이 어디에 갈지 지정하려면 placement를 제공하라: `--section tray`, `--index 2`, 또는 다른 위젯을 기준으로 `--before`/`--after`. 그러면 묻지 않고 바로 그 위치에 켜진다.

### 업데이트

```
omarchy plugin update acme.weather
omarchy plugin update
```

id가 없으면 git으로 추가한 모든 플러그인을 업데이트한다. 적용 전에 diff를 보여주고, fast-forward할 수 없는 로컬 변경이 있으면 업데이트를 거부하며, 새 버전이 검증에 실패하면 롤백한다.

### 제거

```
omarchy plugin remove acme.weather
```

제거는 먼저 플러그인을 비활성화한 뒤, git에서 온 것이면 삭제하고(repo는 여전히 온라인에 있다), symlink이면 링크를 해제한다. git repo가 없는 손으로 만든 플러그인 폴더는 완전히 삭제하는 대신 plugins 디렉터리 안에 타임스탬프가 붙은 백업으로 이동한다.

## 수정할 내장 플러그인 복제하기

이 부분이 내가 가장 좋아하는 부분이다. 내장 위젯의 동작 방식을 바꾸고 싶다면 `$OMARCHY_PATH` 아래 파일들을 편집하지 마라. 그 파일들은 패키지 소유이며 다음 업데이트가 덮어쓴다. 대신 복제하라:

```
omarchy plugin clone omarchy.clock
```

이는 전체 플러그인을 `~/.config/omarchy/plugins/dhh.clock`(내 사용자 이름이 아니라 당신의 사용자 이름)으로 복사하고, 이름을 "My Clock"으로 바꾸고, 활성화한 뒤, 셸을 내장 플러그인에서 당신의 복사본으로 전환하며, 기존 바 위젯의 위치와 설정을 유지한다. `--edit`를 추가하면 새 디렉터리를 `$EDITOR`에서 바로 열 수 있는데, 메뉴의 _Setup > Plugins > Clone_이 당신을 위해 해주는 것이 바로 이것이다.

사용자 이름 접두사는 복제본의 id를 당신의 것으로 유지하므로, 공유해도 다른 누구의 것과도 충돌하지 않는다. `omarchy.clock`을 참조하던 모든 것은 당신의 복제본으로 라우팅되므로, 다른 무언가를 업데이트할 필요가 없다. 그리고 엉망으로 만들었다면, `omarchy plugin remove dhh.clock`이 내장 플러그인을 되돌려놓는다.

`~/.config/omarchy/plugins/` 아래 어디든 파일을 저장하면 플러그인이 자동으로 다시 로드되므로, 편집기를 열어둔 채 변경 사항이 적용되는 것을 지켜볼 수 있다.

## 직접 만들기

플러그인은 `manifest.json`과 약간의 QML로 이루어진 디렉터리다. QML은 Quickshell 인터페이스가 작성되는 언어다. manifest는 `schemaVersion: 1`, `id`, `name`, `version`, 하나 이상의 `kinds`, 그리고 각 kind에 대한 QML 파일을 가리키는 `entryPoints` 객체를 선언한다:

| Kind | What it is |
|------|------------|
| `bar-widget` | 활성 바가 섹션에 넣을 수 있는 컴포넌트 |
| `panel` | 상주하거나 호출되는 플로팅 창 |
| `overlay` | 전체 화면 오버레이 |
| `menu` | 호출되는 메뉴 서피스 |
| `service` | UI가 없는 헤드리스 싱글톤 |
| `bar` | 내장 바를 대체하는 전체 바 |

플러그인은 한 번에 여러 kinds를 선언할 수 있다: 미디어 플러그인은 `service`이자 `bar-widget`이다. 바 위젯은 표시 이름, 카테고리, 선택적 `defaultSection`, 그리고 바에 두 개 이상 두는 것이 의미 있는지를 나타내는 `allowMultiple`을 가진 추가 `barWidget` 블록을 받는다. 대부분의 위젯은 이를 `false`로 설정하고, 스페이서와 인디케이터는 `true`로 설정한다.

무엇이든 게시하기 전에 검사하라:

```
omarchy plugin validate ./my-plugin
```

이는 셸이 로드 시점에 수행하는 것과 같은 검사를 실행한다: 스키마 버전, 필수 필드, 예약되지 않은 id, 안전하고 실제로 존재하는 상대 경로인 진입점, 주장한 모든 kind에 대한 진입점, 그리고 폴더 내부 어디에도 symlink가 없는지 여부다.

플러그인 개발에 대해서는 [shell 레퍼런스](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md)와 [first-party 플러그인 카탈로그](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md)를 보라.

### 서드파티 플러그인이 할 수 있는 것과 할 수 없는 것

- 서드파티 플러그인은 인증 서비스에 직접 접근하지 않고, 자체 서비스와 라이프사이클로 범위가 제한된 인터페이스를 받는다. 시각적 플러그인은 여전히 셸의 QML 씬을 공유하고, 모든 플러그인 코드는 당신의 사용자 계정으로 접근할 수 있는 모든 권한으로 실행된다.
- 내장 플러그인의 복제본은 원본이 필요로 했던 구성 및 UI 호출만 유지한다.
- 대체 바는 설치된 위젯을 표시할 수 있지만, 자체 백그라운드 서비스에 의존하는 서드파티 위젯은 거기서 기능이 제한될 수 있다. 바가 다른 플러그인의 라이브 서비스를 요청할 수 없기 때문이다. 그런 위젯이 동반 서비스가 필요하다면 내장 `omarchy.bar`로 다시 전환하라.

### 활성화 상태가 저장되는 방식

활성화 상태는 `~/.config/omarchy/shell.json`에 저장된다. 서드파티 플러그인은 그 파일 어딘가에 id가 나타날 때 정확히 활성화된다: 바 레이아웃 항목, `plugins[]`의 항목, 또는 `bar.id`로서다. 바 위젯이 아닌 내장 플러그인은 반대다: 기본적으로 켜져 있으며, `disabledPlugins[]`에 목록에 올려야만 꺼진다.

## 내가 만든 플러그인을 세상에 공유하기

마음에 드는 것을 만들었다면 공개 git repo에 넣어라. 그게 전체 배포 메커니즘이다: 그러면 누구나 당신의 URL에 대해 `omarchy plugin add`를 실행하고 몇 초 만에 실행할 수 있다.

사람들이 실제로 찾을 수 있도록 [plugins.omarchy.org](https://plugins.omarchy.org)에 등록하라. 당신이 만들려는 위젯을 누군가 이미 만들었는지 궁금할 때 가장 먼저 살펴봐야 할 곳이기도 하다. 시작하기 전에 둘러봐라!
