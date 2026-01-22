# LaTeX 논문 템플릿 (저널 제출용)

> **저널이 미정인 상태에서 논문을 작성하고, 나중에 저널이 정해지면 최소한의 수정으로 제출할 수 있는 템플릿입니다.**

---

## 📁 폴더 구조

```
template/
├── main.tex                # 메인 문서 (여기서 컴파일)
├── macros.tex              # 패키지/설정/매크로 모음
├── config/                 # 언어별 설정 파일
│   ├── lang-ko.tex         # 한글 설정 (XeLaTeX 필요)
│   └── lang-en.tex         # 영어 설정 (pdfLaTeX OK)
├── sections/               # 본문 섹션 파일들
│   ├── 00-abstract.tex
│   ├── 01-introduction.tex
│   ├── 02-relatedwork.tex
│   ├── 03-methods.tex
│   ├── 04-experiments.tex
│   ├── 05-results.tex
│   ├── 06-discussion.tex
│   └── 07-conclusion.tex
├── figures/                # 그림 파일 (.pdf, .png, .jpg)
├── tables/                 # 표 파일 (필요시 별도 .tex로 분리)
├── endnote/                # EndNote 라이브러리 및 BibTeX 파일
│   └── references.bib      # 참고문헌 (EndNote에서 export)
├── .vscode/                # VS Code 설정
│   └── settings.json       # XeLaTeX 자동 설정
├── convert-to-word.bat     # Windows용 Word 변환 스크립트
├── convert-to-word.sh      # macOS/Linux용 Word 변환 스크립트
├── README.md               # 이 파일 (빠른 시작)
├── GUIDE.md                # 상세 사용 설명서
└── INSTALL-FONTS.md        # 나눔폰트 설치 가이드
```

---

## 🚀 빠른 시작

### 1. 필수 프로그램 설치

