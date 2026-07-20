// ─────────────────────────────────────────────
//  Sung Joo Kim — Resume  (한영 혼용, v2)
//  구조: Summary · Projects · OSS Experience · Skills · Education
// ─────────────────────────────────────────────

#set document(title: "Sung Joo Kim — Resume", author: "Sung Joo Kim")

#set page(
  paper: "a4",
  margin: (top: 1.5cm, bottom: 1.5cm, left: 1.8cm, right: 1.8cm),
)

#set text(
  font: ("Apple SD Gothic Neo", "Apple Color Emoji"),
  size: 9.5pt,
  lang: "ko",
)

// ── Palette ────────────────────────────────────
#let accent     = rgb("#00c875")
#let accent-dim = rgb("#00c87515")
#let muted      = rgb("#64748b")
#let dark       = rgb("#0f172a")
#let divider    = rgb("#cbd5e1")
#let star-bg    = rgb("#fef9c3")
#let star-fg    = rgb("#854d0e")

// ── Helpers ────────────────────────────────────
#let hrule = line(length: 100%, stroke: 0.4pt + divider)

#let section(title) = {
  v(0.42cm)
  text(weight: "bold", size: 8pt, fill: accent, upper(title))
  v(0.06cm)
  hrule
  v(0.2cm)
}

#let subsection(title) = {
  v(0.1cm)
  text(weight: "semibold", size: 9pt, fill: dark, title)
  v(0.1cm)
}

#let tag(t) = box(
  fill: accent-dim,
  inset: (x: 4pt, y: 2pt),
  radius: 3pt,
  text(fill: accent, size: 7pt, weight: "semibold", t)
)

#let badge(t) = box(
  fill: star-bg,
  inset: (x: 4pt, y: 1.5pt),
  radius: 3pt,
  text(fill: star-fg, size: 7pt, weight: "semibold", t)
)

#let bullet(body) = grid(
  columns: (0.55em, 1fr),
  gutter: 0pt,
  text(fill: accent, size: 9pt, "▸"),
  text(size: 8.8pt, fill: rgb("#334155"), body),
)

#let skill-row(cat, items) = {
  grid(
    columns: (2.7cm, 1fr),
    gutter: 0pt,
    text(weight: "semibold", size: 8.5pt, fill: dark, cat),
    text(size: 8.5pt, fill: muted, items.join(" · ")),
  )
  v(0.08cm)
}


// ══════════════════════════════════════════════
//  HEADER
// ══════════════════════════════════════════════
#align(center)[
  #text(size: 22pt, weight: "bold", fill: dark, "김성주")
  #h(0.35em)
  #text(size: 14pt, fill: muted, "/ Sung Joo Kim")
  #v(0.14cm)
  #text(size: 9pt, fill: muted,
    "Software Engineer  ·  Reverse Engineer  ·  Open-Source Developer  ·  Seoul, KR")
  #v(0.15cm)
  #text(size: 8.5pt, fill: muted)[
    #link("mailto:kimsumgjoo5@gmail.com")[kimsumgjoo5\@gmail.com]
    #h(0.5em)·#h(0.5em)
    #link("https://github.com/sjkim1127")[github.com/sjkim1127]
    #h(0.5em)·#h(0.5em)
    #link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
    #h(0.5em)·#h(0.5em)
    #link("https://t.me/atariboyla")[Telegram: \@atariboyla]
  ]
]
#v(0.12cm)
#hrule


// ══════════════════════════════════════════════
//  PROFESSIONAL SUMMARY
// ══════════════════════════════════════════════
#section("Professional Summary")
#text(size: 9pt, fill: rgb("#334155"))[
  독학으로 시스템 프로그래밍·리버스 엔지니어링·풀스택 개발 전 영역을 탐구한 21세 소프트웨어 엔지니어.
  바이너리 디컴파일 파이프라인을 처음부터 직접 설계하고,
  AI 에이전트가 자연어로 보안 분석을 수행할 수 있게 하는 MCP 서버를 공개해 커뮤니티 채택을 이끌어 냈습니다.
  도메인 경계 없이 복잡한 엔지니어링 문제를 스스로 정의하고 끝까지 구현하는 데 강점을 둡니다.
]


// ══════════════════════════════════════════════
//  SELECTED PROJECTS
// ══════════════════════════════════════════════
#section("Selected Projects")


// ── Fission ────────────────────────────────────
#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "bold", size: 10pt, fill: dark, "Fission")
    #h(0.5em)
    #text(fill: muted, size: 8.5pt, "Rust-native reverse engineering & decompilation workspace")
  ],
  align(right, text(fill: accent, size: 7.5pt,
    link("https://github.com/sjkim1127/Fission")["github.com/sjkim1127/Fission"]))
)
#v(0.12cm)

