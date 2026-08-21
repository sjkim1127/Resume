// ─────────────────────────────────────────────
//  Sung Joo Kim — Resume (KO)  v16
//  Reverse Engineering · Decompiler Systems · Program Analysis · Systems Engineering
// ─────────────────────────────────────────────

#set document(title: "김성주 — Resume", author: "Sung Joo Kim")

#set page(
  paper: "a4",
  margin: (top: 1.3cm, bottom: 1.3cm, left: 1.75cm, right: 1.75cm),
  numbering: "1 / 1",
  number-align: right + bottom,
)

#set text(
  font: ("Apple SD Gothic Neo", "Noto Sans CJK KR", "Noto Sans KR", "Liberation Sans", "Apple Color Emoji"),
  size: 9.4pt,
  lang: "ko",
)
#set par(leading: 0.58em)

#let accent     = rgb("#059669")
#let muted      = rgb("#64748b")
#let dark       = rgb("#0f172a")
#let divider    = rgb("#cbd5e1")
#let badge-bg   = rgb("#ecfdf5")
#let badge-fg   = rgb("#047857")

#let hrule = line(length: 100%, stroke: 0.35pt + divider)

#let section(title) = {
  block(sticky: true)[
    #v(0.25cm)
    #text(weight: "bold", size: 7.6pt, fill: accent, upper(title))
    #v(0.035cm)
    #hrule
    #v(0.105cm)
  ]
}

#let badge(t) = box(
  fill: badge-bg,
  inset: (x: 3.5pt, y: 1.5pt),
  radius: 3pt,
  text(fill: badge-fg, size: 6.8pt, weight: "semibold", t)
)

#let bullet(body) = {
  grid(
    columns: (0.58em, 1fr),
    gutter: 0pt,
    text(fill: accent, size: 8.5pt, "▸"),
    text(size: 8.95pt, fill: rgb("#334155"), body),
  )
  v(0.035cm)
}

#let project(title: "", subtitle: "", url: "", bdg: "", body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      [
        #text(weight: "bold", size: 10pt, fill: dark, title)
        #if bdg != "" { h(0.42em); badge(bdg) }
      ],
      align(right + horizon,
        link("https://" + url, text(fill: accent, size: 7.3pt, url)))
    )
    #v(0.015cm)
    #text(size: 8.35pt, fill: muted, style: "italic", subtitle)
    #v(0.055cm)
  ]
  body
  v(0.13cm)
}

#let role(title: "", meta: "", date: "", body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      [
        #text(weight: "bold", size: 9.45pt, fill: dark, title)
        #v(0.015cm)
        #text(size: 8.2pt, fill: muted, meta)
      ],
      align(right, text(fill: muted, size: 8pt, date)),
    )
    #v(0.055cm)
  ]
  body
  v(0.10cm)
}

#let selected-work(title: "", url: "", body) = {
  block(sticky: true)[
    #grid(
      columns: (1fr, auto),
      gutter: 0pt,
      text(weight: "bold", size: 9.05pt, fill: dark, title),
      align(right + horizon,
        link("https://" + url, text(fill: accent, size: 7.2pt, url)))
    )
    #v(0.025cm)
    #text(size: 8.55pt, fill: rgb("#334155"), body)
    #v(0.09cm)
  ]
}

#let skill-row(cat, items) = {
  grid(
    columns: (3.1cm, 1fr),
    gutter: 0pt,
    text(weight: "semibold", size: 8.25pt, fill: dark, cat),
    text(size: 8.25pt, fill: muted, items),
  )
  v(0.055cm)
}

