// ─────────────────────────────────────────────
//  Sung Joo Kim — Resume (KO)  v13
//  Reverse Engineering · Decompiler Systems · Program Analysis · Systems Engineering
// ─────────────────────────────────────────────

#set document(title: "김성주 — Resume", author: "Sung Joo Kim")

#set page(
  paper: "a4",
  margin: (top: 1.35cm, bottom: 1.35cm, left: 1.8cm, right: 1.8cm),
  numbering: "1 / 1",
  number-align: right + bottom,
)

#set text(
  font: ("Apple SD Gothic Neo", "Noto Sans CJK KR", "Noto Sans KR", "Liberation Sans", "Apple Color Emoji"),
  size: 9pt,
  lang: "ko",
)

#set par(leading: 0.60em)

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
    #v(0.30cm)
    #text(weight: "bold", size: 7.4pt, fill: accent, upper(title))
    #v(0.04cm)
    #hrule
    #v(0.13cm)
  ]
}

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
    text(fill: accent, size: 8.3pt, "▸"),
    text(size: 8.55pt, fill: rgb("#334155"), body),
  )
  v(0.045cm)
}

#let skill-row(cat, items) = {
  grid(
    columns: (3.1cm, 1fr),
    gutter: 0pt,
    text(weight: "semibold", size: 8pt, fill: dark, cat),
    text(size: 8pt, fill: muted, items),
  )
  v(0.065cm)
}

#let project(title: "", subtitle: "", url: "", bdg: "", body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      [
        #text(weight: "bold", size: 9.8pt, fill: dark, title)
        #if bdg != "" { h(0.4em); badge(bdg) }
      ],
      align(right + horizon,
        link("https://" + url, text(fill: accent, size: 7.3pt, url)))
    )
    #v(0.025cm)
    #text(size: 8.15pt, fill: muted, style: "italic", subtitle)
    #v(0.075cm)
  ]
  body
  v(0.18cm)
}

#let role(title: "", meta: "", date: "", body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      [
        #text(weight: "bold", size: 9.3pt, fill: dark, title)
        #v(0.025cm)
        #text(size: 8pt, fill: muted, meta)
      ],
      align(right, text(fill: muted, size: 7.8pt, date)),
    )
    #v(0.075cm)
  ]
  body
  v(0.16cm)
}

#let selected-work(title: "", url: "", body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      text(weight: "bold", size: 9pt, fill: dark, title),
      align(right + horizon,
        link("https://" + url, text(fill: accent, size: 7.2pt, url)))
    )
    #v(0.035cm)
    #text(size: 8.3pt, fill: rgb("#334155"), body)
    #v(0.13cm)
  ]
}

// ══════════════════════════════════════════════
//  PAGE 1 — PROFILE + CORE SYSTEMS
// ══════════════════════════════════════════════
#align(center)[
  #text(size: 20pt, weight: "bold", fill: dark, "김성주")
  #h(0.28em)
  #text(size: 13pt, weight: "regular", fill: muted, "· Sung Joo Kim")
  #v(0.08cm)
  #text(
    size: 8.6pt, weight: "semibold", fill: rgb("#334155"),
    "Reverse Engineering  ·  Decompiler Systems  ·  Program Analysis  ·  Systems Engineering"
  )
  #v(0.035cm)
  #text(size: 8.2pt, fill: muted, "Seoul, South Korea")
  #v(0.10cm)
  #text(size: 8pt, fill: muted)[
    #link("mailto:developermodekorea@gmail.com")[developermodekorea\@gmail.com]
    #h(0.45em)·#h(0.45em)
    #link("https://atariboy.vercel.app")[Portfolio]
    #h(0.45em)·#h(0.45em)
    #link("https://github.com/sjkim1127")[GitHub]
    #h(0.45em)·#h(0.45em)
    #link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
  ]
]
#v(0.08cm)
#hrule

#section("Professional Summary")
#text(size: 8.6pt, fill: rgb("#334155"))[
  디컴파일러, 프로그램 분석, 리버스 엔지니어링과 Rust 시스템 개발에 집중하는 시스템 엔지니어입니다.
  IR/CFG 인프라, 의미 검증 시스템, 저수준 분석 도구를 설계·구현하며 measurable correctness, 재현성, 명확한 ownership boundary를 우선합니다.
]

#section("Featured Systems")

#project(
  title: "Fission",
  subtitle: "Rust-native decompiler and program-analysis framework",
  url: "github.com/fission-systems/Fission",
  bdg: "DecBench #9 / 12",
)[
  #bullet[27개 Rust crate로 loader → SLEIGH/P-Code → NIR/PreHIR/HIR → normalize/CFG structuring → output pipeline을 구성하고 emulator·solver·DIR·analysis backend를 분리; 125K+ SLEIGH constructor template과 133개 language variant를 runtime-reachable 상태로 연결]
  #bullet[여러 CFG structuring 전략과 typed legality evidence인 `RegionProof`를 구축하고 dominator/post-dominator, side-entry/exit, alias, loop, switch 조건이 불충분한 region은 fail-closed 방식으로 structured syntax 승격을 거부]
  #bullet[Fission v0.2.1이 공개 DecBench leaderboard에서 *12개 디컴파일러 중 9위*를 기록; Structure GED exact recovery 51건, compilability 66.5%를 기록해 long-tail CFG robustness를 다음 정량 개선 목표로 식별]
  #bullet[디컴파일 결과를 동일 machine code의 `fission-emulator` 실행과 비교하는 execution-differential validation을 구축하고 per-file regression gate, sabotage check, 2,500+ workspace test로 의미 보존 회귀를 탐지]
]

