// ─────────────────────────────────────────────
//  Sung Joo Kim — Resume  v5
//  Reverse Engineering · Decompiler Systems · Systems Tooling · AI-Native Security
// ─────────────────────────────────────────────

#set document(title: "Sung Joo Kim — Resume", author: "Sung Joo Kim")

#set page(
  paper: "a4",
  margin: (top: 1.4cm, bottom: 1.4cm, left: 1.8cm, right: 1.8cm),
  numbering: "1 / 1",
  number-align: right + bottom,
)

#set text(
  font: ("Apple SD Gothic Neo", "Apple Color Emoji"),
  size: 9.2pt,
  lang: "ko",
)

#set par(leading: 0.62em)

// ── Palette ────────────────────────────────────
#let accent     = rgb("#059669")
#let accent-dim = rgb("#ecfdf5")
#let muted      = rgb("#64748b")
#let dark       = rgb("#0f172a")
#let divider    = rgb("#cbd5e1")
#let star-bg    = rgb("#fef9c3")
#let star-fg    = rgb("#92400e")

// ── Primitives ─────────────────────────────────
#let hrule = line(length: 100%, stroke: 0.35pt + divider)

#let section(title) = {
  v(0.36cm)
  text(weight: "bold", size: 7.5pt, fill: accent, upper(title))
  v(0.05cm)
  hrule
  v(0.16cm)
}

#let tag(t) = box(
  fill: accent-dim,
  inset: (x: 3.5pt, y: 2pt),
  radius: 3pt,
  text(fill: accent, size: 6.8pt, weight: "semibold", t)
)

#let badge(t) = box(
  fill: star-bg,
  inset: (x: 3.5pt, y: 1.5pt),
  radius: 3pt,
  text(fill: star-fg, size: 6.8pt, weight: "semibold", t)
)

#let bullet(body) = {
  grid(
    columns: (0.55em, 1fr),
    gutter: 0pt,
    text(fill: accent, size: 8.5pt, "▸"),
    text(size: 8.8pt, fill: rgb("#334155"), body),
  )
  v(0.05cm)
}

#let skill-row(cat, items) = {
  grid(
    columns: (3.2cm, 1fr),
    gutter: 0pt,
    text(weight: "semibold", size: 8.3pt, fill: dark, cat),
    text(size: 8.3pt, fill: muted, items),
  )
  v(0.08cm)
}

// ── Project block ──────────────────────────────
#let project(title: "", subtitle: "", url: "", bdg: "", tags: (), body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      [
        #text(weight: "bold", size: 10pt, fill: dark, title)
        #if bdg != "" { h(0.45em); badge(bdg) }
      ],
      align(right + horizon,
        link("https://" + url, text(fill: accent, size: 7.5pt, url)))
    )
    #v(0.04cm)
    #text(size: 8.3pt, fill: muted, style: "italic", subtitle)
    #v(0.1cm)
  ]
  body
  v(0.09cm)
  for t in tags { tag(t); h(2.5pt) }
  v(0.22cm)
}


// ══════════════════════════════════════════════
//  HEADER
// ══════════════════════════════════════════════
#align(center)[
  #text(size: 21pt, weight: "bold", fill: dark, "김성주")
  #h(0.3em)
  #text(size: 14pt, weight: "regular", fill: muted, "· Sung Joo Kim")
  #v(0.12cm)
  #text(
    size: 8.8pt, weight: "semibold", fill: rgb("#334155"),
    "Reverse Engineering  ·  Decompiler Systems  ·  Systems Tooling  ·  AI-Native Security"
  )
  #v(0.05cm)
  #text(size: 8.5pt, fill: muted, "Seoul, South Korea")
  #v(0.14cm)
  #text(size: 8.3pt, fill: muted)[
    #link("mailto:developermodekorea@gmail.com")[developermodekorea\@gmail.com]
    #h(0.5em)·#h(0.5em)
    #link("https://atariboy.vercel.app")[Portfolio]
    #h(0.5em)·#h(0.5em)
    #link("https://github.com/sjkim1127")[GitHub]
    #h(0.5em)·#h(0.5em)
    #link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
  ]
]
#v(0.1cm)
#hrule


