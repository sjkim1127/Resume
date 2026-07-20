// ─────────────────────────────────────────────
//  Sung Joo Kim — Typst Resume  (한영 혼용)
// ─────────────────────────────────────────────

#set document(
  title: "Sung Joo Kim — Resume",
  author: "Sung Joo Kim",
)

#set page(
  paper: "a4",
  margin: (top: 1.6cm, bottom: 1.6cm, left: 1.8cm, right: 1.8cm),
)

#set text(
  font: ("Apple SD Gothic Neo", "Apple Color Emoji"),
  size: 9.5pt,
  lang: "ko",
)

// ── Color palette ──────────────────────────────
#let accent     = rgb("#00c875")
#let accent-dim = rgb("#00c87518")
#let muted      = rgb("#64748b")
#let dark       = rgb("#0f172a")
#let divider    = rgb("#cbd5e1")

// ── Thin HR ────────────────────────────────────
#let hrule = line(length: 100%, stroke: 0.4pt + divider)

// ── Section heading ────────────────────────────
#let section(title) = {
  v(0.4cm)
  text(weight: "bold", size: 8pt, fill: accent, upper(title))
  v(0.06cm)
  hrule
  v(0.18cm)
}

// ── Entry block ────────────────────────────────
#let entry(role: "", org: "", date: "", loc: "", body) = {
  grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [#text(weight: "semibold", size: 9.5pt, fill: dark, role)#h(0.3em)#text(fill: muted, size: 8.5pt, "· " + org)],
    align(right, text(fill: muted, size: 8pt, date)),
  )
  if loc != "" {
    v(0.04cm)
    text(fill: muted, size: 7.8pt, loc)
  }
  v(0.1cm)
  body
  v(0.22cm)
}

// ── Bullet list ────────────────────────────────
#let bullets(items) = {
  for item in items [
    #grid(
      columns: (0.55em, 1fr),
      gutter: 0pt,
      text(fill: accent, size: 9pt, "▸"),
      text(size: 8.8pt, fill: rgb("#334155"), item),
    )
    #v(0.035cm)
  ]
}

// ── Project card ───────────────────────────────
#let project(title: "", tags: (), url: "", badge: "", body) = {
  grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [
      #text(weight: "semibold", size: 9.5pt, fill: dark, title)
      #if badge != "" {
        h(0.4em)
        box(
          fill: rgb("#fef9c3"),
          inset: (x: 4pt, y: 1.5pt),
          radius: 3pt,
          text(fill: rgb("#854d0e"), size: 7pt, weight: "semibold", badge)
        )
      }
    ],
    if url != "" { align(right, text(fill: accent, size: 7.5pt, url)) },
  )
  v(0.07cm)
  body
  v(0.07cm)
  for tag in tags [
    #box(
      fill: accent-dim,
      inset: (x: 4pt, y: 2pt),
      radius: 3pt,
      text(fill: accent, size: 7pt, weight: "semibold", tag)
    )
    #h(2pt)
  ]
  v(0.2cm)
}

// ── Skill row ──────────────────────────────────
#let skill-row(cat, items) = {
  grid(
    columns: (2.6cm, 1fr),
    gutter: 0pt,
    text(weight: "semibold", size: 8.5pt, fill: dark, cat),
    text(size: 8.5pt, fill: muted, items.join(" · ")),
  )
  v(0.09cm)
}


// ══════════════════════════════════════════════
//  HEADER
// ══════════════════════════════════════════════
#align(center)[
  #text(size: 22pt, weight: "bold", fill: dark, "김성주")
  #h(0.35em)
  #text(size: 14pt, fill: muted, "/ Sung Joo Kim")
  #v(0.15cm)
  #text(size: 9pt, fill: muted, "소프트웨어 엔지니어  ·  리버스 엔지니어  ·  서울, 대한민국")
  #v(0.16cm)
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
//  ABOUT
// ══════════════════════════════════════════════
#section("소개 / About")
#text(size: 9pt, fill: rgb("#334155"))[
  서울 기반의 21세 소프트웨어 엔지니어로, 시스템 프로그래밍·리버스 엔지니어링·풀스택 웹 개발 분야를 독학으로 심층 탐구해 왔습니다.
  도메인과 기술 스택의 경계 없이 복잡한 문제를 주도적으로 해결하며, 현재 Rust 기반 차세대 리버스 엔지니어링 프레임워크 _Fission_과 AI 지원 보안 분석 서버 _Reversecore_MCP_ (GitHub ★173)를 개발 중입니다.
  원격 근무 선호 / 전 세계 협업 가능.
]


