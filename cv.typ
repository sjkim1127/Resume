// ─────────────────────────────────────────────
//  Sung Joo Kim — Resume  v4
//  Reverse Engineering · Decompiler Systems · Systems Tooling · AI-Native Security
// ─────────────────────────────────────────────

#set document(title: "Sung Joo Kim — Resume", author: "Sung Joo Kim")

#set page(
  paper: "a4",
  margin: (top: 1.4cm, bottom: 1.4cm, left: 1.8cm, right: 1.8cm),
)

#set text(
  font: ("Apple SD Gothic Neo", "Apple Color Emoji"),
  size: 9.2pt,
  lang: "ko",
)

#set par(leading: 0.55em)

// ── Palette ────────────────────────────────────
#let accent     = rgb("#00c875")
#let accent-dim = rgb("#00c87514")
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
    columns: (3.8cm, 1fr),
    gutter: 0pt,
    text(weight: "semibold", size: 8.3pt, fill: dark, cat),
    text(size: 8.3pt, fill: muted, items),
  )
  v(0.08cm)
}

// ── Project block ──────────────────────────────
#let project(title: "", subtitle: "", url: "", bdg: "", tags: (), body) = {
  grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [
      #text(weight: "bold", size: 10pt, fill: dark, title)
      #if bdg != "" { h(0.45em); badge(bdg) }
    ],
    align(right + horizon,
      link("https://" + url, text(fill: accent, size: 7.5pt, url)))
  )
  v(0.04cm)
  text(size: 8.3pt, fill: muted, style: "italic", subtitle)
  v(0.1cm)
  body
  v(0.09cm)
  for t in tags { tag(t); h(2.5pt) }
  v(0.22cm)
}

// ── Edu block ──────────────────────────────────
#let edu(school: "", dept: "", period: "", body) = {
  grid(
    columns: (1fr, auto),
    gutter: 0pt,
    text(weight: "semibold", size: 9.5pt, fill: dark, school),
    align(right, text(fill: muted, size: 8pt, period)),
  )
  v(0.04cm)
  text(size: 8.5pt, fill: muted, dept)
  v(0.08cm)
  body
  v(0.16cm)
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
    #h(0.45em)·#h(0.45em)
    #link("https://github.com/sjkim1127")[github.com/sjkim1127]
    #h(0.45em)·#h(0.45em)
    #link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[linkedin.com/in/sung-joo-kim-718a93303]
    #h(0.45em)·#h(0.45em)
    #link("https://t.me/atariboyla")[Telegram: \@atariboyla]
  ]
]
#v(0.1cm)
#hrule


// ══════════════════════════════════════════════
//  PROFESSIONAL SUMMARY
// ══════════════════════════════════════════════
#section("Professional Summary")
#text(size: 9pt, fill: rgb("#334155"))[
  저수준 프로그램 동작을 구조적이고 추적 가능하며 실용적인 분석 결과로 변환하는 시스템 도구를 개발합니다.
  Rust 기반 디컴파일러와 리버스 엔지니어링 워크스페이스, 재현 가능한 벤치마크 인프라, AI 기반 보안 분석용 MCP 서버를 설계·구현해 왔습니다.

  바이너리 로딩과 명령어 디코딩부터 중간 표현 설계, 의미 분석, 제어 흐름 구조화, 의사코드 렌더링까지 디컴파일 파이프라인 전반을 주요 연구·개발 영역으로 삼고 있습니다.
  정확성, 증거 추적성, 재현 가능한 평가와 명확한 아키텍처 경계를 중시합니다.
]


// ══════════════════════════════════════════════
//  FEATURED SYSTEMS
// ══════════════════════════════════════════════
#section("Featured Systems")


