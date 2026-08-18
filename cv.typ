// ─────────────────────────────────────────────
//  Sung Joo Kim — Resume  v12
//  Reverse Engineering · Decompiler Systems · Program Analysis · Systems Engineering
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

#let accent     = rgb("#059669")
#let accent-dim = rgb("#ecfdf5")
#let muted      = rgb("#64748b")
#let dark       = rgb("#0f172a")
#let divider    = rgb("#cbd5e1")
#let star-bg    = rgb("#fef9c3")
#let star-fg    = rgb("#92400e")

#let hrule = line(length: 100%, stroke: 0.35pt + divider)

#let section(title) = {
  block(sticky: true)[
    #v(0.36cm)
    #text(weight: "bold", size: 7.5pt, fill: accent, upper(title))
    #v(0.05cm)
    #hrule
    #v(0.16cm)
  ]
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

#let selected-work(title: "", url: "", body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      text(weight: "bold", size: 9.2pt, fill: dark, title),
      align(right + horizon,
        link("https://" + url, text(fill: accent, size: 7.4pt, url)))
    )
    #v(0.05cm)
    #text(size: 8.5pt, fill: rgb("#334155"), body)
    #v(0.15cm)
  ]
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
    "Reverse Engineering  ·  Decompiler Systems  ·  Program Analysis  ·  Systems Engineering"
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
  리버스 엔지니어링과 프로그램 분석을 중심으로 저수준 시스템의 의미를 구조적이고 검증 가능한 결과로 복구하는 독립 시스템 엔지니어입니다.
  Fission 디컴파일러를 중심으로 재현 가능한 평가 인프라, AI 기반 보안 분석 플랫폼, Rust-native 미디어 렌더링 프레임워크를 설계·구현하며 IR/CFG 설계, emulation, differential verification과 measurable correctness를 공통 기반으로 다룹니다.
  명확한 ownership boundary, 재현 가능한 평가와 장기 유지보수를 기능 수보다 우선합니다.
]

// ══════════════════════════════════════════════
//  FEATURED SYSTEMS
// ══════════════════════════════════════════════
#section("Featured Systems")

#project(
  title: "Fission",
  subtitle: "Rust-native decompiler and program-analysis framework",
  url: "github.com/fission-systems/Fission",
  tags: ("Rust", "SLEIGH", "P-Code", "NIR/HIR", "CFG Structuring", "Program Analysis", "Emulation", "Differential Testing"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    바이너리 로딩과 Ghidra-style SLEIGH 리프팅 이후의 IR, midend, 구조화, 타입 복구, 렌더링 및 correctness gate를 자체 소유하는 Rust 기반 디컴파일러·리버스 엔지니어링 워크스페이스.
  ]
  #v(0.1cm)
  #bullet[27개 Rust workspace crate로 loader → SLEIGH/P-Code frontend → NIR/PreHIR/HIR → normalize/structuring → decompiler output을 분리하고 emulator·solver·DIR·analysis backend까지 구성; 125K+ SLEIGH constructor template / 133개 language variant를 runtime-ready 상태로 연결]
  #bullet[Ghidra CollapseStructure 계열, angr/Phoenix schema match-and-fold, DREAM reaching conditions의 세 CFG structuring 전략을 하나의 live shrinking `CollapseGraph` 위에 구현하고, raw/normalized/post-layout 품질을 비교해 함수별 최적 candidate를 선택]
  #bullet[DecBench sample set 224개 바이너리·250개 함수 전부 디컴파일; v0.1.9 대비 explicit goto를 NIR 2,089→621(-70.3%), HIR 1,983→621(-68.7%)로 감소. Fission·Ghidra·angr 공통 204개 함수에서는 Fission 597 / Ghidra 691 / angr 420]
  #bullet[디컴파일된 body를 동일 machine code의 `fission-emulator` 실행 결과와 비교하는 execution-differential correctness tier와 per-file regression gate를 구축하고, 2,500+ workspace tests 및 sabotage-based 검증으로 의미 보존 회귀를 탐지]
]

