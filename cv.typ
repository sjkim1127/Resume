// ─────────────────────────────────────────────
//  Sung Joo Kim — Resume  v3  (2-page)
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
  v(0.38cm)
  text(weight: "bold", size: 7.5pt, fill: accent, upper(title))
  v(0.05cm)
  hrule
  v(0.18cm)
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

#let tech-row(cat, items) = {
  grid(
    columns: (3.4cm, 1fr),
    gutter: 0pt,
    text(weight: "semibold", size: 8.3pt, fill: dark, cat),
    text(size: 8.3pt, fill: muted, items),
  )
  v(0.08cm)
}

// ── Project block ──────────────────────────────
#let project(title: "", subtitle: "", url: "", bdg: "", tags: (), body) = {
  // Title row
  grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [
      #text(weight: "bold", size: 10pt, fill: dark, title)
      #if bdg != "" { h(0.45em); badge(bdg) }
    ],
    align(right + horizon,
      link(url, text(fill: accent, size: 7.5pt, url)))
  )
  v(0.04cm)
  text(size: 8.3pt, fill: muted, style: "italic", subtitle)
  v(0.1cm)
  body
  v(0.09cm)
  // Tech tags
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
  v(0.18cm)
}


// ══════════════════════════════════════════════
//  HEADER
// ══════════════════════════════════════════════
#align(center)[
  #text(size: 21pt, weight: "bold", fill: dark, "김성주")
  #h(0.3em)
  #text(size: 14pt, weight: "regular", fill: muted, "· Sung Joo Kim")
  #v(0.12cm)
  #text(size: 8.8pt, fill: muted,
    "Software Engineer  ·  Reverse Engineering  ·  Open-Source Systems")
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
  시스템 프로그래밍, 리버스 엔지니어링, AI 기반 개발자 도구를 중심으로 활동하는 소프트웨어 엔지니어입니다.
  Rust 기반 디컴파일 파이프라인과 보안 분석용 MCP 서버, 소스 코드 인덱싱 엔진을 직접 설계하고 공개했습니다.
  복잡한 기술 문제를 스스로 정의하고, 아키텍처 설계부터 구현·문서화·릴리스·유지보수까지 독립적으로 수행하는 데 강점이 있습니다.
]


// ══════════════════════════════════════════════
//  SELECTED PROJECTS
// ══════════════════════════════════════════════
#section("Selected Projects")


// ── Fission ────────────────────────────────────
#project(
  title: "Fission",
  subtitle: "Rust-native reverse engineering and decompilation workspace",
  url: "github.com/sjkim1127/Fission",
  tags: ("Rust", "Sleigh", "P-Code", "NIR/HIR", "Concolic Execution", "TTD", "Tauri"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    바이너리 로딩, 명령어 리프팅, 디컴파일, 프로그램 분석을 하나의 환경에서 처리하는 Rust 기반 리버스 엔지니어링 플랫폼입니다.
    외부 디컴파일러를 단순 호출하는 래퍼가 아니라, 중간 표현과 분석 파이프라인을 직접 소유하는 구조로 개발하고 있습니다.
  ]
  #v(0.1cm)
  #bullet[Ghidra Sleigh 명세를 사용해 명령어를 디코딩하고 Raw P-Code를 생성한 뒤, NIR → HIR → 제어 흐름 구조화 → 타입·데이터 흐름 복구 → 의사코드 렌더링으로 이어지는 독자적인 디컴파일 파이프라인 설계]
  #bullet[Pure-Rust P-Code 에뮬레이터, 실행 추적, Time-Travel Debugging, 심볼릭 오염 전파 및 콘콜릭 경로 탐색 엔진 구현]
  #bullet[Ghidra를 동작 참조 및 검증 오라클로 활용하면서, 구현 누수와 벤치마크 과적합을 추적할 수 있는 품질 검증 구조 구축; x86/x86-64 헤드리스 CLI 환경 중심으로 정확도·재현성 검증]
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
    MCP 호환 AI 클라이언트에서 정적 분석, 디컴파일, 동적 트리아지, 악성코드 분석, 취약점 연구와 디지털 포렌식 작업을
    자연어로 수행할 수 있도록 설계한 보안 분석 MCP 서버입니다.
  ]
  #v(0.1cm)
  #bullet[Radare2, r2ghidra, angr, CAPA, YARA, LIEF, Capstone, Volatility 3, Scapy, Qiling, Binwalk 등 50개 이상의 보안 도구를 단일 MCP 인터페이스로 통합; 바이너리 파싱, 함수 디컴파일, IOC 추출, 심볼릭 도달 가능성 분석, MITRE ATT\&CK 매핑 워크플로 구현]
  #bullet[워크스페이스 경로 검증, 비-root Docker 격리, SAST, 시크릿 스캐닝 및 의존성 감사로 구성된 실행 보안 모델 설계]
  #bullet[GitHub ★173+ 달성, Radare2 공식 커뮤니티 채널 및 AISecHub 소개; 1,520개 유닛 테스트 통과, 코드 커버리지 82%]
]