#### (A) LaTeX 배포판 (컴파일 엔진)
- **Windows**: [TeX Live](https://www.tug.org/texlive/) 또는 [MiKTeX](https://miktex.org/)
- **macOS**: [MacTeX](https://www.tug.org/mactex/)
- **Linux**: TeX Live (패키지 매니저로 설치)

#### (B) VS Code + LaTeX Workshop 확장
1. [VS Code](https://code.visualstudio.com/) 설치
2. Extensions 탭에서 **LaTeX Workshop** 검색 후 설치

#### (C) 나눔폰트 설치 (한글 사용 시 권장)

이 템플릿은 **나눔명조**를 기본 한글 폰트로 사용합니다.

**Windows**:
- [네이버 나눔글꼴](https://hangeul.naver.com/font)에서 다운로드
- 폰트 파일 우클릭 → "모든 사용자용으로 설치"

**macOS**:
```bash
brew tap homebrew/cask-fonts
brew install font-nanum-myeongjo font-nanum-gothic
```

**Linux**:
```bash
sudo apt-get install fonts-nanum  # Ubuntu/Debian
```

> **참고**: 나눔폰트가 없으면 자동으로 은바탕(UnBatang)을 사용합니다. 은바탕도 충분히 사용 가능합니다!

### 2. 프로젝트 열기
1. VS Code에서 이 폴더(`template/`) 통째로 열기
2. `main.tex` 파일 열기
3. `Ctrl+S` (저장) → 자동으로 컴파일 시작

### 3. PDF 확인
- VS Code 오른쪽에 PDF 미리보기가 자동으로 나타남
- 파일 저장할 때마다 PDF가 자동 갱신됨

---

## ✍️ 논문 작성 워크플로우

### 언어 설정 (한글/영어 전환)

`macros.tex` 파일 상단에서 주석을 전환하세요:

```latex
% 한글 논문 (현재 기본값):
\input{config/lang-ko}    % Korean (requires XeLaTeX)
%\input{config/lang-en}   % English

% 영어 논문으로 변경:
%\input{config/lang-ko}
\input{config/lang-en}    % English (works with pdfLaTeX)
```

### 기본 원칙
- **본문은 `sections/*.tex` 파일에만 작성**
- **설정/패키지는 `macros.tex`에만 수정**
- **`main.tex`는 거의 건드리지 않음**

### 권장 작업 순서

1. **제목/저자 수정**: `main.tex`의 `\title`, `\author` 부분
2. **초록 작성**: `sections/00-abstract.tex`
3. **서론 작성**: `sections/01-introduction.tex`
4. **나머지 섹션 작성**: `sections/02-*.tex` 순서대로
5. **참고문헌 추가**: EndNote에서 `references.bib`로 export

---

## 📚 EndNote와 연동하기

### EndNote에서 BibTeX 파일 내보내기

1. EndNote 라이브러리 열기
2. 내보낼 참고문헌 선택 (전체 선택: `Ctrl+A`)
3. **File → Export**
   - Output Style: **BibTeX Export** 선택
   - File Name: `references.bib`
   - Save in: `endnote/` 폴더 선택
4. 기존 `endnote/references.bib` 파일 덮어쓰기

### 논문에서 인용하기

```latex
% 본문에서 인용
\citet{kim2021example}은 ...을 제안했다.
선행 연구에 따르면~\citep{smith2023example} ...

% authoryear 스타일: (Smith, 2023)
% numeric 스타일을 원하면 macros.tex에서 변경 가능
```

### 인용 키(cite key) 규칙 권장

EndNote에서 export할 때 인용 키가 자동 생성됩니다.
가능하면 **"첫저자성+연도+키워드"** 형식을 권장합니다:

- ✅ 좋은 예: `kim2021retrieval`, `smith2023cnn`
- ❌ 나쁜 예: `ref1`, `paper123`

---

## 🖼️ 그림 삽입하기

### 1. 그림 파일 준비
- `figures/` 폴더에 이미지 파일 저장
- 형식: `.pdf` (벡터), `.png`, `.jpg`
- 파일명 예: `overview.pdf`, `result-graph.png`

### 2. LaTeX에서 삽입

```latex
\begin{figure}[t]
  \centering
  \includegraphics[width=0.9\linewidth]{overview}  % 확장자 생략 가능
  \caption{시스템 전체 구조도}
  \label{fig:overview}
\end{figure}

% 본문에서 참조
\cref{fig:overview}에서 보듯이...
```

### 위치 옵션
- `[t]`: 페이지 상단
- `[b]`: 페이지 하단
- `[h]`: 현재 위치 근처
- `[p]`: 별도 페이지

---

## 📊 표 만들기

```latex
\begin{table}[t]
\centering
\caption{실험 결과 비교}
\label{tab:results}
\begin{tabular}{lccc}
\toprule
Method & Accuracy $\uparrow$ & Speed $\uparrow$ & Memory $\downarrow$ \\
\midrule
Baseline A & 85.2 & 120 & 512 \\
Baseline B & 87.5 & 98 & 768 \\
Ours & \textbf{91.3} & \textbf{135} & \textbf{480} \\
\bottomrule
\end{tabular}
\end{table}

% 본문에서 참조
\cref{tab:results}는 제안 방법의 성능을 보여준다.
```

---

## 🔢 수식 작성하기

### 인라인 수식
```latex
변수 $x$는 입력 데이터를 나타낸다.
```

### 별도 줄 수식 (번호 있음)
```latex
\begin{equation}
\label{eq:loss}
\mathcal{L}(\theta) = \sum_{i=1}^{N} \ell(f_\theta(x_i), y_i)
\end{equation}

% 본문에서 참조
\cref{eq:loss}의 손실 함수를...
```

### 별도 줄 수식 (번호 없음)
```latex
\[
y = mx + b
\]
```

---

## 🎯 컴파일 방법

### 자동 컴파일 (권장)
- LaTeX Workshop은 파일 저장 시 자동으로 컴파일합니다
- `Ctrl+S` 누르고 1~2초 기다리면 PDF 갱신

### 수동 컴파일
1. `Ctrl+Shift+P` (Command Palette)
2. "LaTeX Workshop: Build LaTeX project" 입력/선택

### 전체 재컴파일 (참고문헌 갱신 필요시)
1. `Ctrl+Shift+P`
2. "LaTeX Workshop: Build with recipe" → "latexmk" 선택

---

## 📄 Word로 변환하기

일부 학회나 저널은 Word 파일을 요구합니다. 이 템플릿에는 자동 변환 스크립트가 포함되어 있습니다!

### 1. Pandoc 설치 (처음 한 번만)

**Windows**:
```powershell
choco install pandoc
```
또는 [Pandoc 다운로드](https://pandoc.org/installing.html)에서 설치 파일 다운로드

**macOS**:
```bash
brew install pandoc
```

**Linux**:
```bash
sudo apt-get install pandoc  # Ubuntu/Debian
```

### 2. 변환 실행

**Windows**: `convert-to-word.bat` 더블클릭

**macOS/Linux**: 터미널에서 `bash convert-to-word.sh`

### 3. 결과 확인

`main.docx` 파일이 생성됩니다.
- ✅ 수식, 그림, 표, 참고문헌 자동 변환
- ⚠️ 레이아웃/폰트는 수동 조정 필요

자세한 내용은 `GUIDE.md`의 "LaTeX → Word 자동 변환" 섹션 참조

---

## 🔧 저널 제출 시 수정사항

### 저널이 정해지면 바꿀 것

#### 1. Document Class 변경 (`main.tex`)

```latex
% 현재 (중립 상태)
\documentclass[11pt,a4paper]{article}

% Elsevier 저널
\documentclass[review]{elsarticle}

% IEEE 저널/학회
\documentclass[journal]{IEEEtran}

% Springer LNCS
\documentclass{llncs}
```

#### 2. 참고문헌 스타일 변경 (`macros.tex`)

저널마다 요구하는 인용 스타일이 다릅니다:

**authoryear (저자-연도) 스타일**
```latex
% macros.tex에서 이미 설정됨
style=authoryear,
```
예: (Smith, 2023), Kim et al. (2021)

**numeric (숫자) 스타일로 변경**
```latex
% macros.tex에서 수정
style=numeric,
```
예: [1], [2,3]

#### 3. 저널 제공 .bst 파일 사용 (bibtex 모드)

일부 저널은 biblatex 대신 bibtex를 요구합니다:

1. `macros.tex`에서 biblatex 블록 주석 처리
2. bibtex 블록 주석 해제
3. `main.tex`에서 `\printbibliography` 대신:
   ```latex
   \bibliographystyle{저널제공.bst}
   \bibliography{references}
   ```

---

## ❓ 문제 해결 (Troubleshooting)

### PDF가 생성되지 않습니다

**원인 1**: LaTeX 배포판 미설치
- ✅ **해결**: TeX Live/MiKTeX/MacTeX 설치 확인

**원인 2**: 컴파일 에러
- ✅ **해결**: VS Code 하단 "Problems" 탭에서 에러 확인
- ✅ **해결**: OUTPUT 탭 → LaTeX Workshop 로그 확인

### 인용이 [?] 또는 (??)로 나옵니다

**원인 1**: `references.bib` 파일이 없거나 잘못된 위치
- ✅ **해결**: `endnote/references.bib` 파일이 존재하는지 확인

**원인 2**: cite key가 `.bib` 파일에 없음
- ✅ **해결**: EndNote에서 다시 export하거나 키 이름 확인

**원인 3**: biber가 실행되지 않음
- ✅ **해결**: 전체 재컴파일 (위 "컴파일 방법" 참조)

### 그림이 나타나지 않습니다

**원인 1**: 파일명 오타 (대소문자 구분!)
- ✅ **해결**: `\includegraphics{Overview}` vs `overview.pdf`

**원인 2**: 파일이 `figures/` 폴더에 없음
- ✅ **해결**: 파일 위치 확인

**원인 3**: 파일 경로 문제
- ✅ **해결**: `\includegraphics{figures/overview}` 대신 `\includegraphics{overview}`만 사용 (경로는 `macros.tex`에서 설정됨)

### Label(s) may have changed 경고

- **이것은 정상입니다**
- 한 번 더 컴파일하면 사라집니다 (LaTeX Workshop이 자동으로 처리)

### 한글이 깨집니다

**이 템플릿은 이미 한글을 지원합니다!**

- ✅ `macros.tex`에 `\usepackage{kotex}` 포함됨
- ✅ `.vscode/settings.json`에서 XeLaTeX 자동 설정됨
- ✅ 한글과 영문을 자유롭게 섞어서 사용 가능

만약 한글이 깨진다면:
- VS Code를 재시작하세요
- 파일을 다시 저장해서 XeLaTeX으로 컴파일되도록 하세요

---

## 💡 작성 팁

### 1. 문단 단위로 라벨링하기

나중에 순서를 바꾸거나 Word와 동기화할 때 편합니다:

```latex
% [INT-P1] 문제의 중요성
First paragraph...

% [INT-P2] 기존 방법의 한계
Second paragraph...

% [INT-P3] 우리의 기여
Third paragraph...
```

### 2. 자주 쓰는 용어는 매크로로

`macros.tex`에 추가:
```latex
\newcommand{\methodname}{\textsc{MyMethod}\xspace}
```

본문에서:
```latex
\methodname은 기존 방법보다 우수하다.
% 출력: MYMETHOD은 기존 방법보다 우수하다.
```

### 3. 교차 참조는 항상 \cref 사용

```latex
% ❌ 나쁜 예
Figure~\ref{fig:overview}에서...

% ✅ 좋은 예
\cref{fig:overview}에서...
% 자동으로 "Figure 1에서..." 로 변환
```

### 4. 주석 활용하기

```latex
% TODO: 실험 결과 추가 필요
% NOTE: 리뷰어 코멘트 반영
% FIXME: 수식 표기 재확인
```

---

## 📋 제출 전 체크리스트

논문 제출 전 반드시 확인하세요:

- [ ] 모든 그림이 정상적으로 표시되는가?
- [ ] 모든 표가 정상적으로 표시되는가?
- [ ] 모든 참조(`\cref`, `\ref`)가 ??가 아닌가?
- [ ] 모든 인용(`\cite`)이 ??가 아닌가?
- [ ] 그림/표 캡션이 자체적으로 이해 가능한가?
- [ ] 저널 요구 섹션(Highlights, Graphical abstract 등)을 빠뜨리지 않았는가?
- [ ] 저자 정보/소속/이메일이 정확한가?
- [ ] PDF에 컴파일 경고가 과도하지 않은가?
- [ ] 파일명에 공백이나 특수문자가 없는가?
- [ ] 최종 PDF를 다른 컴퓨터에서 열어봤는가?

---

## 📦 새 논문 프로젝트 만들기

이 템플릿을 복사해서 새 논문 프로젝트를 시작하는 방법입니다.

### 방법 1: Git Archive (권장)

```powershell
cd template
git archive --format=zip HEAD -o "..\새프로젝트명.zip"
```
그 후 압축 해제하여 사용

### 방법 2: PowerShell 직접 복사

```powershell
Copy-Item ".\template\*" `
  ".\새프로젝트명" `
  -Recurse -Force `
  -Exclude "*.aux","*.log","*.out","*.fls","*.fdb_latexmk","*.synctex.gz","*.bbl","*.blg","main.pdf","nul"
```

### 복사 후 할 일

1. `main.tex`에서 제목/저자 수정
2. `macros.tex`에서 언어 설정 확인 (한글/영어)
3. `sections/*.tex` 파일에 내용 작성 시작

---

## 🤝 동료에게 공유하기

이 템플릿을 동료에게 배포할 때:

1. **Git Archive로 압축**
   ```powershell
   git archive --format=zip HEAD -o template.zip
   ```

2. **필수 안내 사항**
   - `README.md` (이 파일) 먼저 읽기
   - `GUIDE.md` 상세 가이드 참조
   - LaTeX 배포판 설치 필수

3. **예제 포함 버전**
   - `sections/` 폴더에 샘플 내용이 이미 있음
   - 바로 컴파일해서 결과를 확인할 수 있음

---

## 📖 더 자세한 설명

- 상세 사용법: `GUIDE.md` 참조
- Word ↔ LaTeX 워크플로우
- EndNote 활용 전략
- 저널별 템플릿 전환 가이드

---

## 📜 라이선스

이 템플릿은 자유롭게 사용/수정/배포 가능합니다.

---

## 🆘 도움이 필요하면

- LaTeX 기본 문법: [Overleaf Documentation](https://www.overleaf.com/learn)
- LaTeX Workshop 가이드: [VS Code LaTeX Workshop Wiki](https://github.com/James-Yu/LaTeX-Workshop/wiki)
- BibTeX/BibLaTeX: [BibLaTeX Documentation](https://ctan.org/pkg/biblatex)

---

**Happy Writing! 🎓**