#project(
  title: "fission-benchmark",
  subtitle: "Measurement architecture for reproducible decompiler evaluation",
  url: "github.com/fission-systems/fission-benchmark",
  tags: ("Python", "Docker", "FastAPI", "Semantic Oracle", "Differential Testing", "Holdout Evaluation", "Reproducibility"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    다수 디컴파일러를 동일한 함수 경계·실행 oracle·corpus·provenance 계약 아래 비교하고, ranking evidence와 진단 지표를 분리하는 재현 가능한 measurement system.
  ]
  #v(0.1cm)
  #bullet[9개 디컴파일러를 격리된 Docker/FastAPI adapter 뒤에 통합하고 `(binary, address)` 단위 same-function contract를 강제; original-binary semantic execution을 유일한 ranking axis로 사용하며 coverage·boundary failure·failure taxonomy는 별도 진단으로 보고]
  #bullet[deterministic 80/20 dev/holdout과 cross-language·optimization·ISA evaluation matrix를 운영하고, Ghidra 대비 decode·assembly·P-Code·CFG·function-discovery layered parity 및 measurement-health gate로 harness defect와 decompiler regression을 구분]
  #bullet[official run만 fail-closed publication gate를 통과하도록 oracle·holdout·provenance·measurement-health evidence를 검증하고, rows·binaries·preprocessed source·source CFG를 SHA-256 manifest로 묶은 release eval-kit을 생성; 별도 DecBench-scale track에서 34K+ 함수를 non-ranking 평가]
]

#project(
  title: "Reversecore_MCP",
  subtitle: "Security-first MCP platform for AI-driven reverse engineering",
  url: "github.com/sjkim1127/Reversecore_MCP",
  bdg: "★ 180+",
  tags: ("Python", "FastMCP", "Radare2", "angr", "YARA", "LIEF", "Volatility 3", "Docker"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    Radare2, r2ghidra, angr, CAPA, YARA, LIEF, Volatility 3 등 보안 분석 엔진을 AI agent가 하나의 MCP 인터페이스에서 호출할 수 있도록 통합한 security-first 분석 플랫폼.
  ]
  #v(0.1cm)
  #bullet[정적 분석·디컴파일·악성코드 트리아지·취약점 연구·SAST·메모리/디스크/네트워크 포렌식을 포괄하는 120개 typed MCP tool, 22개 guided analysis prompt, 11개 URI resource를 하나의 async FastMCP 서버에 통합]
  #bullet[Radare2 connection pool, SQLite 분석 메모리, Redis/arq queue, SHA-256 cache와 evidence/resilience 계층을 설계하고 shell-free execution, TOCTOU·symlink-aware path validation, non-root Docker 제한을 적용; 1,957 tests, 87% coverage와 security-focused CI, PyPI·GHCR 배포 유지]
  #bullet[GitHub ★180+ 및 18 forks; Radare2 공식 프로젝트 계정·AISecHub 소개, SafeSkill security scan 93/100 Verified Safe]
]

#project(
  title: "Dioxuscut",
  subtitle: "Browser-free programmatic video rendering framework in Rust",
  url: "github.com/sjkim1127/Dioxuscut",
  tags: ("Rust", "Dioxus", "Scene Graph", "tiny-skia", "wgpu", "FFmpeg", "Taffy", "Media Pipeline"),
)[
  #text(size: 8.8pt, fill: rgb("#334155"))[
    브라우저 없이 코드로 영상·모션 그래픽을 생성하는 Rust-native rendering framework로, native Scene IR부터 rasterization·media decode·audio mixing·encoding까지 하나의 pipeline으로 구성.
  ]
  #v(0.1cm)
  #bullet[native Scene graph와 tiny-skia CPU rasterizer, experimental wgpu GPU renderer를 구현하고 bounded-memory parallel frame rendering을 FFmpeg stdin encoding pipeline에 연결; H.264/H.265/VP9/AV1/ProRes/GIF 및 still image 출력 지원]
  #bullet[Dioxus VirtualDom mutation과 CSS subset을 Taffy block/Flexbox/Grid layout을 통해 native Scene IR로 변환하고, 동일 composition contract를 CLI export와 Player/Studio preview에서 공유; local video decoding과 multi-track audio mixing 통합]
]

// ══════════════════════════════════════════════
//  PROFESSIONAL EXPERIENCE
// ══════════════════════════════════════════════
#section("Professional Experience")

