# 나눔폰트 설치 가이드

> 이 템플릿은 **나눔명조**를 기본 한글 폰트로 사용합니다.

---

## 🔍 폰트 설치 확인

나눔폰트가 이미 설치되어 있는지 확인하세요:

### Windows
1. `C:\Windows\Fonts` 폴더 열기
2. "NanumMyeongjo" 또는 "나눔명조" 검색

### macOS
1. Font Book 앱 실행
2. "NanumMyeongjo" 검색

### Linux
```bash
fc-list | grep -i nanum
```

---

## 📥 나눔폰트 설치

### Windows

#### 방법 1: 공식 사이트에서 다운로드 (권장)

1. [네이버 나눔글꼴 다운로드](https://hangeul.naver.com/font)
2. **나눔명조** 다운로드 버튼 클릭
3. 압축 해제 후 폰트 파일(`.ttf`) 선택
4. 우클릭 → **"모든 사용자용으로 설치"** 선택

#### 방법 2: Chocolatey (명령줄)

```powershell
choco install nanum-fonts-all
```

### macOS

#### 방법 1: Homebrew (권장)

```bash
brew tap homebrew/cask-fonts
brew install font-nanum-myeongjo
brew install font-nanum-gothic
```

#### 방법 2: 수동 설치

1. [네이버 나눔글꼴 다운로드](https://hangeul.naver.com/font)
2. 나눔명조 다운로드
3. `.ttf` 파일 더블클릭
4. "폰트 설치" 버튼 클릭

### Linux (Ubuntu/Debian)

```bash
sudo apt-get update
sudo apt-get install fonts-nanum fonts-nanum-extra
```

### Linux (Fedora)

```bash
sudo dnf install naver-nanum-fonts-all
```

### Linux (Arch)

```bash
sudo pacman -S ttf-nanum
```

---

## 🔄 설치 후 작업

### 1. 폰트 캐시 업데이트 (Linux만 해당)

```bash
fc-cache -fv
```

### 2. VS Code 재시작

폰트 설치 후 VS Code를 완전히 종료했다가 다시 시작하세요.

### 3. 컴파일 확인

`main.tex` 파일을 저장하여 컴파일하세요. 컴파일 로그에서 다음 메시지 확인:

**성공 (나눔명조 사용):**
```
Font family 'NanumMyeongjo' created...
```

**실패 (은바탕으로 대체):**
```
Nanum fonts not found. Using default kotex fonts (UnBatang).
```

---

## ❓ 문제 해결

### "Nanum fonts not found" 메시지가 계속 나옵니다

#### Windows
1. 폰트를 **모든 사용자용**으로 설치했는지 확인
2. 시스템 재부팅
3. VS Code 완전히 재시작

#### macOS
1. Font Book에서 폰트 활성화 확인
2. 터미널에서 확인:
   ```bash
   fc-list : family | grep -i nanum
   ```

#### Linux
1. 폰트 캐시 업데이트:
   ```bash
   sudo fc-cache -fv
   ```
2. 폰트 목록 확인:
   ```bash
   fc-list | grep -i nanum
   ```

### 폰트를 설치했는데도 적용되지 않습니다

`macros.tex` 파일을 열고 폰트 이름 확인:

```latex
\setmainfont{NanumMyeongjo}  % 이름이 정확한지 확인
```

시스템에 따라 폰트 이름이 다를 수 있습니다:
- `NanumMyeongjo`
- `Nanum Myeongjo`
- `나눔명조`

터미널/명령 프롬프트에서 정확한 이름 확인:

**Windows:**
```powershell
Get-ChildItem "C:\Windows\Fonts" | Select-String -Pattern "Nanum"
```

**macOS/Linux:**
```bash
fc-list | grep -i myeongjo
```

---

## 🔙 대체 폰트 사용

나눔폰트 설치가 어렵다면 은바탕을 계속 사용하세요:

`macros.tex`에서 나눔폰트 설정을 주석 처리:

```latex
% Korean font settings - using Nanum fonts
% If Nanum fonts are not installed, it will fall back to system default (UnBatang)
% \IfFontExistsTF{NanumMyeongjo}{%
%   \setmainfont{NanumMyeongjo}
%   \setsansfont{NanumGothic}
% }{%
%   \typeout{Nanum fonts not found. Using default kotex fonts (UnBatang).}
% }
```

은바탕도 학술 논문에 충분히 사용 가능합니다!

---

## 📚 참고 자료

- [네이버 나눔글꼴 공식 페이지](https://hangeul.naver.com/font)
- [나눔글꼴 라이선스](https://help.naver.com/service/30016/contents/18088?osType=PC&lang=ko) - 자유롭게 사용 가능 (OFL 라이선스)

---

**설치 후 문제가 있으면 README.md의 "문제 해결" 섹션을 참조하세요.**