// ══════════════════════════════════════════════
//  PROFESSIONAL SUMMARY
// ══════════════════════════════════════════════
#section("Professional Summary")
#text(size: 9pt, fill: rgb("#334155"))[
  저수준 프로그램 동작을 구조적이고 추적 가능한 분석 결과로 변환하는 시스템 도구를 개발합니다.
  Rust 기반 디컴파일러와 리버스 엔지니어링 워크스페이스, 재현 가능한 평가 인프라, AI 기반 보안 분석용 MCP 서버를 설계·구현해 왔습니다.
  디컴파일러 정확성, 바이너리 의미 복구, 재현 가능한 평가와 명확한 아키텍처 경계를 중시합니다.
  또한 자동화·MCP·AI 웹 에이전트를 포함한 분야에서 10건의 유료 작업을 수행했으며, 소프트웨어 입문자를 대상으로 실전 중심의 기술 교육을 진행했습니다.
]


// ══════════════════════════════════════════════
//  PROFESSIONAL EXPERIENCE
// ══════════════════════════════════════════════
#section("Professional Experience")

// ── Independent OSS ────────────────────────────
#block(sticky: true)[
  #grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [
      #text(weight: "bold", size: 9.5pt, fill: dark, "Independent Open-Source Software Engineer")
      #v(0.04cm)
      #text(size: 8.3pt, fill: muted, "Independent  ·  Seoul, South Korea")
    ],
    align(right, text(fill: muted, size: 8pt, "2025.11 – Present")),
  )
  #v(0.1cm)
]
#bullet[Fission, fission-benchmark, Reversecore MCP, fossil-mcp 등 리버스 엔지니어링·디컴파일러 시스템·프로그램 분석·AI 개발 도구를 독립적으로 설계·개발·배포·유지보수]
#bullet[프로젝트별 아키텍처 경계와 공개 output contract를 정의하고, 핵심 구현부터 테스트·벤치마크·CI·문서화·배포까지 전체 기술 수명주기를 직접 운영]
#bullet[Semantic Versioning, GitHub Releases, 한·영 CHANGELOG, CI 품질·보안 게이트, 기여 가이드, Pull Request 리뷰 및 maintainer checklist를 포함한 오픈소스 운영 체계 구축]
#bullet[Reversecore MCP GitHub ★180+ 달성 및 Radare2 공식 프로젝트 계정·AISecHub 소개; 외부 보안 엔지니어링 팀이 수행한 Fission–Ghidra 비교 평가와 기술 피드백을 로더·SLEIGH 런타임·디컴파일 품질 개선에 반영]
#v(0.2cm)

// ── Instructor ─────────────────────────────────
#block(sticky: true)[
  #grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [
      #text(weight: "bold", size: 9.5pt, fill: dark, "Software Engineering Instructor & Mentor")
      #v(0.04cm)
      #text(size: 8.3pt, fill: muted, "Freelance  ·  Seoul, South Korea  ·  Hybrid")
    ],
    align(right, text(fill: muted, size: 8pt, "2025.07 – Present")),
  )
  #v(0.1cm)
]
#bullet[컴퓨터 과학 및 소프트웨어 개발 경험이 없던 입문자 2명을 대상으로 유료 일대일 소프트웨어 엔지니어링 교육 프로그램을 직접 설계·운영하고, 크몽 공개 수강 리뷰에서 5.0/5.0 평가 확보]
#bullet[프로그래밍 문법을 넘어 요구사항 분석, 소프트웨어 아키텍처, 기술 의사결정 및 AI-assisted development workflow를 포함한 실전 중심 교육 제공]
#bullet[교육 참여자 중 한 명은 프리랜서 소프트웨어 개발자로 전환했으며, 다른 한 명은 습득한 기술을 활용해 자체 사업을 운영]
#v(0.2cm)

// ── Freelance SE ───────────────────────────────
#block(sticky: true)[
  #grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [
      #text(weight: "bold", size: 9.5pt, fill: dark, "Freelance Software Engineer")
      #v(0.04cm)
      #text(size: 8.3pt, fill: muted)[
        Self-employed  ·  Seoul, South Korea  ·  Remote
        #h(0.4em)·#h(0.4em)
        #link("https://kmong.com/@StackOverflow")[#text(fill: accent, size: 8.3pt, "Kmong profile")]
      ]
    ],
    align(right, text(fill: muted, size: 8pt, "2025.03 – 2025.10")),
  )
  #v(0.1cm)
]
#bullet[크몽을 포함한 프리랜서 채널을 통해 자동화 도구, 웹 크롤러, 주문형 프로그램, MCP 서버 및 AI 기반 웹 에이전트를 개발·납품; 크몽 프로필 기준 총 10건의 유료 작업을 완료하고, 공개 고객 리뷰 6건 모두 5.0/5.0 및 만족도 100% 기록]
#bullet[모호하고 비기술적인 고객 요구사항을 실행 가능한 기술 명세와 소프트웨어 구조로 전환하고, 기존 시스템 분석 또는 신규 아키텍처 설계를 통해 맞춤형 솔루션 구현]
#bullet[초기 요청을 그대로 구현하는 데 그치지 않고 고객의 실제 업무 흐름을 분석해 누락된 기능과 개선 방향을 제안하며, 요구사항 수집부터 개발, 테스트, 납품 및 사후 지원까지 전체 수명주기 직접 담당]
#bullet[임박한 일정과 변경되는 요구사항에 대응해 24시간 이내 수정·납품 사례를 포함한 빠른 반복 개발을 수행하고, 결과물 품질·소통·대응 속도에 대해 고객 리뷰에서 일관된 최고 평점 확보]