// ══════════════════════════════════════════════
//  EXPERIENCE
// ══════════════════════════════════════════════
#section("경력 / Experience")

#entry(
  role: "오픈소스 개발자",
  org: "Self-directed — Reverse Engineering & Security Tooling",
  date: "2025.11 – 현재",
  loc: "원격",
)[
  #bullets((
    [*Fission* — Rust 네이티브 리버스 엔지니어링·디컴파일 워크스페이스. Ghidra-style Sleigh 스펙으로 명령어를 디코딩하고 P-Code를 방출, NIR/HIR·제어 흐름 구조화·타입 및 데이터 흐름 복구·의사코드 렌더링으로 이어지는 독자 파이프라인 전체를 소유. P-Code 에뮬레이터, 실행 추적, Time-Travel Debugging, 심볼릭 오염 전파, 콘콜릭 경로 탐색 엔진 포함.],
    [*Reversecore_MCP* (★173) — MCP 호환 AI 클라이언트를 통합 리버싱·보안 리서치 워크스테이션으로 전환하는 MCP 서버. Radare2, r2ghidra, angr, CAPA, YARA, LIEF, Capstone, Volatility 3, Qiling 등 50+ 도구 오케스트레이션. MITRE ATT&CK 매핑 리포팅, 1,520개 유닛 테스트 통과, 코드 커버리지 82%.],
  ))
]

#entry(
  role: "기술 교육 강사 & 멘토",
  org: "프리랜서 기술 교육 (Self-employed)",
  date: "2025.07 – 현재",
  loc: "서울 · 하이브리드",
)[
  #bullets((
    "CS·SW 기초가 전혀 없는 성인 2명을 대상으로 1:1 기술 교육 진행",
    "단순 코딩 지도를 넘어 프로젝트 관리, 소프트웨어 공학 방법론, 장기 시스템 설계 원칙, Vibe Coding 등 현대 AI 보조 개발 방식까지 교육",
    "교육 종료 후 수강생 전원 커리어 전환 성공 — 1명은 프리랜서 개발자, 1명은 습득한 기술로 창업",
  ))
]

#entry(
  role: "프리랜서 소프트웨어 엔지니어",
  org: "크몽 (Self-employed)",
  date: "2025.03 – 2025.10",
  loc: "서울 · 재택근무",
)[
  #bullets((
    "자동화 도구, 웹 크롤러, MCP 서버, AI 웹 에이전트 등 6+ 프로젝트 엔드-투-엔드 납품 — 전체 리뷰 5.0/5.0 달성",
    "비기술적 클라이언트의 모호한 요구사항을 정밀한 설계 명세로 구체화, 기존 시스템 리버스 엔지니어링 및 신규 설계를 병행",
    "요구사항 수집부터 기술 범위 정의, 개발, 납품 후 지원까지 프로젝트 전 주기 오너십 보유",
  ))
]


// ══════════════════════════════════════════════
//  EDUCATION
// ══════════════════════════════════════════════
#section("학력 / Education")

#entry(
  role: "소프트웨어융합과 휴학",
  org: "경복대학교",
  date: "2024.03 – 현재",
  loc: "",
)[
  #bullets((
    "소프트웨어 공학, 시스템 아키텍처, 컴퓨터 구조 이론 탐구",
    "재학 중 오픈소스 프로젝트 및 시스템 레벨 개발 활발히 병행; 현재 프로젝트 집중을 위해 휴학 중",
  ))
]