// ══════════════════════════════════════════════
//  PAGE 1 — PROFILE + FLAGSHIP SYSTEM
// ══════════════════════════════════════════════
#align(center)[
  #text(size: 20pt, weight: "bold", fill: dark, "김성주")
  #h(0.28em)
  #text(size: 13pt, weight: "regular", fill: muted, "· Sung Joo Kim")
  #v(0.07cm)
  #text(
    size: 8.8pt, weight: "semibold", fill: rgb("#334155"),
    "Reverse Engineering  ·  Decompiler Systems  ·  Program Analysis  ·  Systems Engineering"
  )
  #v(0.03cm)
  #text(size: 8.35pt, fill: muted, "Seoul, South Korea")
  #v(0.085cm)
  #text(size: 8.15pt, fill: muted)[
    #link("mailto:developermodekorea@gmail.com")[developermodekorea\@gmail.com]
    #h(0.45em)·#h(0.45em)
    #link("https://atariboy.vercel.app")[Portfolio]
    #h(0.45em)·#h(0.45em)
    #link("https://github.com/sjkim1127")[GitHub]
    #h(0.45em)·#h(0.45em)
    #link("https://www.linkedin.com/in/sung-joo-kim-718a93303/")[LinkedIn]
  ]
]
#v(0.07cm)
#hrule

#section("Professional Summary")
#text(size: 9pt, fill: rgb("#334155"))[
  컴파일된 바이너리에서 프로그램의 동작과 구조를 복원·분석하는 도구를 만드는 시스템 엔지니어입니다. Rust-native 디컴파일러 Fission을 개발하고 있으며, 프로그램 분석, 제어흐름 복구, 에뮬레이션, 의미 검증, 재현 가능한 벤치마킹까지 직접 다룹니다.
]

#section("Flagship System")

#project(
  title: "Fission",
  subtitle: "Rust-native decompiler and program-analysis framework",
  url: "github.com/fission-systems/Fission",
  bdg: "Publicly benchmarked · DecBench",
)[
  #bullet[Fission v0.2.1을 DecBench 공개 sample-set에 외부 제출해 수집·게시되었으며, *250/250 functions* coverage, *51/246 exact structural recoveries*, *56/250 Union*, *66.5% compilability*를 기록]
  #bullet[27개 Rust crate로 binary loading, SLEIGH/P-Code lifting, NIR/PreHIR/HIR, normalization, CFG structuring, emulation, solver-backed validation, pseudocode output을 구성하고 Ghidra FID/FIDBF·GDT 데이터를 위한 Fission-owned parser와 packed runtime resource를 구현]
  #bullet[동일 machine code의 `fission-emulator` 실행과 디컴파일 결과를 비교하는 execution-differential validation을 구축하고 per-function regression gate, sabotage check, release-critical crate 기준 2,000+ test로 의미 보존 회귀를 탐지]
  #bullet[여러 CFG structuring 전략에 typed legality evidence인 `RegionProof`를 적용하고 dominator/post-dominator, side-entry/exit, alias, loop, switch 제약을 통해 불안전한 region 승격을 fail-closed 방식으로 차단]
]

#section("Supporting Systems")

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
  #bullet[pooled analysis infrastructure, SQLite memory, Redis/arq job, SHA-256 cache와 shell-free execution, TOCTOU/symlink-aware path validation, non-root Docker 제한을 구축; 1,957 tests와 87% coverage 유지]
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

#section("Education & Languages")
#grid(
  columns: (1fr, auto),
  gutter: 0pt,
  [
    #text(weight: "semibold", size: 8.85pt, fill: dark, "경복대학교")
    #h(0.35em)
    #text(size: 8.25pt, fill: muted, "· 소프트웨어융합과 · 휴학")
  ],
  align(right, text(fill: muted, size: 8pt, "2024.03 – 현재")),
)
#v(0.07cm)
#grid(
  columns: (2.6cm, 1fr, 2.6cm, 1.7fr),
  gutter: 0pt,
  text(weight: "semibold", size: 8.25pt, fill: dark, "Korean"),
  text(size: 8.25pt, fill: muted, "Native"),
  text(weight: "semibold", size: 8.25pt, fill: dark, "English"),
  text(size: 8.25pt, fill: muted, "Strong technical reading/writing; limited spoken proficiency"),
)