// ── Fission ────────────────────────────────────
#project(
  title: "Fission",
  subtitle: "Rust-native reverse engineering and decompilation workspace",
  url: "github.com/sjkim1127/Fission",
  tags: ("Rust", "Sleigh", "P-Code", "NIR/HIR", "Concolic Execution", "TTD", "Tauri"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    바이너리 로딩, 명령어 리프팅, 디컴파일, 프로그램 분석을 하나의 환경에서 처리하는 Rust 기반 리버스 엔지니어링 플랫폼.
    외부 디컴파일러를 위임하는 래퍼가 아니라, 중간 표현과 분석 파이프라인을 직접 소유하는 구조로 개발 중입니다.
  ]
  #v(0.1cm)
  #bullet[Ghidra Sleigh 명세를 사용해 명령어를 디코딩하고 Raw P-Code를 생성한 뒤, NIR → HIR → 제어 흐름 구조화 → 타입·데이터 흐름 복구 → 의사코드 렌더링으로 이어지는 독자적인 디컴파일 파이프라인 전체 설계 및 구현]
  #bullet[Pure-Rust P-Code 에뮬레이터, 실행 추적, Time-Travel Debugging, 심볼릭 오염 전파, 콘콜릭 경로 탐색 엔진 포함; x86/x86-64 헤드리스 CLI 환경 중심]
  #bullet[구현 누수와 벤치마크 과적합을 방지하는 추적 가능한 품질 게이트 수립; Ghidra를 행동 참조 및 검증 오라클로만 활용]
]


// ── fission-benchmark ──────────────────────────
#project(
  title: "fission-benchmark",
  subtitle: "Reproducible evaluation infrastructure for decompiler correctness",
  url: "github.com/sjkim1127/fission-benchmark",
  tags: ("Python", "Rust", "Docker", "Next.js", "GitHub Actions", "Benchmarking"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    Fission, Ghidra, Radare2+r2ghidra, angr, Snowman, rev.ng, Reko 등 8개 디컴파일러를 동일한 조건에서 비교·평가하는 독립 벤치마크 인프라.
    라이브 대시보드: #link("https://fission-benchmark.vercel.app")[fission-benchmark.vercel.app]
  ]
  #v(0.1cm)
  #bullet[각 디컴파일러를 격리된 Docker 컨테이너로 실행하고 균일한 HTTP API를 통해 병렬 디컴파일 요청 후, 원본 C 소스를 ground truth로 정확도 점수 산출 및 비교 리포트 생성]
  #bullet[3-layer 과적합 방지 — 함수 단위 80/20 Train/Holdout 분리(고정 시드), 동일 소스 gcc -O0·-O2 크로스 컴파일 평가, 멀티 디컴파일러 컨센서스 검증]
  #bullet[`valid` / `publishable` 2단계 결과 검증 게이트: 공식 실행 결과만 Vercel 대시보드에 배포; CI smoke run과 공식 배포를 명확히 분리해 측정 정직성 보장]
]


// ── Reversecore_MCP ────────────────────────────
#project(
  title: "Reversecore_MCP",
  subtitle: "AI-powered reverse engineering and security analysis MCP server",
  url: "github.com/sjkim1127/Reversecore_MCP",
  bdg: "★ 173+",
  tags: ("Python", "FastMCP", "Radare2", "Ghidra", "angr", "YARA", "LIEF", "Volatility 3"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    MCP 호환 AI 클라이언트에서 정적 분석, 디컴파일, 악성코드 분석, 취약점 연구, 디지털 포렌식을 자연어로 수행할 수 있도록 설계한 AI-Native 보안 분석 서버.
  ]
  #v(0.1cm)
  #bullet[Radare2, r2ghidra, angr, CAPA, YARA, LIEF, Capstone, Volatility 3, Scapy, Qiling 등 50+ 보안 도구를 단일 MCP 인터페이스로 통합; MITRE ATT&CK 매핑 리포팅, 심볼릭 도달 가능성 분석, 퍼징 하네스 생성]
  #bullet[워크스페이스 경로 검증, 비-root Docker 격리, SAST, 시크릿 스캐닝, 의존성 감사로 구성된 보안 모델; 1,520개 유닛 테스트 통과, 코드 커버리지 82%]
  #bullet[GitHub ★173+ 달성; Radare2 공식 커뮤니티 채널 및 AISecHub 소개]
]