#entry(
  role: "중·고등 과정 이수",
  org: "St. Joseph's Institution International School Malaysia",
  date: "2017 – 2019",
  loc: "말레이시아 쿠알라룸푸르",
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[국제 학교 환경에서 영어 몰입 교육 이수 — 현재 영어 원어민 수준 비즈니스 커뮤니케이션 기반.]
]


// ══════════════════════════════════════════════
//  PROJECTS
// ══════════════════════════════════════════════
#section("주요 프로젝트 / Projects")

#project(
  title: "Fission Decompiler",
  tags: ("Rust", "Sleigh IR", "P-Code", "NIR/HIR", "Concolic", "Tauri", "OSS"),
  url: "github.com/sjkim1127/Fission",
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    Ghidra-style Sleigh 스펙 기반 명령어 디코딩 및 P-Code 방출부터 NIR/HIR 변환, 제어 흐름 구조화, 타입·데이터 흐름 복구, 의사코드 렌더링까지 디컴파일러 파이프라인 전체를 독자 소유. Ghidra는 행동 참조 및 벤치마크 오라클로만 활용. P-Code 에뮬레이터, Time-Travel Debugging, 심볼릭 오염 전파, 콘콜릭 경로 탐색 엔진 포함. 주요 평가 대상: x86/x86-64 헤드리스 CLI.
  ]
]

#project(
  title: "Reversecore_MCP",
  badge: "★ 173",
  tags: ("Python", "FastMCP", "Ghidra", "Radare2", "angr", "YARA", "LIEF", "Volatility 3"),
  url: "github.com/sjkim1127/Reversecore_MCP",
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    MCP 호환 AI 클라이언트를 통합 리버싱·보안 리서치 워크스테이션으로 전환. Radare2, r2ghidra, angr, CAPA, YARA, LIEF, Capstone, Volatility 3, Scapy, Qiling, Binwalk 등 50+ 도구 오케스트레이션. 바이너리 파싱, 함수 디컴파일, IOC 추출, 심볼릭 도달가능성 분석, 퍼징 하네스 생성, 포렌식, MITRE ATT&CK 매핑 리포팅 지원. 워크스페이스 한정 경로 검증·비-root Docker 격리·SAST·시크릿 스캐닝 보안 모델 적용. 1,520개 유닛 테스트 통과 / 코드 커버리지 82%. _Radare2 공식 채널 소개._
  ]
]

#project(
  title: "Eon Destiny Engine",
  tags: ("Rust", "WASM", "Next.js", "Tauri", "Systems Engineering"),
  url: "eonvedic.vercel.app",
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    동서양 아스트로 연산(사주명리 & 베딕 점성학)을 시스템 공학 관점으로 재해석한 분석 플랫폼. Rust→WASM 컴파일, Saju-VM, Destiny TTD, BPHS 표준 베딕 엔진(Shadbala) 탑재.
  ]
]

#project(
  title: "MyDearest.exe",
  tags: ("C++20", "Raylib", "VM/Disassembler", "Korean Automata", "Steam"),
  url: "store.steampowered.com/app/3671770",
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    가상 CPU VM·디스어셈블러 환경에서 AI 소녀 코어를 리버싱하는 스팀 심리 공포 비주얼 노벨. 핵심 게임플레이 개발·런타임 최적화·버그 수정 담당. GLFW 로우 키 입력 기반 2벌식 한글 조합 오토마타 직접 구현 및 한국어 현지화 총괄.
  ]
]


// ══════════════════════════════════════════════
//  SKILLS
// ══════════════════════════════════════════════
#section("기술 스택 / Skills")

#skill-row("시스템 & 언어",  ("Rust", "C / C++", "Java", "C#", "Python", "Assembly x86/x64", "WebAssembly", "OS Internals"))
#skill-row("리버싱 & 보안",  ("Radare2", "Ghidra", "Frida", "GDB / x64dbg", "angr", "CAPA", "YARA", "Volatility 3"))
#skill-row("웹 & 풀스택",    ("TypeScript / JS", "React / Next.js", "Node.js", "PostgreSQL / Prisma", "GraphQL"))
#skill-row("인프라 & 툴링",  ("Git / GitHub", "Docker", "Linux / macOS", "Vercel", "CI/CD", "MCP Server Design"))