// ══════════════════════════════════════════════
//  FEATURED SYSTEMS
// ══════════════════════════════════════════════
#section("Featured Systems")


// ── Fission ────────────────────────────────────
#project(
  title: "Fission",
  subtitle: "Rust-native decompiler, AI TUI, and reverse-engineering workspace",
  url: "github.com/sjkim1127/Fission",
  tags: ("Rust", "SLEIGH", "P-Code", "NIR/HIR", "Ratatui", "Agent Tool Calling", "Concolic Execution", "TTD", "GitHub Actions"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    바이너리 로딩과 SLEIGH 기반 명령어 리프팅부터 Fission-owned NIR/HIR, 의미 분석, 제어 흐름 구조화, 의사코드 렌더링까지 전체 디컴파일 파이프라인을 Rust로 구축하고, 이를 AI 에이전트가 직접 탐색·분석할 수 있는 CLI-first 리버스 엔지니어링 시스템.
  ]
  #v(0.1cm)
  #bullet[로더, 정적 분석, SLEIGH 프런트엔드, P-Code/NIR/HIR, 구조화, 렌더링, 자동화 및 동적 분석 계층을 포함하는 22개 크레이트로 구성된 모듈형 Rust 워크스페이스 설계]
  #bullet[Ghidra의 38개 프로세서에 걸친 146개 SLEIGH specification variant를 파싱·컴파일해 결정적 산출물을 생성하는 Rust-native 프런트엔드; 실행 런타임과 품질 검증은 x86/x86-64에 집중]
  #bullet[Ratatui 기반 AI TUI 개발 — 스트리밍 채팅, 디스어셈블리·디컴파일 Code Explorer, 세션 영속화, provider/model 런타임 전환 및 분석 리포트 생성을 하나의 터미널 워크플로로 통합]
  #bullet[Codex/ChatGPT, GitHub Copilot, OpenAI-compatible API, Ollama를 지원하는 multi-provider AI 계층과 재귀적 tool-calling loop 구현; 디스어셈블리·디컴파일·xrefs·call graph·Raw P-Code·annotation 등 14개 Fission-native 분석 도구 제공]
  #bullet[바이너리 snapshot, 함수·주소·의사코드 focus state, 도구 출력 제한 및 대화 history compaction을 포함한 source-grounded agent context management 구현]
  #bullet[Pure-Rust P-Code 에뮬레이터, Time-Travel Debugging, symbolic taint propagation 및 bounded concolic path exploration 구현; 1,300개 이상의 테스트, 160개 함수로 구성된 golden corpus와 반복 실행 determinism 검사를 기반으로 품질 게이트 구축]
]


// ── fission-benchmark ──────────────────────────
#project(
  title: "fission-benchmark",
  subtitle: "Reproducible evaluation infrastructure for decompiler correctness",
  url: "github.com/sjkim1127/fission-benchmark",
  tags: ("Python", "Docker", "FastAPI", "httpx", "GitHub Actions", "Vercel", "Differential Testing"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    디컴파일러가 반환한 코드의 표면적 유사도가 아니라, 동일 함수 경계와 원본 바이너리 대비 의미 보존 여부를 검증하기 위한 재현 가능한 평가 인프라.
    라이브 대시보드: #link("https://fission-benchmark.vercel.app")[fission-benchmark.vercel.app]
  ]
  #v(0.1cm)
  #bullet[Fission, Ghidra, Boomerang, Radare2+r2ghidra, angr, Snowman, rev.ng, Reko, RetDec을 독립 Docker 서비스와 균일한 HTTP API로 구성하고, 바이너리·함수 주소 단위 요청을 비동기 병렬 실행하는 9개 디컴파일러 어댑터 매트릭스 구축]
  #bullet[원본 PE 바이너리를 Wine 환경에 매핑하고 함수 RVA를 직접 호출하는 differential semantic oracle을 구현해, 재컴파일된 디컴파일 결과와 테스트 케이스별 동작을 비교]
  #bullet[direct function · boundary mismatch · whole-program output · adapter/compile/runtime error를 분리하는 함수 경계 검증 및 fail-taxonomy 체계 설계]
  #bullet[고정 시드 dev/holdout 분리, 컴파일러·최적화 조합 교차 평가, corpus manifest·oracle evidence·result envelope SHA-256 연결 및 overfitting report를 요구하는 publication gate 구축]
  #bullet[36개 함수와 6개 컴파일러·최적화 조합으로 구성된 432-case 공식 core matrix를 실행하고, dev·holdout·oracle·provenance 검증을 모두 통과한 publishable benchmark artifact 생성]
]