#project(
  title: "fission-benchmark",
  subtitle: "Reproducible decompiler evaluation and semantic-oracle infrastructure",
  url: "github.com/fission-systems/fission-benchmark",
)[
  #bullet[9개 디컴파일러를 격리된 Docker/FastAPI adapter 뒤에 통합하고 same-function integrity, execution-oracle ranking, 명시적 coverage/failure accounting, decode → P-Code → CFG → function-discovery layered parity를 구현]
  #bullet[deterministic 80/20 dev/holdout과 cross-compiler·optimization·ISA matrix를 구성하고 oracle·provenance·measurement-health·anti-overfitting evidence가 충족될 때만 결과를 승격하는 fail-closed publication gate를 설계]
]

#project(
  title: "Reversecore_MCP",
  subtitle: "Security-first MCP platform for AI-assisted reverse engineering",
  url: "github.com/sjkim1127/Reversecore_MCP",
  bdg: "★ 180+",
)[
  #bullet[Radare2/r2ghidra, angr, CAPA, YARA, LIEF, Volatility 3 등 정적 분석·악성코드·취약점·포렌식 엔진을 120개 typed MCP tool로 통합]
  #bullet[Radare2 pool, SQLite memory, Redis/arq job, SHA-256 cache와 shell-free execution, TOCTOU/symlink-aware path validation, non-root Docker 제한을 구축; 1,957 tests와 87% coverage 유지]
]

#pagebreak()

// ══════════════════════════════════════════════
//  PAGE 2 — EXPERIENCE + SELECTED WORK + SKILLS
// ══════════════════════════════════════════════
#section("Professional Experience")

#role(
  title: "Independent Software Engineer — Open Source",
  meta: "Independent  ·  Seoul, South Korea",
  date: "2025.11 – Present",
)[
  #bullet[공개 저수준·developer-tooling 시스템의 architecture, core implementation, testing/benchmarking, CI, documentation, release lifecycle을 end-to-end로 소유하고 ADR·quality gate·측정 기반 rollback/rejection을 운영]
]

#role(
  title: "Freelance Software Engineer",
  meta: "Self-employed  ·  Seoul, South Korea  ·  Remote",
  date: "2025.03 – 2025.10",
)[
  #bullet[자동화·웹 크롤러·주문형 소프트웨어·MCP 서버·AI 웹 에이전트 등 10건의 유료 작업을 요구사항부터 배포·지원까지 납품; 공개 고객 리뷰 6건 모두 5.0/5.0]
]

#section("Selected Technical Work")

#selected-work(
  title: "EverPlanet Client Reverse Engineering",
  url: "github.com/sjkim1127/Everplanet_Reverse_Engineering",
)[
  서비스 종료된 32-bit Windows 클라이언트를 Ghidra·Frida·x64dbg로 분석해 proprietary packet framing/hash/IV와 PIN/CHI decoding behavior를 복원하고 local server-emulation 실험용 runtime instrumentation을 구축.
]

#selected-work(
  title: "Dioxuscut",
  url: "github.com/sjkim1127/Dioxuscut",
)[
  native Scene IR, tiny-skia CPU rasterization, experimental wgpu renderer, Taffy layout, FFmpeg encode/decode, bounded-memory parallel frame rendering과 multi-track audio mixing을 갖춘 Rust-native programmatic video renderer.
]

#selected-work(
  title: "fossil-mcp",
  url: "github.com/sjkim1127/fossil-mcp",
)[
  tree-sitter/SCIP symbol·call-edge indexing, SQLite persistence, semantic/fuzzy retrieval, source line-range read를 결합해 source-grounded implementation discovery를 제공하는 Rust MCP 검색 엔진.
]

#section("Technical Expertise")
#skill-row("Focus", "Decompiler Architecture · Program Analysis · IR/Midend Design · CFG Structuring · Binary Analysis · Systems Engineering")
#skill-row("Languages", "Rust · Python · C · C++ · TypeScript · x86/x64 Assembly")
#skill-row("Program Analysis & RE", "SLEIGH/P-Code · Data-Flow · Type Recovery · Emulation · Symbolic/Concolic · Ghidra · Radare2 · angr · Frida")
#skill-row("Evaluation & Infra", "Differential Testing · Semantic Oracles · Reproducible Evaluation · Docker · GitHub Actions · FastAPI · Linux")

#section("Education")
#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "semibold", size: 9.2pt, fill: dark, "경복대학교")
    #h(0.35em)
    #text(size: 8.2pt, fill: muted, "· 소프트웨어융합과 · 휴학")
  ],
  align(right, text(fill: muted, size: 7.8pt, "2024.03 – 현재")),
)
#v(0.055cm)
#text(size: 8pt, fill: muted, "Relevant coursework: Computer Architecture, Software Engineering")
#v(0.14cm)

#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "semibold", size: 9.1pt, fill: dark, "St. Joseph's Institution International School Malaysia")
    #h(0.35em)
    #text(size: 8.1pt, fill: muted, "· Secondary School")
  ],
  align(right, text(fill: muted, size: 7.8pt, "2017 – 2019")),
)

#section("Languages")
#grid(
  columns: (2.7cm, 1fr, 2.7cm, 1.6fr),
  gutter: 0pt,
  text(weight: "semibold", size: 8pt, fill: dark, "Korean"),
  text(size: 8pt, fill: muted, "Native"),
  text(weight: "semibold", size: 8pt, fill: dark, "English"),
  text(size: 8pt, fill: muted, "Technical reading/writing proficiency; limited spoken English"),
)