// ── fossil-mcp ─────────────────────────────────
#project(
  title: "fossil-mcp",
  subtitle: "Rust MCP server for implementation-level code search",
  url: "github.com/sjkim1127/fossil-mcp",
  tags: ("Rust", "tree-sitter", "SCIP", "SQLite", "rmcp"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    공개 Git 저장소를 클론·인덱싱하여 AI 에이전트가 자연어로 정확한 구현 파일, 라인 범위, 심볼 시그니처, 1-hop 호출 관계를 탐색할 수 있게 하는 Rust MCP 서버. v0.1.0 공개 릴리스.
  ]
  #v(0.1cm)
  #bullet[tree-sitter 기반 Rust·Python·TypeScript/JS 심볼 추출; Rust 레포는 rust-analyzer SCIP 우선, 없으면 tree-sitter 폴백; per-repo SQLite 영구 인덱스]
  #bullet[fossil-core·repo·indexer·search·server 5-crate 워크스페이스; `LanguageParser`·`Searcher` 트레이트 기반 플러그인 아키텍처로 언어 파서·검색 백엔드 교체 가능]
]


// ══════════════════════════════════════════════
//  OPEN-SOURCE ENGINEERING
// ══════════════════════════════════════════════
#section("Open-Source Engineering")
#bullet[문제 정의, 시스템 설계, 구현, 테스트, 문서화, 릴리스까지 전체 개발 수명주기를 독립적으로 수행; 사용자 이슈 재현·분류·수정·검증 경험]
#bullet[Semantic Versioning, 한·영 CHANGELOG, GitHub Releases, maintainer checklist·output contract 문서화로 재현 가능한 릴리스 프로세스 구축]
#bullet[trait 기반 확장 지점 설계로 외부 기여가 기존 아키텍처 경계를 침범하지 않도록 관리; 외부 기여자 PR 검토 및 기여 가이드 유지]


// ══════════════════════════════════════════════
//  TECHNICAL EXPERTISE
// ══════════════════════════════════════════════
#section("Technical Expertise")

#skill-row("Areas of Focus",
  "Decompiler Architecture · Binary Analysis · IR Design · Symbolic Execution · AI-Native Security")

#skill-row("Languages",
  "Rust · Python · C · C++ · TypeScript · JavaScript · x86/x64 Assembly · WebAssembly")

#skill-row("RE & Security",
  "Radare2 · Ghidra · Frida · GDB · x64dbg · angr · CAPA · YARA · LIEF · Volatility 3")

#skill-row("Systems & Analysis",
  "Decompilation · IR Lifting · Static Analysis · Dynamic Analysis · Concolic Execution · Data-Flow")

#skill-row("Web & App",
  "React · Next.js · Node.js · Tauri · PostgreSQL · GraphQL")

#skill-row("Infra & Tooling",
  "Git · GitHub · Docker · Linux · macOS · CI/CD · tree-sitter · MCP")


// ══════════════════════════════════════════════
//  EDUCATION
// ══════════════════════════════════════════════
#section("Education")

#edu(
  school: "경복대학교",
  dept: "소프트웨어융합과 · 휴학",
  period: "2024.03 – 현재",
)[
  #text(size: 8.5pt, fill: rgb("#334155"))[소프트웨어 공학, 시스템 아키텍처, 컴퓨터 구조. 현재 오픈소스 프로젝트 개발에 집중하기 위해 휴학 중.]
]

#edu(
  school: "St. Joseph's Institution International School Malaysia",
  dept: "Secondary School",
  period: "2017 – 2019",
)[
  #text(size: 8.5pt, fill: rgb("#334155"))[영어 몰입 교육 과정 이수.]
]


// ══════════════════════════════════════════════
//  LANGUAGES
// ══════════════════════════════════════════════
#section("Languages")
#grid(
  columns: (3.8cm, 1fr),
  gutter: 0pt,
  text(weight: "semibold", size: 8.3pt, fill: dark, "Korean"),
  text(size: 8.3pt, fill: muted, "Native"),
)
#v(0.06cm)
#grid(
  columns: (3.8cm, 1fr),
  gutter: 0pt,
  text(weight: "semibold", size: 8.3pt, fill: dark, "English"),
  text(size: 8.3pt, fill: muted, "Professional working proficiency"),
)