// ── Reversecore_MCP ────────────────────────────
#project(
  title: "Reversecore_MCP",
  subtitle: "AI-native reverse engineering and security analysis MCP platform",
  url: "github.com/sjkim1127/Reversecore_MCP",
  bdg: "★ 180+",
  tags: ("Python", "FastMCP", "Radare2", "r2ghidra", "angr", "YARA", "LIEF", "Volatility 3", "Docker", "Redis", "SQLite"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    Radare2, r2ghidra, angr, CAPA, YARA, LIEF, Volatility 3, Scapy 등 다양한 분석 엔진을 AI 에이전트가 자연어 워크플로로 사용할 수 있도록 통합한 Python 기반 보안 분석 플랫폼.
  ]
  #v(0.1cm)
  #bullet[정적 분석, 디컴파일, 악성코드 트리아지, 취약점 연구, SAST, 메모리·디스크·네트워크 포렌식을 포괄하는 100개 이상의 MCP operation(분석 작업)을 플러그인 기반 FastMCP 서버로 제공]
  #bullet[Radare2 연결 풀, 비동기 SQLite 분석 메모리, Redis/arq 장기 작업 큐, 실행 지표 및 OBSERVED / INFERRED / POSSIBLE 증거 분류 계층을 포함한 모듈형 서버 아키텍처 설계]
  #bullet[비동기 subprocess 스트리밍, bounded output capture, 파일 크기 기반 동적 타임아웃, 프로세스 종료·회수 및 오류 격리를 구현해 비정상적이거나 장시간 실행되는 외부 분석 도구를 안정적으로 오케스트레이션]
  #bullet[workspace 경로 격리(resolve 후 검증), shell-free argument execution, non-root Docker, 네트워크·CPU·메모리·PID 제한과 보안 회귀 테스트를 포함한 실행 보안 경계 구축]
  #bullet[1,500개 이상의 자동화 테스트, Python 3.10–3.12 매트릭스, 80% 최소 커버리지 게이트; Gitleaks·Bandit·pip-audit·Trivy 기반 CI 보안 검증 운영]
  #bullet[GitHub ★180+ 달성; Radare2 공식 프로젝트 계정과 AISecHub에 소개되었으며 다수의 보안·개발자 커뮤니티를 통해 확산]
]



// ── fossil-mcp ─────────────────────────────────
#project(
  title: "fossil-mcp",
  subtitle: "Rust MCP server for source-grounded implementation discovery",
  url: "github.com/sjkim1127/fossil-mcp",
  tags: ("Rust", "rmcp", "tree-sitter", "SCIP", "fastembed", "sqlite-vec", "SQLite", "git2", "Tokio"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    공개 오픈소스 저장소를 로컬에 클론·인덱싱하고, AI 에이전트가 자연어 질문으로 관련 구현의 정확한 파일, 심볼, 시그니처, 라인 범위와 주변 호출 관계를 탐색할 수 있게 하는 source-grounded MCP 서버.
  ]
  #v(0.1cm)
  #bullet[fossil-core·repo·indexer·search·server 5개 크레이트로 구성된 Rust 워크스페이스와 rmcp 기반 stdio MCP 서버 설계; Rust 2024 Edition, MSRV 1.88, Apache-2.0]
  #bullet[tree-sitter 기반 Rust·Python·TypeScript/JS 심볼 및 호출 관계 추출; Rust 저장소는 rust-analyzer SCIP 우선 — 없으면 생성 시도 후 tree-sitter 폴백]
  #bullet[BGE-small-en-v1.5 임베딩(384차원)과 sqlite-vec KNN 검색으로 semantic vector search 구현; 임베딩 결과 없을 경우 nucleo-matcher fuzzy symbol search 수행]
  #bullet[함수·구조체·trait·클래스·interface·enum·module 단위 인덱스를 global SQLite store에 영속화; 검색 결과에 파일 경로·라인 범위·시그니처·1-hop calls/called-by 관계 제공]
  #bullet[shallow clone, branch/tag 선택, stable repository ID, clone 재사용 및 5GB LRU cache eviction을 포함한 반복 가능한 로컬 reference repository 관리 계층 구축]
  #bullet[`LanguageParser`·`Searcher` trait 기반 확장 경계 설계; Ubuntu·macOS 테스트, Rustfmt·Clippy -D warnings 및 MSRV 검증 포함 CI 운영]
  #bullet[Git revision 간 변경 파일을 분석해 함수·클래스·메서드 수준의 before/after structural migration pattern을 추출하는 실험적 분석 기능 구현]
]