#text(size: 8.8pt, fill: rgb("#334155"))[
  바이너리 로딩·명령어 리프팅·디컴파일·프로그램 분석을 하나의 워크스페이스에서 처리하는 Rust 네이티브 리버스 엔지니어링 플랫폼.
  Ghidra는 행동 참조와 벤치마크 오라클로만 활용하며, 디컴파일러 파이프라인 전체를 직접 소유합니다.
]
#v(0.1cm)
#bullet[*설계 목표 및 핵심 기술 문제* — Ghidra-style Sleigh 스펙으로 명령어를 디코딩하고 원시 P-Code를 방출한 뒤, 독자 파이프라인(NIR → HIR → 제어 흐름 구조화 → 타입·데이터 흐름 복구 → 의사코드 렌더링)으로 낮춥니다. 단순 래퍼 없이 파이프라인을 처음부터 구현함으로써 벤치마크 오버피팅과 구현 누수를 추적 가능한 품질 게이트로 억제.]
#v(0.06cm)
#bullet[*추가 구성 요소* — Pure-Rust P-Code 에뮬레이터, 실행 추적, Time-Travel Debugging, 심볼릭 오염 전파, 콘콜릭 경로 탐색 엔진. 주요 평가 대상: x86/x86-64 헤드리스 CLI.]
#v(0.1cm)
#for t in ("Rust", "Sleigh IR", "P-Code", "NIR/HIR", "Concolic", "TTD", "Tauri") [
  #tag(t) #h(2pt)
]
#v(0.25cm)


// ── Reversecore_MCP ────────────────────────────
#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "bold", size: 10pt, fill: dark, "Reversecore_MCP")
    #h(0.5em)
    #badge("★ 173")
    #h(0.35em)
    #text(fill: muted, size: 8.5pt, "AI-powered reverse engineering & security analysis MCP server")
  ],
  align(right, text(fill: accent, size: 7.5pt,
    link("https://github.com/sjkim1127/Reversecore_MCP")["github.com/sjkim1127/Reversecore_MCP"]))
)
#v(0.12cm)

#text(size: 8.8pt, fill: rgb("#334155"))[
  MCP 호환 AI 클라이언트를 통합 리버싱·보안 리서치 워크스테이션으로 전환하는 엔터프라이즈급 MCP 서버.
  자연어 워크플로로 정적 분석, 디컴파일, 동적 트리아지, 악성코드 분석, 취약점 리서치, SAST, 디지털 포렌식을 오케스트레이션합니다.
]
#v(0.1cm)
#bullet[*설계 목표 및 핵심 기술 문제* — Radare2, r2ghidra, angr, CAPA, YARA, LIEF, Capstone, Volatility 3, Scapy, Qiling, Binwalk 등 50+ 보안 도구를 단일 인터페이스로 통합. AI 에이전트가 바이너리 파싱·함수 디컴파일·IOC 추출·심볼릭 도달가능성 분석·퍼징 하네스 생성·MITRE ATT&CK 매핑 리포팅을 자연어로 수행.]
#v(0.06cm)
#bullet[*실제 사용자 반응* — GitHub ★173 달성; Radare2 공식 커뮤니티 채널 및 AISecHub 소개. 보안 모델: 워크스페이스 경로 검증·비-root Docker 격리·SAST·시크릿 스캐닝·의존성 감사. *1,520개 유닛 테스트 통과 / 코드 커버리지 82%.*]
#v(0.1cm)
#for t in ("Python", "FastMCP", "Ghidra", "Radare2", "angr", "YARA", "LIEF", "Volatility 3") [
  #tag(t) #h(2pt)
]
#v(0.25cm)


// ── fossil-mcp ─────────────────────────────────
#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "bold", size: 10pt, fill: dark, "fossil-mcp")
    #h(0.5em)
    #text(fill: muted, size: 8.5pt, "Rust MCP server for implementation-level code search")
  ],
  align(right, text(fill: accent, size: 7.5pt,
    link("https://github.com/sjkim1127/fossil-mcp")["github.com/sjkim1127/fossil-mcp"]))
)
#v(0.12cm)

#text(size: 8.8pt, fill: rgb("#334155"))[
  공개 Git 레포지터리를 클론·인덱싱하고, AI 어시스턴트가 자연어 질문으로 정확한 파일·라인 범위·시그니처·1-hop 콜 관계까지 즉시 확인할 수 있게 하는 Rust MCP 서버.
  "브로드 요약이 아닌 소스 기반 정밀 답변"이 설계 철학입니다.
]
#v(0.1cm)
#bullet[*설계 목표 및 핵심 기술 문제* — tree-sitter 파싱(Rust·Python·TypeScript/JS)으로 함수·구조체·트레이트·클래스·인터페이스·모듈을 추출, per-repo SQLite에 영구 저장. Rust 레포는 rust-analyzer SCIP 인덱스를 우선 사용하고, 없으면 tree-sitter로 폴백. 핵심 MCP 도구: `clone_reference` · `index_repo` · `locate_implementation` · `get_symbol_source` · `list_indexed_repos`.]
#v(0.06cm)
#bullet[*아키텍처* — 5-crate 워크스페이스(fossil-core · fossil-repo · fossil-indexer · fossil-search · fossil-server). `LanguageParser` 트레이트로 언어 파서를 플러그인 방식으로 확장, `Searcher` 트레이트로 검색 백엔드 교체 가능. 셸로 클론·캐시 재사용·별칭 할당·브랜치·태그 체크아웃 지원. v0.1.0 릴리스.]
#v(0.1cm)
#for t in ("Rust", "tree-sitter", "SCIP", "SQLite", "rmcp", "MCP") [
  #tag(t) #h(2pt)
]
#v(0.25cm)