// ── fossil-mcp ─────────────────────────────────
#project(
  title: "fossil-mcp",
  subtitle: "Rust MCP server for implementation-level code search",
  url: "github.com/sjkim1127/fossil-mcp",
  tags: ("Rust", "tree-sitter", "SCIP", "SQLite", "rmcp", "MCP"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    공개 Git 저장소를 로컬에 클론하고 소스 코드를 구조적으로 인덱싱해, AI 에이전트가 자연어 질문으로
    정확한 구현 파일과 라인 범위, 심볼 시그니처 및 호출 관계를 탐색할 수 있도록 하는 Rust MCP 서버입니다.
  ]
  #v(0.1cm)
  #bullet[tree-sitter 기반으로 Rust, Python, TypeScript/JS의 함수·구조체·트레이트·클래스 추출; Rust 프로젝트에서는 rust-analyzer SCIP 인덱스를 우선 사용하고 없을 경우 tree-sitter로 폴백]
  #bullet[`clone_reference` · `index_repo` · `locate_implementation` · `get_symbol_source` · `list_indexed_repos` 등 구현 단위 탐색 MCP 도구 설계; per-repository SQLite 영구 인덱스, 저장소 캐시 재사용·별칭·브랜치/태그 체크아웃 지원]
  #bullet[fossil-core · fossil-repo · fossil-indexer · fossil-search · fossil-server 5-crate 워크스페이스; `LanguageParser` · `Searcher` 트레이트로 언어 파서 및 검색 백엔드를 교체할 수 있는 플러그인형 아키텍처; v0.1.0 공개 릴리스]
]


// ══════════════════════════════════════════════
//  OPEN-SOURCE LEADERSHIP
// ══════════════════════════════════════════════
#section("Open-Source Leadership")
#bullet[프로젝트의 문제 정의, 시스템 설계, 구현, 테스트, 문서화 및 릴리스까지 전체 개발 수명주기를 독립적으로 수행]
#bullet[사용자 이슈와 기술 피드백을 재현·우선순위 분류하여 수정·검증·릴리스까지 처리; 외부 기여자 PR 검토 및 코드 스타일·기여 가이드 유지]
#bullet[Semantic Versioning, CHANGELOG, 한·영 릴리스 노트, Git 태그, GitHub Releases 운영; maintainer checklist와 output contract 문서화로 재현 가능한 릴리스 프로세스 구축]
#bullet[trait 기반 확장 지점을 명시적으로 설계해 외부 기여가 기존 시스템 경계를 침범하지 않도록 관리]


// ══════════════════════════════════════════════
//  TECHNICAL SKILLS
// ══════════════════════════════════════════════
#section("Technical Skills")

#tech-row("Languages",
  "Rust · Python · C · C++ · TypeScript · JavaScript · x86/x64 Assembly · WebAssembly")

#tech-row("RE & Security",
  "Radare2 · Ghidra · Frida · GDB · x64dbg · angr · CAPA · YARA · LIEF · Volatility 3")

#tech-row("Systems & Analysis",
  "Binary Analysis · Decompilation · IR Design · Static Analysis · Symbolic Execution · Data-Flow Analysis")

#tech-row("Web & App",
  "React · Next.js · Node.js · Tauri · PostgreSQL · GraphQL")

#tech-row("Infra & Tooling",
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
  #text(size: 8.5pt, fill: rgb("#334155"))[소프트웨어 공학, 시스템 아키텍처, 컴퓨터 구조 학습. 현재 오픈소스 프로젝트 개발에 집중하기 위해 휴학 중.]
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
  columns: (3.4cm, 1fr),
  gutter: 0pt,
  text(weight: "semibold", size: 8.3pt, fill: dark, "Korean"),
  text(size: 8.3pt, fill: muted, "Native"),
)
#v(0.06cm)
#grid(
  columns: (3.4cm, 1fr),
  gutter: 0pt,
  text(weight: "semibold", size: 8.3pt, fill: dark, "English"),
  text(size: 8.3pt, fill: muted, "Professional working proficiency"),
)
