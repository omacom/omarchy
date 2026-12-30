# 브랜딩

화면 보호기와 정보 화면은 모두 텍스트 문자로 그려진 Omarchy 로고를 보여준다. 이를 회사 로고, 직접 만든 아트, 또는 몇 마디 문구로 교체할 수 있다. 둘 다 Omarchy 메뉴(`Super + Space`)의 _모양 > 브랜딩_에서 변경한다.

### 화면 보호기

화면 보호기의 로고는 _모양 > 브랜딩 > 화면 보호기_에서 변경한다. ASCII 로고이므로 텍스트를 직접 편집할 수 있지만, png 또는 svg 이미지를 넘겨주면 Omarchy가 ASCII로 변환해 준다. 꽤 멋지게 나온다.

![텍스트 문자로 Omarchy 로고를 애니메이션하는 화면 보호기](images/branding-screensaver.webp)

해당 메뉴에는 세 가지 항목이 있다:

- **텍스트 편집**은 편집기에서 `~/.config/omarchy/branding/screensaver.txt`를 연다. ASCII 아트, 이름, 욕설 등 원하는 것을 입력하거나 붙여 넣으면 된다. 저장하고 종료하면 화면 보호기가 즉시 실행되어 결과를 확인할 수 있다.
- **이미지에서 설정**은 png 또는 svg용 파일 선택기를 열고, 이를 ASCII로 변환한 뒤 결과를 보여준다. 사진보다 실루엣이 뚜렷한 로고가 훨씬 잘 나온다.
- **기본값 복원**은 Omarchy 로고를 되돌린다.

### 정보 화면

Omarchy 메뉴에서 여는 _정보_ 화면에도 _모양 > 브랜딩 > 정보_ 아래에 동일한 세 가지 옵션이 있으며, 작동 방식도 똑같다. 파일은 `~/.config/omarchy/branding/about.txt`이며, 변경할 때마다 정보 창이 나타난다. 정보 화면의 아트는 화면 전체를 채우는 것이 아니라 창 안에 들어가야 하므로 화면 보호기보다 더 작은 크기로 변환된다.

창이 열려 있는 동안 몇 초마다 밝은 흰색 빛의 띠가 아트를 가로질러 지나간다. 모든 문자가 한 열 너비인 한 직접 만든 아트에도 적용되며, _이미지에서 설정_으로 만든 것은 모두 그렇다. 이모지나 두 열 너비 문자로 만든 아트는 가만히 있고, 직접 만든 fastfetch 설정을 유지하는 경우 화면도 마찬가지다. 의도한 동작이며 버그가 아니다.

![하드웨어 및 소프트웨어 세부 정보 옆에 Omarchy 로고가 있는 정보 화면](images/branding-about.webp)

### 직접 이미지 변환하기

두 _이미지에서 설정_ 옵션은 모두 `omarchy transcode ascii`를 호출할 뿐이므로, 변환을 직접 제어하고 싶다면 직접 실행할 수 있다:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

터미널의 열과 행 단위인 `--width`와 `--height`, `braille`(기본값이며 훨씬 더 세밀함) 또는 `block` 중 하나인 `--mode`, 어떤 픽셀을 로고의 일부로 볼지 결정하는 백분율인 `--threshold`, 로고가 어두운 배경에 밝은 색일 때 사용하는 `--invert`를 받는다. 변환 결과가 덩어리로 나온다면 보통 threshold를 조정하면 된다.

### 로고 대신 문구 사용하기

`omarchy ascii`는 Omarchy 워드마크 자체를 그리는 데 쓰인 FIGlet 글꼴인 Delta Corps Priest 1로 텍스트를 그려주므로, 화면 보호기가 그림을 보여주는 대신 문구를 표시할 수 있다:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

텍스트를 인수로 받거나, 인수가 없으면 파이프에서 읽는다. 글꼴에는 문자와 공백만 있고 숫자나 구두점은 없으므로, 그 외의 것은 제외되며, 명령은 어떤 문자가 제외되었는지 알려준다.