#block(sticky: true)[
  #grid(
    columns: (1fr, auto),
    gutter: 0pt,
    [
      #text(weight: "bold", size: 9.5pt, fill: dark, "Independent Software Engineer — Open Source")
      #v(0.04cm)
      #text(size: 8.3pt, fill: muted, "Independent  ·  Seoul, South Korea")
    ],
    align(right, text(fill: muted, size: 8pt, "2025.11 – Present")),
  )
  #v(0.1cm)
]
#bullet[공개 저수준·개발자 도구 시스템의 아키텍처, 핵심 구현, 테스트·benchmark, CI, 문서화와 release lifecycle을 end-to-end로 소유]
#bullet[ADR, public/output contract, quality gate와 release promotion 경계를 명시하고, 측정 결과가 나빠진 접근도 문서화·revert하는 evidence-driven 개발 프로세스 운영]
#bullet[오픈소스 저장소를 Semantic Versioning, GitHub Releases, contribution/review guide, 보안 정책 및 다단계 CI gate와 함께 유지보수]
#v(0.2cm)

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
#bullet[자동화 도구, 웹 크롤러, 주문형 프로그램, MCP 서버 및 AI 기반 웹 에이전트 등 10건의 유료 작업을 납품; 공개 고객 리뷰 6건 모두 5.0/5.0]
#bullet[비기술적 요구사항을 실행 가능한 명세와 시스템 구조로 변환하고 요구사항 수집부터 구현·테스트·납품·사후 지원까지 직접 담당]
#v(0.2cm)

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
#bullet[개발 경험이 없던 입문자 2명을 대상으로 요구사항 분석·아키텍처·기술 의사결정·AI-assisted workflow를 포함한 유료 1:1 교육을 설계·운영; 공개 수강 리뷰 5.0/5.0]

// ══════════════════════════════════════════════
//  SELECTED TECHNICAL WORK
// ══════════════════════════════════════════════
#section("Selected Technical Work")

#selected-work(
  title: "EverPlanet Client Reverse Engineering",
  url: "github.com/sjkim1127/Everplanet_Reverse_Engineering",
)[
  서비스 종료된 32-bit Windows 게임 클라이언트를 Ghidra·Frida·x64dbg로 정적/동적 분석하고 런타임 검증·네트워크 처리 경로를 추적. proprietary packet framing/hash/IV와 PIN/CHI file-decoding behavior를 복원하고, Frida/x64dbg 분석 자동화 및 local server-emulation 실험으로 연결.
]

#selected-work(
  title: "fossil-mcp",
  url: "github.com/sjkim1127/fossil-mcp",
)[
  Rust 기반 MCP implementation-search engine. tree-sitter/SCIP로 symbol·call edge를 색인하고 SQLite에 저장하며 semantic/fuzzy retrieval과 source line-range 조회를 결합해 AI agent가 구현 위치를 source-grounded하게 추적하도록 설계.
]

#selected-work(
  title: "Eon",
  url: "github.com/sjkim1127/Eon",
)[
  여러 deterministic rule/calculation engine을 역할별 Rust crate로 분리하고 `eon-service` façade 뒤에 통합한 monorepo. Dioxus Web/WASM UI가 동일 typed service boundary를 사용하도록 구성해 domain logic·DTO·UI ownership을 명확히 분리.
]

// ══════════════════════════════════════════════
//  TECHNICAL EXPERTISE
// ══════════════════════════════════════════════
#section("Technical Expertise")

#skill-row("Focus",
  "Decompiler Architecture · Program Analysis · IR/Midend Design · CFG Structuring · Binary Analysis · Systems Engineering")
#skill-row("Languages",
  "Rust · Python · C · C++ · TypeScript · x86/x64 Assembly")
#skill-row("Program Analysis",
  "SLEIGH/P-Code · IR Lifting · Data-Flow Analysis · Type Recovery · Emulation · Symbolic/Concolic Execution")
#skill-row("RE & Security",
  "Ghidra · Radare2 · angr · Frida · CAPA · YARA · LIEF · Volatility 3 · GDB/x64dbg")
#skill-row("Graphics & Media",
  "Scene Graphs · wgpu · tiny-skia · FFmpeg · Taffy · Video/Audio Pipelines")
#skill-row("Evaluation & Infra",
  "Differential Testing · Semantic Oracles · Reproducible Evaluation · Docker · GitHub Actions · FastAPI · Linux")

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
  text(size: 8.3pt, fill: muted, "Technical reading/writing proficiency; limited spoken English"),
)