// ══════════════════════════════════════════════
//  OPEN-SOURCE EXPERIENCE
// ══════════════════════════════════════════════
#section("Open-source Experience")
#text(size: 8.8pt, fill: muted)[_Reversecore_MCP · Fission · fossil-mcp 프로젝트 전반에 걸친 오픈소스 활동_]
#v(0.15cm)

#subsection("프로젝트 설계 및 유지보수")
#bullet[디컴파일러 파이프라인, MCP 서버 아키텍처, 코드 인덱싱 엔진 등 복잡한 시스템을 처음부터 독자 설계·구현·문서화.]
#v(0.05cm)
#bullet[5-crate Rust 워크스페이스, trait 기반 플러그인 아키텍처, Docker 보안 모델 등 장기 유지보수를 고려한 구조적 의사결정 경험.]
#v(0.15cm)

#subsection("이슈 · 피드백 대응")
#bullet[GitHub ★173을 달성한 Reversecore_MCP에서 실제 사용자 이슈·피드백을 검토하고 재현·우선순위 분류·수정·릴리스까지 전 주기 처리.]
#v(0.05cm)
#bullet[Radare2 공식 채널 및 AISecHub에 소개된 이후 유입된 외부 사용자 문의에 기술 근거를 갖춰 응대.]
#v(0.15cm)

#subsection("릴리스 관리")
#bullet[Semantic Versioning 기반 CHANGELOG 작성, 릴리스 노트(한/영) 작성, Git 태그 전략, GitHub Releases 운영.]
#v(0.05cm)
#bullet[fossil-mcp v0.1.0 — RELEASING.md를 정의하고 maintainer checklist·output contract를 문서화하여 재현 가능한 릴리스 프로세스 수립.]
#v(0.15cm)

#subsection("외부 기여자와 협업")
#bullet[오픈소스 공개 이후 외부 사용자·기여자와의 PR 리뷰, 코드 스타일 가이드라인 유지, 기여 환경 정비 경험.]
#v(0.05cm)
#bullet[`LanguageParser` · `Searcher` 등 확장 포인트를 명시적으로 설계해 외부 기여가 기존 아키텍처를 깨지 않도록 경계 관리.]


// ══════════════════════════════════════════════
//  TECHNICAL SKILLS
// ══════════════════════════════════════════════
#section("Technical Skills")

#skill-row("Systems & Lang",  ("Rust", "C / C++", "Java", "C#", "Python", "Assembly x86/x64", "WebAssembly"))
#skill-row("RE & Security",   ("Radare2", "Ghidra", "Frida", "GDB / x64dbg", "angr", "CAPA", "YARA", "Volatility 3"))
#skill-row("Web & Fullstack", ("TypeScript / JS", "React / Next.js", "Node.js", "PostgreSQL", "GraphQL"))
#skill-row("Infra & Tooling", ("Git / GitHub", "Docker", "Linux / macOS", "tree-sitter", "MCP", "CI/CD"))


// ══════════════════════════════════════════════
//  EDUCATION
// ══════════════════════════════════════════════
#section("Education")

#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "semibold", size: 9.5pt, fill: dark, "소프트웨어융합과 (휴학)")
    #h(0.3em)
    #text(fill: muted, size: 8.5pt, "· 경복대학교")
  ],
  align(right, text(fill: muted, size: 8pt, "2024.03 – 현재")),
)
#v(0.06cm)
#text(size: 8.5pt, fill: muted)[소프트웨어 공학, 시스템 아키텍처, 컴퓨터 구조. 현재 오픈소스 프로젝트 집중을 위해 휴학 중.]
#v(0.2cm)

#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "semibold", size: 9.5pt, fill: dark, "Secondary School")
    #h(0.3em)
    #text(fill: muted, size: 8.5pt, "· St. Joseph's Institution International School Malaysia")
  ],
  align(right, text(fill: muted, size: 8pt, "2017 – 2019")),
)
#v(0.06cm)
#text(size: 8.5pt, fill: muted)[영어 몰입 교육 이수 · 비즈니스 영어 원어민 수준]
