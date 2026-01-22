# LaTeX 논문 템플릿 상세 사용 가이드

> **VS Code + EndNote 환경에서 논문을 작성하는 동료들을 위한 완전 가이드**

---

## 목차

1. [환경 설정](#1-환경-설정)
2. [프로젝트 구조 이해하기](#2-프로젝트-구조-이해하기)
3. [VS Code에서 LaTeX 사용하기](#3-vs-code에서-latex-사용하기)
4. [이 템플릿의 설정 정보](#4-이-템플릿의-설정-정보)
5. [EndNote 연동 완벽 가이드](#5-endnote-연동-완벽-가이드)
6. [Word ↔ LaTeX 워크플로우](#6-word--latex-워크플로우)
7. [LaTeX → Word 자동 변환](#7-latex--word-자동-변환)
8. [그림/표/수식 작성법](#8-그림표수식-작성법)
9. [저널 제출 시 템플릿 전환](#9-저널-제출-시-템플릿-전환)
10. [고급 팁 & 트릭](#10-고급-팁--트릭)
11. [문제 해결 완전 가이드](#11-문제-해결-완전-가이드)

---

## 1. 환경 설정

### 1.1 LaTeX 배포판 설치 (필수)

LaTeX은 **컴파일러**가 별도로 필요합니다. VS Code는 편집기일 뿐입니다.

만약 이미 vs코드 세팅이 되어 있다면,
https://zehonyi21.tistory.com/36 << 여기 들어가서 따라 설치하는게 편할겁니다.

#### Windows 사용자

**Option 1: TeX Live (권장)**
1. [TeX Live 다운로드](https://www.tug.org/texlive/acquire-netinstall.html)
2. `install-tl-windows.exe` 실행
3. **Full scheme** 선택 (4~5GB, 설치 1~2시간)
4. 설치 후 재부팅

**Option 2: MiKTeX**
1. [MiKTeX 다운로드](https://miktex.org/download)
2. 설치 시 "Install missing packages: Yes" 선택
3. 컴파일할 때마다 필요한 패키지 자동 다운로드

> **추천**: 처음 사용자는 TeX Live가 더 안정적입니다.

#### macOS 사용자

**MacTeX**
1. [MacTeX 다운로드](https://www.tug.org/mactex/)
2. `.pkg` 파일 실행하여 설치 (7GB)
3. 설치 후 터미널에서 확인:
   ```bash
   pdflatex --version
   ```

#### Linux 사용자

```bash
# Ubuntu/Debian
sudo apt-get install texlive-full

# Fedora
sudo dnf install texlive-scheme-full

# Arch
sudo pacman -S texlive-most
```

### 1.2 VS Code 설정

#### (A) VS Code 설치
- [공식 사이트](https://code.visualstudio.com/)에서 다운로드

#### (B) LaTeX Workshop 확장 설치

1. VS Code 실행
2. 왼쪽 Extensions 아이콘 클릭 (`Ctrl+Shift+X`)
3. "LaTeX Workshop" 검색
4. **James Yu**가 만든 확장 설치 (다운로드 수백만+)

#### (C) 권장 추가 확장

- **Code Spell Checker**: 영문 맞춤법 검사
- **LTeX**: 문법 검사 (LanguageTool 기반)
- **PDF Viewer**: 더 나은 PDF 미리보기

#### (D) VS Code 설정 (선택사항)

`Ctrl+,` (설정) → `settings.json` 편집:

```json
{
  "latex-workshop.latex.autoBuild.run": "onSave",
  "latex-workshop.view.pdf.viewer": "tab",
  "latex-workshop.latex.clean.subfolder.enabled": true,
  "latex-workshop.latex.autoClean.run": "onBuilt",
  "editor.wordWrap": "on",
  "editor.fontSize": 14
}
```

**설명**:
- `onSave`: 저장할 때마다 자동 컴파일
- `tab`: PDF를 VS Code 탭에서 열기
- `autoClean`: 보조 파일 자동 정리

---

## 2. 프로젝트 구조 이해하기

### 2.1 각 파일의 역할

```
template/
├── main.tex              ← [핵심] 여기서 컴파일, 문서 구조 정의
├── macros.tex            ← [설정] 패키지/매크로/스타일 설정
├── references.bib        ← [참고문헌] EndNote에서 export
├── sections/             ← [본문] 실제 내용 작성하는 곳
│   ├── 00-abstract.tex
│   ├── 01-introduction.tex
│   ├── 02-relatedwork.tex
│   ├── 03-methods.tex
│   ├── 04-experiments.tex
│   ├── 05-results.tex
│   ├── 06-discussion.tex
│   └── 07-conclusion.tex
├── figures/              ← [그림] 이미지 파일 저장
├── tables/               ← [표] 복잡한 표를 별도 파일로 (선택)
├── README.md             ← 빠른 시작 가이드
└── GUIDE.md              ← 이 파일
```

### 2.2 왜 이렇게 분리하나요?

#### 장점 1: 협업이 쉬움
- 여러 사람이 동시에 다른 섹션 작업 가능
- Git 같은 버전 관리 도구와 충돌 최소화

#### 장점 2: 저널 전환이 쉬움
- `main.tex`의 `\documentclass`만 바꾸면 됨
- 본문(`sections/`)은 전혀 건드릴 필요 없음

#### 장점 3: 유지보수가 쉬움
- 어디에 무엇이 있는지 명확
- 특정 섹션만 찾아서 수정 가능

### 2.3 작업 흐름 (일반적인 경우)

```
1. main.tex 열기 (제목/저자 수정)
   ↓
2. sections/00-abstract.tex 작성
   ↓
3. sections/01-introduction.tex 작성
   ↓
4. sections/03-methods.tex 작성
   ↓
5. figures/ 폴더에 그림 추가
   ↓
6. sections/에서 \includegraphics로 그림 삽입
   ↓
7. EndNote에서 references.bib export
   ↓
8. sections/에서 \cite{key} 인용
   ↓
9. main.tex 컴파일 → PDF 확인
   ↓
10. 저널 정해지면 main.tex documentclass 변경
```

---

## 3. VS Code에서 LaTeX 사용하기

### 3.1 프로젝트 열기

1. VS Code 실행
2. `File → Open Folder...`
3. `template/` 폴더 선택 (main.tex가 있는 폴더)
4. 왼쪽 Explorer에서 `main.tex` 클릭

### 3.2 컴파일하기

#### 방법 1: 자동 컴파일 (권장)
- 아무 `.tex` 파일이나 수정
- `Ctrl+S` (저장)
- 1~2초 후 자동으로 컴파일 시작

#### 방법 2: 수동 컴파일
- `Ctrl+Alt+B` (빌드 단축키)
- 또는 `Ctrl+Shift+P` → "LaTeX Workshop: Build LaTeX project"

#### 방법 3: 특정 레시피로 컴파일
- `Ctrl+Shift+P` → "LaTeX Workshop: Build with recipe"
- 보통 "latexmk" 또는 "pdflatex → biber → pdflatex × 2" 선택

### 3.3 PDF 보기

#### 자동으로 열리는 경우
- 컴파일 성공하면 오른쪽에 PDF 탭이 자동으로 생성됨

#### 수동으로 열기
- `Ctrl+Alt+V` (PDF 뷰어 열기)
- 또는 왼쪽 Explorer에서 `main.pdf` 우클릭 → "Open with VS Code"

#### PDF와 코드 동기화 (SyncTeX)
- PDF에서 `Ctrl+클릭` → 해당하는 `.tex` 코드 위치로 이동
- 코드에서 `Ctrl+Alt+J` → PDF에서 해당 위치로 이동

### 3.4 에러 확인하기

#### 하단 패널 활용
- **PROBLEMS 탭**: 에러/경고 목록
- **OUTPUT 탭**: LaTeX Workshop 선택 → 상세 로그

#### 빨간 밑줄
- 코드에 빨간 밑줄이 생기면 마우스 올려서 에러 메시지 확인

#### 컴파일 멈췄을 때
- `Ctrl+Shift+P` → "LaTeX Workshop: Kill LaTeX compiler process"

---

## 4. 이 템플릿의 설정 정보

> **이 섹션은 이 템플릿에 적용된 커스터마이징 정보를 설명합니다.**

### 4.1 한글 지원 설정

이 템플릿은 **한글과 영문을 모두 지원**하도록 설정되어 있습니다.

#### 적용된 설정:

**`macros.tex` 파일**:
```latex
% Korean language support
\usepackage{kotex}
```

**`.vscode/settings.json` 파일**:
- **컴파일러**: pdfLaTeX 대신 **XeLaTeX** 사용
- XeLaTeX는 Unicode를 완벽 지원하여 한글, 중국어, 일본어 등 모든 언어 사용 가능

```json
"latex-workshop.latex.recipes": [
  {
    "name": "xelatex",
    "tools": ["xelatex"]
  }
]
```

#### 사용 방법:

한글과 영문을 자유롭게 섞어서 사용 가능:

```latex
\section{서론}
이 논문은 deep learning 기법을 활용한 연구입니다.
```

> **중요**: 영문 전용 논문을 작성하더라도 XeLaTeX는 문제없이 작동합니다!

### 4.2 비활성화된 ChkTeX 경고

ChkTeX는 LaTeX 코드 스타일을 검사하는 린터(linter)입니다.
이 템플릿에서는 **불필요하거나 과도한 경고**를 비활성화했습니다.

#### 비활성화된 경고 목록:

**`.vscode/settings.json`에서 설정**:

```json
"latex-workshop.linting.chktex.exec.args": [
  "-wall",      // 모든 경고 활성화
  "-n19",       // Warning 19 비활성화
  "-n22",       // Warning 22 비활성화
  "-n24",       // Warning 24 비활성화
  "-e16",       // Error 16 제외
  "-q"          // 조용한 모드
]
```

#### 각 경고의 의미:

| 경고 번호 | 설명 | 비활성화 이유 |
|---------|------|-------------|
| **Warning 19** | 따옴표 스타일 경고<br>`"` 대신 `` ` `` 사용 권장 | 한글/유니코드 따옴표 허용 위해 |
| **Warning 22** | 정규 표현식 관련 경고 | 불필요한 경고 |
| **Warning 24** | `\label` 뒤 공백/줄바꿈 경고 | 현대 LaTeX에서는 문제없음 |

#### 경고를 다시 활성화하려면:

`.vscode/settings.json`에서 해당 `-n번호` 라인을 제거하세요:

```json
// Warning 24를 다시 활성화하려면 -n24를 제거
"latex-workshop.linting.chktex.exec.args": [
  "-wall",
  "-n19",
  "-n22",
  // "-n24",  // 이 줄을 주석 처리하거나 삭제
  "-e16",
  "-q"
]
```

### 4.3 자동 컴파일 설정

이 템플릿은 **파일 저장 시 자동으로 컴파일**되도록 설정되어 있습니다.

#### 설정 위치:

VS Code 기본 설정 (사용자가 변경하지 않았다면 기본값):
```json
"latex-workshop.latex.autoBuild.run": "onSave"
```

#### 자동 컴파일 비활성화:

작업 중 자동 컴파일이 방해된다면 VS Code 설정에서 변경:

```json
// .vscode/settings.json에 추가
"latex-workshop.latex.autoBuild.run": "never"
```

수동 컴파일: `Ctrl+Alt+B`

### 4.4 PDF 뷰어 설정

기본적으로 PDF는 VS Code 내부 탭에서 열립니다.

#### 외부 PDF 뷰어 사용하려면:

```json
// .vscode/settings.json에 추가
"latex-workshop.view.pdf.viewer": "external"
```

#### SyncTeX (PDF ↔ 코드 동기화):

- **PDF → 코드**: `Ctrl+클릭` (PDF에서)
- **코드 → PDF**: `Ctrl+Alt+J` (코드에서)

### 4.5 프로젝트 파일 구조

```
template/
├── main.tex                    # 메인 파일 (여기서 컴파일)
├── macros.tex                  # 패키지 및 매크로 설정
├── references.bib              # 참고문헌 (EndNote export)
├── sections/                   # 본문 내용
│   ├── 00-abstract.tex
│   ├── 01-introduction.tex
│   ├── 02-relatedwork.tex
│   ├── 03-methods.tex
│   ├── 04-experiments.tex
│   ├── 05-results.tex
│   ├── 06-discussion.tex
│   └── 07-conclusion.tex
├── figures/                    # 그림 파일
├── tables/                     # 표 파일 (선택)
├── .vscode/                    # VS Code 설정
│   └── settings.json           # 프로젝트별 설정
├── convert-to-word.bat         # Windows용 Word 변환 스크립트
├── convert-to-word.sh          # macOS/Linux용 Word 변환 스크립트
├── README.md                   # 빠른 시작 가이드
└── GUIDE.md                    # 이 파일
```

### 4.6 컴파일 프로세스

#### 기본 컴파일 (XeLaTeX):

```bash
xelatex main.tex
```

#### 참고문헌 포함 전체 컴파일:

```bash
xelatex main.tex
bibtex main
xelatex main.tex
xelatex main.tex
```

VS Code에서는 이 과정이 자동으로 처리됩니다 (Recipe 사용).

---

## 5. EndNote 연동 완벽 가이드

### 4.1 EndNote → BibTeX 기본 내보내기

#### Step 1: EndNote 설정
1. EndNote 실행
2. `Edit → Output Styles → Open Style Manager`
3. "BibTeX Export" 찾아서 체크박스 활성화
4. Close

#### Step 2: 참고문헌 내보내기
1. EndNote 라이브러리에서 내보낼 항목 선택
   - 전체: `Ctrl+A`
   - 특정 폴더: 왼쪽 그룹에서 선택 후 항목 선택
2. `File → Export...`
3. 설정:
   - **Output Style**: BibTeX Export
   - **파일 이름**: `references.bib`
   - **저장 위치**: `template/` 폴더 (main.tex와 같은 위치)
4. Save

### 4.2 Cite Key 관리 전략

#### 문제점
EndNote가 자동 생성하는 cite key는 가독성이 낮습니다:
- 나쁜 예: `RN123`, `ref4567`

#### 해결책 1: EndNote에서 Label 필드 수정

1. EndNote에서 참고문헌 선택
2. 오른쪽 패널에서 **Label** 필드 찾기
3. 수동으로 변경: `kim2021retrieval`, `smith2023cnn`
4. 다시 Export

#### 해결책 2: .bib 파일 직접 수정 (비권장)

Export 후 텍스트 에디터로 `references.bib` 열어서 수정:

```bibtex
% 변경 전
@article{RN123,
  title = {Deep Learning for Vision},
  author = {Kim, Minsoo},
  year = {2021}
}

% 변경 후
@article{kim2021deep,
  title = {Deep Learning for Vision},
  author = {Kim, Minsoo},
  year = {2021}
}
```

**단점**: EndNote에서 다시 export하면 덮어씌워짐

#### 해결책 3: 자동화 스크립트 (고급)

Python 등으로 .bib 파일의 cite key를 일괄 변경하는 스크립트 작성 가능

### 4.3 LaTeX에서 인용하기

#### 기본 인용 명령어

```latex
% 텍스트 인용 (이름이 문장의 일부)
\citet{kim2021deep}은 딥러닝 기법을 제안했다.
% 출력: Kim (2021)은 딥러닝 기법을 제안했다.

% 괄호 인용 (문장 끝)
선행 연구에 따르면 딥러닝이 효과적이다~\citep{kim2021deep}.
% 출력: ...효과적이다 (Kim, 2021).

% 다중 인용
\citep{kim2021deep, smith2023cnn, lee2020gan}
% 출력: (Kim, 2021; Lee, 2020; Smith, 2023)

% 저자명만
\citeauthor{kim2021deep}
% 출력: Kim

% 연도만
\citeyear{kim2021deep}
% 출력: 2021
```

#### Numeric 스타일 (숫자 인용)

`macros.tex`에서 `style=numeric`으로 변경하면:

```latex
\cite{kim2021deep}
% 출력: [1]

\cite{kim2021deep,smith2023cnn}
% 출력: [1,2] 또는 [1-2]
```

### 4.4 참고문헌 업데이트 워크플로우

#### 논문 작성 중 참고문헌이 추가/변경되는 경우

1. EndNote에서 새 참고문헌 추가/수정
2. `File → Export...` → `references.bib` 다시 export (덮어쓰기)
3. VS Code에서 `main.tex` 저장 (재컴파일)
4. PDF에서 참고문헌 목록 확인

#### 자동화 (고급)

EndNote에서 변경사항이 있을 때마다 자동으로 export하도록 설정 가능:
- EndNote의 "Auto-Export" 기능 활용
- 또는 파일 감시 스크립트 작성

---

## 5. Word ↔ LaTeX 워크플로우

### 5.1 왜 Word와 병행하나요?

#### 장점
- **초안 작성**: Word가 더 빠르고 직관적
- **공동 작업**: 동료가 LaTeX를 모를 수 있음
- **피드백 수집**: Track Changes 기능 활용

#### 단점
- **동기화 문제**: 어느 쪽이 최신인지 혼란
- **수식 변환**: Word 수식을 LaTeX로 변환 필요

### 5.2 권장 워크플로우

#### 방법 1: Word는 초안, LaTeX는 정본

```
1. Word로 빠르게 초안 작성 (문단 단위)
   ↓
2. 문단마다 [ID] 태그 붙이기
   예: [INT-P1], [INT-P2]
   ↓
3. LaTeX sections/ 파일에 복사-붙여넣기
   ↓
4. LaTeX 코드로 정리 (수식, 인용, 그림 등)
   ↓
5. 이후 수정은 LaTeX에서만 진행
```

#### 방법 2: 섹션별로 번갈아 작업

```
서론: Word 작성 → LaTeX 정리
관련연구: Word 작성 → LaTeX 정리
방법론: LaTeX 직접 작성 (수식 많음)
실험: LaTeX 직접 작성 (표 많음)
```

### 5.3 Word → LaTeX 변환 가이드

#### (A) 일반 텍스트
- 그대로 복사-붙여넣기 가능
- 특수문자 주의: `%`, `$`, `&`, `_`, `#` 등은 `\` 추가

```latex
% Word: 50% improvement
% LaTeX:
50\% improvement
```

#### (B) 수식

**간단한 수식**: Word 수식 복사 → [MathPix](https://mathpix.com/) 또는 Word 자체 LaTeX 변환

**복잡한 수식**: 처음부터 LaTeX로 작성 권장

```latex
% 인라인 수식
$x^2 + y^2 = z^2$

% 별도 줄 수식
\begin{equation}
E = mc^2
\end{equation}
```

#### (C) 인용

**Word에서 표시**:
```
<<CITE:kim2021deep>>
```

**LaTeX로 변환**:
```latex
\citep{kim2021deep}
```

**자동화**: Find & Replace로 일괄 변환 가능

#### (D) 문단 ID 유지

**Word**:
```
[INT-P1] First paragraph...
[INT-P2] Second paragraph...
```

**LaTeX**:
```latex
% [INT-P1]
First paragraph...

% [INT-P2]
Second paragraph...
```

---

## 7. LaTeX → Word 자동 변환

> **이 템플릿에는 LaTeX를 Word로 자동 변환하는 스크립트가 포함되어 있습니다!**

### 7.1 왜 Word 변환이 필요한가?

- 일부 학회는 **Word 파일만** 받음
- 공동 저자가 LaTeX를 모르는 경우
- Track Changes로 피드백 받기 위해
- 최종 편집을 Word에서 해야 하는 경우

### 7.2 Pandoc 설치

#### Windows

**Option 1: Chocolatey 사용** (권장)
```powershell
choco install pandoc
```

**Option 2: 수동 설치**
1. [Pandoc 다운로드](https://pandoc.org/installing.html)
2. `pandoc-xxx-windows-x86_64.msi` 다운로드
3. 실행하여 설치
4. 재부팅 또는 새 터미널 열기

#### macOS

```bash
brew install pandoc
```

#### Linux

```bash
# Ubuntu/Debian
sudo apt-get install pandoc

# Fedora
sudo dnf install pandoc

# Arch
sudo pacman -S pandoc
```

#### 설치 확인

```bash
pandoc --version
```

### 7.3 자동 변환 스크립트 사용

#### Windows 사용자

1. 프로젝트 폴더에서 `convert-to-word.bat` 더블클릭
2. 또는 명령 프롬프트에서:
   ```cmd
   convert-to-word.bat
   ```

#### macOS/Linux 사용자

터미널에서:
```bash
bash convert-to-word.sh
```

또는 실행 권한 부여 후:
```bash
chmod +x convert-to-word.sh
./convert-to-word.sh
```

### 7.4 변환 결과

**출력 파일**: `main.docx`

**자동 변환되는 요소**:
- ✅ 제목, 저자, 날짜
- ✅ 섹션 구조 (자동 번호 매기기)
- ✅ 본문 텍스트
- ✅ 수식 (Word 수식으로 변환)
- ✅ 그림 (자동 삽입)
- ✅ 표 (Word 표로 변환)
- ✅ 참고문헌 (인용 포함)
- ✅ 하이퍼링크

**수동 조정 필요한 요소**:
- ⚠️ 그림/표 위치 (미세 조정)
- ⚠️ 폰트/글꼴 크기
- ⚠️ 줄 간격
- ⚠️ 복잡한 수식 (일부)

### 7.5 수동 변환 (고급)

스크립트를 사용하지 않고 직접 변환:

```bash
pandoc main.tex \
    --bibliography=endnote/references.bib \
    --citeproc \
    --number-sections \
    -o main.docx
```

#### 추가 옵션:

```bash
# 목차 포함
pandoc main.tex --toc -o main.docx

# 특정 참고문헌 스타일
pandoc main.tex --csl=ieee.csl -o main.docx

# 템플릿 사용
pandoc main.tex --reference-doc=template.docx -o main.docx
```

### 7.6 변환 후 체크리스트

Word 파일을 열어서 확인:

- [ ] 제목/저자 정보 확인
- [ ] 섹션 번호 확인
- [ ] 모든 그림이 포함되었는지 확인
- [ ] 표 형식이 올바른지 확인
- [ ] 수식이 깨지지 않았는지 확인
- [ ] 참고문헌 목록 확인
- [ ] 인용 번호/형식 확인
- [ ] 전체 레이아웃 조정

### 7.7 문제 해결

#### "Pandoc is not installed"

→ Pandoc을 설치하고 시스템 재부팅

#### 수식이 깨짐

→ Pandoc은 대부분의 수식을 변환하지만, 매우 복잡한 수식은 수동 조정 필요

#### 그림이 안 나옴

→ 그림 경로 확인 (`figures/` 폴더에 있는지)

#### 참고문헌이 안 나옴

→ `endnote/references.bib` 파일이 존재하는지 확인
→ LaTeX에서 `\cite{}` 명령을 사용했는지 확인

### 7.8 참고문헌 파일 위치

이 템플릿에서는 참고문헌을 `endnote/` 폴더에 관리합니다:

```
template/
├── main.tex
├── endnote/
│   ├── references.bib       # 여기에 BibTeX 파일 저장
│   └── library.enl          # EndNote 라이브러리 (선택)
└── ...
```

**main.tex에서 참조**:
```latex
\bibliography{endnote/references}
```

**EndNote에서 Export 시**:
1. EndNote에서 `File → Export...`
2. 저장 위치: `endnote/references.bib`
3. Output Style: BibTeX Export

**장점**:
- EndNote 라이브러리와 BibTeX 파일을 한 곳에서 관리
- 프로젝트 구조가 깔끔
- 백업/공유 시 `endnote/` 폴더만 관리

**다른 위치 사용하려면**:
```latex
% main.tex에서
\bibliography{다른경로/references}
```

그리고 변환 스크립트도 수정:
```bash
# convert-to-word.sh에서
--bibliography=다른경로/references.bib
```

---

## 8. 그림/표/수식 작성법

### 8.1 그림 삽입 완벽 가이드

#### Step 1: 그림 파일 준비

**권장 형식**:
- **벡터**: `.pdf`, `.svg` (다이어그램, 플롯)
- **래스터**: `.png` (스크린샷, 사진)
- **피해야 할 형식**: `.jpg` (압축 손실), `.bmp` (용량 큼)

**해상도 권장**:
- PNG: 300 DPI 이상
- 그래프/플롯: 벡터(PDF) 권장

**파일명 규칙**:
- 소문자 + 하이픈: `overview-diagram.pdf`
- 공백/특수문자 피하기: ~~`Overview Diagram!.pdf`~~

#### Step 2: `figures/` 폴더에 저장

```
figures/
├── overview.pdf
├── architecture.png
├── result-graph.pdf
└── comparison.png
```

#### Step 3: LaTeX 코드 작성

```latex
\begin{figure}[t]
  \centering
  \includegraphics[width=0.9\linewidth]{overview}
  % 확장자는 생략 가능 (LaTeX가 자동으로 찾음)
  \caption{시스템 전체 구조도. 입력 데이터는 전처리 모듈을 거쳐...}
  \label{fig:overview}
\end{figure}
```

**옵션 설명**:
- `[t]`: 페이지 상단 배치 (top)
- `[b]`: 페이지 하단 (bottom)
- `[h]`: 현재 위치 근처 (here)
- `[p]`: 별도 페이지에 (page)
- `[H]`: 정확히 현재 위치 (float 패키지 필요)

**크기 조절**:
```latex
\includegraphics[width=0.5\linewidth]{fig}     % 50% 너비
\includegraphics[width=8cm]{fig}               % 절대 크기
\includegraphics[height=5cm]{fig}              % 높이 기준
\includegraphics[scale=0.8]{fig}               % 80% 축소
```

#### Step 4: 본문에서 참조

```latex
\cref{fig:overview}에서 보듯이, 우리의 시스템은...
% 출력: Figure 1에서 보듯이, 우리의 시스템은...
```

#### 고급: 서브피겨 (여러 그림 나란히)

```latex
\begin{figure}[t]
  \centering
  \begin{subfigure}[b]{0.45\linewidth}
    \includegraphics[width=\linewidth]{method-a}
    \caption{Method A}
    \label{fig:method-a}
  \end{subfigure}
  \hfill
  \begin{subfigure}[b]{0.45\linewidth}
    \includegraphics[width=\linewidth]{method-b}
    \caption{Method B}
    \label{fig:method-b}
  \end{subfigure}
  \caption{두 방법의 비교. (a) Method A는..., (b) Method B는...}
  \label{fig:comparison}
\end{figure}
```

참조:
```latex
\cref{fig:comparison}은 두 방법을 비교한다.
\cref{fig:method-a}는 Method A를 보여준다.
```

### 8.2 표 작성 완벽 가이드

#### 기본 표

```latex
\begin{table}[t]
\centering
\caption{실험 결과 비교}
\label{tab:results}
\begin{tabular}{lcc}
\toprule
Method & Accuracy (\%) & Speed (ms) \\
\midrule
Baseline A & 85.2 & 120 \\
Baseline B & 87.5 & 98 \\
Ours & \textbf{91.3} & \textbf{85} \\
\bottomrule
\end{tabular}
\end{table}
```

**열 정렬**:
- `l`: 왼쪽 정렬
- `c`: 가운데 정렬
- `r`: 오른쪽 정렬
- `|`: 세로선 (권장하지 않음)

**화살표 추가** (높을수록/낮을수록):
```latex
Accuracy $\uparrow$ & Speed $\downarrow$
```

#### 복잡한 표 (열 병합)

```latex
\begin{table}[t]
\centering
\caption{다양한 데이터셋에서의 성능}
\label{tab:multi}
\begin{tabular}{l|cc|cc}
\toprule
& \multicolumn{2}{c|}{Dataset A} & \multicolumn{2}{c}{Dataset B} \\
Method & Acc & F1 & Acc & F1 \\
\midrule
Baseline & 85.2 & 83.1 & 78.4 & 76.2 \\
Ours & \textbf{91.3} & \textbf{89.7} & \textbf{84.5} & \textbf{82.3} \\
\bottomrule
\end{tabular}
\end{table}
```

#### 행 병합

```latex
\begin{tabular}{lcc}
\toprule
Category & Method & Accuracy \\
\midrule
\multirow{2}{*}{Traditional} & SVM & 75.2 \\
                              & RF & 78.4 \\
\multirow{2}{*}{Deep Learning} & CNN & 85.6 \\
                                & RNN & 87.3 \\
\bottomrule
\end{tabular}
```

#### 긴 표 (페이지 넘김)

```latex
\begin{longtable}{lcc}
\caption{전체 실험 결과} \label{tab:long} \\
\toprule
Method & Accuracy & Speed \\
\midrule
\endfirsthead

\multicolumn{3}{c}{\tablename\ \thetable\ -- 계속} \\
\toprule
Method & Accuracy & Speed \\
\midrule
\endhead

\midrule
\multicolumn{3}{r}{다음 페이지 계속...} \\
\endfoot

\bottomrule
\endlastfoot

Method 1 & 85.2 & 120 \\
Method 2 & 87.5 & 98 \\
... (100줄) ...
\end{longtable}
```

### 8.3 수식 작성 가이드

#### 인라인 수식

```latex
변수 $x$는 입력, $y$는 출력을 나타낸다.
손실 함수 $\mathcal{L}$을 최소화한다.
```

#### 별도 줄 수식 (번호 있음)

```latex
\begin{equation}
\label{eq:loss}
\mathcal{L}(\theta) = \frac{1}{N}\sum_{i=1}^{N} \ell(f_\theta(x_i), y_i)
\end{equation}

본문에서 참조: \cref{eq:loss}는 손실 함수를 정의한다.
```

#### 별도 줄 수식 (번호 없음)

```latex
\[
y = mx + b
\]
```

#### 여러 줄 수식 (정렬)

```latex
\begin{align}
x &= a + b \\
  &= c + d \\
  &= e
\end{align}
```

#### 경우 나누기

```latex
\begin{equation}
f(x) = \begin{cases}
  x^2 & \text{if } x \geq 0 \\
  -x  & \text{if } x < 0
\end{cases}
\end{equation}
```

#### 행렬

```latex
\begin{equation}
\mathbf{A} = \begin{bmatrix}
a_{11} & a_{12} \\
a_{21} & a_{22}
\end{bmatrix}
\end{equation}
```

#### 자주 쓰는 기호

```latex
% 그리스 문자
\alpha, \beta, \gamma, \theta, \lambda, \mu, \sigma
\Gamma, \Delta, \Theta, \Lambda

% 수학 기호
\sum, \prod, \int, \lim, \infty
\leq, \geq, \neq, \approx, \equiv

% 집합
\in, \notin, \subset, \subseteq, \cup, \cap
\mathbb{R}, \mathbb{C}, \mathbb{N}, \mathbb{Z}

% 함수
\sin, \cos, \tan, \log, \ln, \exp

% 화살표
\rightarrow, \leftarrow, \Rightarrow, \Leftarrow

% 기타
\cdot, \times, \pm, \mp, \nabla, \partial
```

---

## 9. 저널 제출 시 템플릿 전환

### 7.1 일반적인 저널 전환 프로세스

#### Step 1: 저널 요구사항 확인

저널 홈페이지 → "Author Guidelines" 확인:
- LaTeX 템플릿 제공 여부
- Document class 이름
- 참고문헌 스타일 (BibTeX .bst 파일)
- 특수 요구사항 (Highlights, Graphical abstract 등)

#### Step 2: Document Class 변경

`main.tex` 수정:

```latex
% 변경 전 (중립)
\documentclass[11pt,a4paper]{article}

% 변경 후 (저널별)
% Elsevier
\documentclass[review]{elsarticle}

% IEEE
\documentclass[journal]{IEEEtran}

% Springer LNCS
\documentclass{llncs}

% Nature
\documentclass{nature}
```

#### Step 3: 저널 패키지 추가

저널이 제공하는 `.cls`, `.sty` 파일을 프로젝트 폴더에 복사

#### Step 4: 참고문헌 스타일 조정

`macros.tex` 또는 `main.tex`에서:

```latex
% BibLaTeX 모드
\usepackage[style=저널스타일]{biblatex}

% BibTeX 모드
\bibliographystyle{저널제공.bst}
```

#### Step 5: 컴파일 & 확인

- PDF 생성 확인
- 레이아웃/폰트가 저널 샘플과 일치하는지 확인

### 7.2 주요 저널별 가이드

#### Elsevier (elsarticle)

```latex
% main.tex
\documentclass[review,12pt]{elsarticle}

% 저자 정보
\author[inst1]{First Author}
\author[inst2]{Second Author}
\address[inst1]{Institution 1}
\address[inst2]{Institution 2}

\begin{abstract}
...
\end{abstract}

\begin{keyword}
keyword1 \sep keyword2 \sep keyword3
\end{keyword}
```

**참고문헌**:
```latex
% macros.tex에서 biblatex 대신
\bibliographystyle{elsarticle-num}  % 숫자형
% 또는
\bibliographystyle{elsarticle-harv}  % 저자-연도형
```

#### IEEE (IEEEtran)

```latex
% main.tex
\documentclass[journal]{IEEEtran}

\title{Your Paper Title}
\author{First Author, Second Author
\thanks{F. Author is with Institution 1.}
\thanks{S. Author is with Institution 2.}}

\begin{document}
\maketitle

\begin{abstract}
...
\end{abstract}

\begin{IEEEkeywords}
keyword1, keyword2, keyword3
\end{IEEEkeywords}
```

**참고문헌**:
```latex
\bibliographystyle{IEEEtran}
```

#### Springer LNCS

```latex
% main.tex
\documentclass{llncs}

\begin{document}

\title{Your Paper Title}
\author{First Author \and Second Author}
\institute{
Institution 1 \\
\email{author1@email.com}
\and
Institution 2 \\
\email{author2@email.com}}

\maketitle

\begin{abstract}
...
\end{abstract}
```

**참고문헌**:
```latex
\bibliographystyle{splncs04}
```

### 7.3 저널 전환 체크리스트

- [ ] Document class 변경 완료
- [ ] 저자 정보 형식 변경
- [ ] 키워드 형식 변경
- [ ] 참고문헌 스타일 변경
- [ ] 그림/표 캡션 위치 확인 (위/아래)
- [ ] 섹션 번호 형식 확인
- [ ] 저널 요구 추가 섹션 작성 (Highlights 등)
- [ ] 컴파일 성공 확인
- [ ] PDF가 저널 샘플과 유사한지 확인

---

## 10. 고급 팁 & 트릭

### 8.1 매크로 활용

#### 자주 쓰는 용어 단축

`macros.tex`에 추가:
```latex
\newcommand{\methodname}{\textsc{MyMethod}\xspace}
\newcommand{\dataset}{\textit{MyDataset}\xspace}
```

사용:
```latex
\methodname은 \dataset에서 우수한 성능을 보였다.
```

나중에 이름 바꾸기 쉬움:
```latex
\newcommand{\methodname}{\textsc{BetterName}\xspace}
```

#### 수식 단축

```latex
\newcommand{\R}{\mathbb{R}}
\newcommand{\E}{\mathbb{E}}
\newcommand{\argmin}{\operatorname*{argmin}}

% 사용
$x \in \R^n$
$\theta^* = \argmin_\theta \E[\mathcal{L}]$
```

### 8.2 주석과 TODO

#### 일반 주석
```latex
% 이 부분은 나중에 수정
```

#### TODO 강조
```latex
\usepackage{todonotes}

\todo{실험 결과 추가}
\todo[inline]{전체 섹션 재작성 필요}
```

### 8.3 버전 관리 (Git)

#### .gitignore 설정

```gitignore
# LaTeX 보조 파일
*.aux
*.log
*.out
*.bbl
*.blg
*.fdb_latexmk
*.fls
*.synctex.gz
*.toc
*.lof
*.lot

# PDF (선택)
# main.pdf

# OS 파일
.DS_Store
Thumbs.db
```

#### 커밋 메시지 예시

```bash
git add sections/01-introduction.tex
git commit -m "Add problem statement to introduction"

git add figures/overview.pdf
git commit -m "Update system architecture diagram"
```

### 8.4 성능 최적화

#### 컴파일 속도 높이기

1. **Draft 모드** (그림 박스만 표시):
   ```latex
   \documentclass[draft]{article}
   ```

2. **특정 섹션만 컴파일**:
   ```latex
   % main.tex
   \includeonly{sections/03-methods}  % 이 섹션만 컴파일

   \begin{document}
   \include{sections/01-introduction}
   \include{sections/03-methods}  % 이것만 실제로 컴파일됨
   \end{document}
   ```

3. **latexmk 캐싱**: 자동으로 처리됨

---

## 11. 문제 해결 완전 가이드

### 7.1 컴파일 에러

#### "File `xxx.sty` not found"

**원인**: 패키지 미설치

**해결**:
```bash
# TeX Live
tlmgr install xxx

# MiKTeX
mpm --install=xxx
```

#### "Undefined control sequence"

**원인**: 명령어 오타 또는 패키지 미로드

**해결**:
- 오타 확인: `\inclue` → `\include`
- 필요한 패키지 추가: `\usepackage{amsmath}`

#### "Missing $ inserted"

**원인**: 수식 모드 밖에서 수식 명령 사용

**해결**:
```latex
% 잘못됨
x^2

% 올바름
$x^2$
```

### 7.2 참고문헌 문제

#### 인용이 [?] 또는 (??)로 표시

**원인 1**: .bib 파일이 없거나 위치 틀림
- ✅ `references.bib`가 `main.tex`와 같은 폴더에 있는지 확인

**원인 2**: cite key가 .bib에 없음
- ✅ `.bib` 파일 열어서 키 확인
- ✅ EndNote에서 다시 export

**원인 3**: biber/bibtex 실행 안됨
- ✅ 전체 재컴파일:
  ```bash
  pdflatex main
  biber main
  pdflatex main
  pdflatex main
  ```

#### 참고문헌 목록이 안 나옴

**원인**: 인용을 한 번도 안 함
- ✅ 본문에 최소 1개 `\cite{}` 필요

### 7.3 그림 문제

#### 그림이 안 나옴

**원인 1**: 파일명 오타 (대소문자 구분!)
```latex
% 잘못됨
\includegraphics{Overview.pdf}  % 실제 파일: overview.pdf

% 올바름
\includegraphics{overview}  % 확장자 생략 가능
```

**원인 2**: 경로 문제
- ✅ 그림이 `figures/` 폴더에 있는지 확인
- ✅ `macros.tex`에 `\graphicspath{{figures/}}` 있는지 확인

**원인 3**: 파일 형식 문제
- ✅ `.eps` 파일은 `pdflatex`에서 안됨 → PDF로 변환

#### 그림이 이상한 위치에

**원인**: LaTeX의 float 알고리즘

**해결**:
```latex
% 강제 위치 (float 패키지 필요)
\usepackage{float}
\begin{figure}[H]  % 정확히 여기
...
\end{figure}
```

### 7.4 한글 문제

#### 한글이 깨지거나 컴파일 안됨

**원인**: 이 템플릿은 영문 전용

**해결**:
1. `macros.tex`에 추가:
   ```latex
   \usepackage{kotex}
   ```

2. 컴파일러 변경:
   - pdfLaTeX → XeLaTeX 또는 LuaLaTeX
   - VS Code 설정:
     ```json
     "latex-workshop.latex.recipes": [
       {
         "name": "xelatex",
         "tools": ["xelatex"]
       }
     ]
     ```

### 7.5 VS Code 특정 문제

#### PDF가 자동으로 안 열림

**해결**:
```json
// settings.json
"latex-workshop.view.pdf.viewer": "tab",
"latex-workshop.view.pdf.internal.synctex.keybinding": "double-click"
```

#### 자동 컴파일이 안됨

**해결**:
```json
"latex-workshop.latex.autoBuild.run": "onSave"
```

#### SyncTeX가 안 됨

**해결**:
- PDF에서 `Ctrl+클릭`이 안되면:
  1. `main.synctex.gz` 파일 삭제
  2. 재컴파일

---

## 10. 추가 자료

### 공식 문서
- [LaTeX Project](https://www.latex-project.org/)
- [Overleaf Learn](https://www.overleaf.com/learn)
- [BibLaTeX Manual](https://ctan.org/pkg/biblatex)

### 도구
- [Detexify](http://detexify.kirelabs.org/): 기호 그려서 LaTeX 코드 찾기
- [Tables Generator](https://www.tablesgenerator.com/): 표 자동 생성
- [MathPix](https://mathpix.com/): 수식 이미지 → LaTeX 변환

### 커뮤니티
- [TeX StackExchange](https://tex.stackexchange.com/): Q&A
- [r/LaTeX](https://www.reddit.com/r/LaTeX/): Reddit 커뮤니티

---

**이 가이드로 논문 작성이 수월해지길 바랍니다! 🎓**

문제가 생기면 에러 메시지와 함께 동료나 온라인 커뮤니티에 질문하세요.