#project(
  title: "MyDearest.exe",
  subtitle: "C++20 psychological-horror visual novel with an embedded reverse-engineering VM",
  url: "store.steampowered.com/app/3671770/MyDearestexe",
  bdg: "Upcoming Steam Title",
  tags: ("C++20", "Raylib", "CMake", "VM", "Disassembler", "Objective-C++", "Win32", "CI/Sanitizer"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    pseudo-x86 가상 머신과 어셈블러·디스어셈블러를 활용한 퍼즐 시스템을 포함하는 비공개 크로스플랫폼 C++20 게임 엔진 코드베이스에 주요 기여자로 참여해 구현·테스트 및 유지보수를 수행하는 Steam 상점 공개(출시 예정) 프로젝트.
  ]
  #v(0.1cm)
  #bullet[pseudo-x86 가상 머신과 어셈블러·디스어셈블러를 활용하는 퍼즐 시스템을 포함하는 크로스플랫폼 게임 엔진 개발 참여]
  #bullet[VM edge case와 메모리 경계 테스트를 추가하고, 런타임 버그 수정과 실행 안정성 개선 작업 수행]
  #bullet[영어·러시아어·한국어 현지화 구조에 참여하고, GLFW raw-key input과 Unicode 조합 규칙을 이용한 커스텀 두벌식 한글 입력기 구현]
  #bullet[macOS Objective-C++ 및 Windows Win32 플랫폼 계층 연동, CMake 기반 빌드, warning-clean compilation 및 Address/UndefinedBehaviorSanitizer 중심 CI 환경에서 협업]
  #bullet[Steam 출시를 준비 중인 비공개 코드베이스의 주요 코드 contributor로서 런타임 기능 구현, 테스트 작성 및 유지보수 전 과정 협업]
]


// ══════════════════════════════════════════════
#section("Technical Expertise")

#skill-row("Focus",
  "Decompiler Architecture · Binary Analysis · IR Design · Symbolic Execution · Differential Testing · Source-Grounded AI Systems")

#skill-row("Languages",
  "Rust · Python · C · C++ · TypeScript · x86/x64 Assembly")

#skill-row("RE & Security",
  "Radare2 · Ghidra · Frida · GDB · x64dbg · angr · CAPA · YARA · LIEF · Volatility 3")

#skill-row("Systems",
  "Decompilation · IR Lifting · Static/Dynamic Analysis · Concolic Execution · Data-Flow Analysis")

#skill-row("Tooling",
  "Git · GitHub Actions · Docker · Linux · MCP · tree-sitter · SCIP · SQLite")


// ══════════════════════════════════════════════
//  EDUCATION
// ══════════════════════════════════════════════
#section("Education")

#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "semibold", size: 9.5pt, fill: dark, "경복대학교")
    #h(0.4em)
    #text(size: 8.5pt, fill: muted, "· 소프트웨어융합과 · 휴학")
  ],
  align(right, text(fill: muted, size: 8pt, "2024.03 – 현재")),
)
#v(0.08cm)
#text(size: 8.3pt, fill: muted, "Relevant coursework: Computer Architecture, Software Engineering")
#v(0.18cm)

#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "semibold", size: 9.5pt, fill: dark, "St. Joseph's Institution International School Malaysia")
    #h(0.4em)
    #text(size: 8.5pt, fill: muted, "· Secondary School")
  ],
  align(right, text(fill: muted, size: 8pt, "2017 – 2019")),
)


// ══════════════════════════════════════════════
//  LANGUAGES
// ══════════════════════════════════════════════
#section("Languages")
#grid(
  columns: (3.2cm, 1fr, 3.2cm, 1fr),
  gutter: 0pt,
  text(weight: "semibold", size: 8.3pt, fill: dark, "Korean"),
  text(size: 8.3pt, fill: muted, "Native"),
  text(weight: "semibold", size: 8.3pt, fill: dark, "English"),
  text(size: 8.3pt, fill: muted, "Professional working proficiency"),
)
